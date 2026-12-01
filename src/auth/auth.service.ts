import { Injectable, UnauthorizedException } from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { UserService } from '../user/user.service';
import { HashingService } from './hashing.service';
import { CreateUserDto } from '@src/user/dto/create-user.dto';
import { user } from '@prisma/client';
import type { Response } from 'express';
import axios from 'axios';

export type UserWithoutPassword = Omit<user, 'password' | 'refreshToken'>;

@Injectable()
export class AuthService {
  constructor(
    private readonly userService: UserService,
    private readonly hashingService: HashingService,
    private readonly jwtService: JwtService,
  ) {}

  async signup(createUserDto: CreateUserDto) {
    const hashedPassword = await this.hashingService.hash(
      createUserDto.password,
    );

    return this.userService.create({
      ...createUserDto,
      password: hashedPassword,
    });
  }

  /*
   * cette méthode s'occupe de créer les deux tokens de l'utilisateur.
   * le accessToken est le ticket d'entrée rapide, le refreshToken est la clé de secours.
   */
  async login(user: UserWithoutPassword) {
    const payload = {
      sub: user.id,
      email: user.email,
    };
    // on génère les deux tokens en parallèle pour gagner en performance
    const [accessToken, refreshToken] = await Promise.all([
      // l'access token est signé avec son propre secret et une durée courte
      this.jwtService.signAsync(payload, {
        secret: process.env.JWT_ACCESS_SECRET,
        expiresIn: parseInt(
          (process.env.JWT_ACCESS_EXPIRATION as string) ?? 600,
        ),
        algorithm: process.env.JWT_ALGORITHM ?? ('HS512' as any),
      }),
      // le refresh token a son propre secret et dure beaucoup plus longtemps
      this.jwtService.signAsync(payload, {
        secret: process.env.JWT_REFRESH_SECRET,
        expiresIn: parseInt(
          (process.env.JWT_REFRESH_EXPIRATION as string) ?? 86400,
        ),
        algorithm: process.env.JWT_ALGORITHM ?? ('HS512' as any),
      }),
    ]);

    // sécurité cruciale : on ne stocke pas le refresh token en clair dans la base de données.
    // si la base est compromise, le pirate ne pourra pas utiliser les tokens volés.
    const hashedRefreshToken = await this.hashingService.hash(refreshToken);
    await this.userService.updateRefreshToken(user.id, hashedRefreshToken);
    return {
      access_token: accessToken,
      refresh_token: refreshToken, // on renvoie la version en clair pour le cookie
      user: user,
    };
  }

  async validateUser(
    email: string,
    pass: string,
  ): Promise<UserWithoutPassword | null> {
    const user = await this.userService.findOneByEmailWithPassword(email);
    if (
      user &&
      user.password &&
      (await this.hashingService.compare(pass, user.password))
    ) {
      const { password, refreshToken, ...result } = user;
      return result;
    }
    return null;
  }

  /*
   * petit utilitaire pour simplifier la vérification selon le type de token
   */
  private async verifyToken(token: string, isRefresh = false) {
    return this.jwtService.verifyAsync(token, {
      secret: isRefresh
        ? process.env.JWT_REFRESH_SECRET // si isRefresh est vrai, on prend la clé du refresh
        : process.env.JWT_ACCESS_SECRET, // sinon (par défaut), on prend la clé de l'access
    });
  }

  /*
   * c'est ici que l'on vérifie si l'utilisateur a le droit de rester connecté
   */
  async refresh(token: string) {
    try {
      // 1. on vérifie que le token est valide (non expiré, bonne signature)
      const payload = await this.verifyToken(token, true);

      // 2. on récupère l'utilisateur et son empreinte (hash) de token en base
      const user = await this.userService.findOneByIdWithHash(payload.sub);

      if (!user || !user.refreshToken) {
        throw new UnauthorizedException();
      }
      // 3. on compare le jeton reçu avec celui stocké en base.
      // cela permet d'invalider tous les anciens jetons si on le souhaite.
      const isMatch = await this.hashingService.compare(
        token,
        user.refreshToken,
      );
      if (!isMatch) {
        throw new UnauthorizedException();
      }
      // 4. rotation : on génère une toute nouvelle paire de jetons
      return this.login(user);
    } catch (error) {
      throw new UnauthorizedException();
    }
  }

  /*
   * configure le transport sécurisé du refresh token
   */
  async insertIntoCookie(
    token: string,
    cookieName: string,
    response: Response,
    option: { maxAge: number; path?: string },
  ): Promise<void> {
    response.cookie(cookieName, token, {
      secure: false, // à passer à true en production avec https
      httpOnly: true, // empêche le javascript du front-end d'accéder au jeton (protection XSS)
      sameSite: 'strict', // protège contre les attaques de type CSRF
      path: '/', // le cookie ne sera envoyé par le navigateur que sur cette route
      ...option,
    });
  }

  async validateGoogleUser(code) {
    try {
      const payload = new URLSearchParams();
      payload.append('code', code);
      payload.append('client_id', process.env.GOOGLE_CLIENT_ID as string);
      payload.append(
        'client_secret',
        process.env.GOOGLE_CLIENT_SECRET as string,
      );
      payload.append('redirect_uri', process.env.GOOGLE_REDIRECT_URI as string);
      payload.append('grant_type', 'authorization_code');
      console.log('🚀 ~ AuthService ~ validateGoogleUser ~ payload:', payload);

      const googleResponse = await axios.post(
        'https://oauth2.googleapis.com/token',
        payload.toString(),
        {
          headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        },
      );
      const { access_token } = googleResponse.data;
      // console.log(
      //   '🚀 ~ AuthService ~ validateGoogleUser ~ googleResponse:',
      //   googleResponse,
      // );

      const userResponse = await axios.get(
        'https://www.googleapis.com/oauth2/v3/userinfo',
        {
          headers: { Authorization: `Bearer ${access_token}` },
        },
      );
      const googleUser = userResponse.data;
      let user = await this.userService.findOneByEmail(googleUser.email);

      if (!user) {
        user = await this.userService.create({
          email: googleUser.email,
          firstname: googleUser.given_name ?? '',
          lastname: googleUser.family_name ?? '',
        });
      }
      const { password, refreshToken, ...result } = user;
      return result;
    } catch (error) {
      console.error(
        "Détail de l'erreur OAuth :",
        (error as any)?.response?.data || error,
      );
      throw new UnauthorizedException("Echec de l'authentification Google");
    }
  }
}
