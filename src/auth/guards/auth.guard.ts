import {
  CanActivate,
  ExecutionContext,
  Injectable,
  UnauthorizedException,
} from '@nestjs/common';
import { JwtService } from '@nestjs/jwt';
import { Request } from 'express';

@Injectable()
export class AuthGuard implements CanActivate {
  constructor(private jwtService: JwtService) {}

  /*
   * la méthode principale qui décide si on laisse passer la requête ou non.
   */
  async canActivate(context: ExecutionContext): Promise<boolean> {
    // on récupère l'objet request d'express depuis le contexte d'exécution de nestJS
    const request: Request = context.switchToHttp().getRequest();

    // 1. on essaie d'extraire le jeton du header 'Authorization'
    const token = this.extractTokenFromHeader(request);
    if (!token) {
      throw new UnauthorizedException();
    }
    try {
      // 2. on vérifie que le jeton est valide.
      // attention : ici on utilise obligatoirement le JWT_ACCESS_SECRET car ce garde
      // ne doit accepter que les jetons d'accès (accessToken), pas les refresh tokens.
      const payload = await this.jwtService.verifyAsync(token, {
        secret: process.env.JWT_ACCESS_SECRET,
      });
      // 3. on injecte les données de l'utilisateur (id, email) directement dans la requête.
      // cela permet de récupérer l'utilisateur dans les contrôleurs avec @Req() request.user.
      request['user'] = payload;
    } catch {
      // si le jeton est expiré ou corrompu, on bloque l'accès immédiatement
      throw new UnauthorizedException();
    }

    // si on arrive ici, c'est que tout est bon, la route peut s'exécuter
    return true;
  }

  /*
   * utilitaire pour isoler le jeton de la mention 'Bearer '
   */
  private extractTokenFromHeader(request: Request): string | undefined {
    // le format standard est "Authorization: Bearer <token>"
    const [type, token] = request.headers.authorization?.split(' ') ?? [];
    return type === 'Bearer' ? token : undefined;
  }
}
