import {
  Body,
  Controller,
  Get,
  HttpCode,
  HttpStatus,
  Post,
  Query,
  Req,
  Res,
  UnauthorizedException,
} from '@nestjs/common';
import { AuthService } from './auth.service';
import { AuthDto } from './dto/auth.dto';
import type { Request, Response } from 'express';
import { CreateUserDto } from '@src/user/dto/create-user.dto';

@Controller('auth')
export class AuthController {
  constructor(private readonly authService: AuthService) {}

  @Post('signup')
  async signup(@Body() createUserDto: CreateUserDto) {
    return this.authService.signup(createUserDto);
  }

  @HttpCode(HttpStatus.OK)
  @Post('login')
  async login(
    @Body() authDto: AuthDto,
    // On demande à NestJS l'objet 'response' d'Express.
    // passthrough: true permet de modifier les cookies tout en laissant NestJS renvoyer le return final.
    @Res({ passthrough: true }) response: Response,
  ) {
    // 1. On vérifie que l'email et le mot de passe sont corrects
    const user = await this.authService.validateUser(
      authDto.email,
      authDto.password,
    );

    if (!user) {
      throw new UnauthorizedException('Identifiants invalides');
    }
    // 2. On génère les deux tokens :
    // - access_token : courte durée (ex: 15min), pour les appels API.
    // - refresh_token : longue durée (ex: 7j), pour recréer un access_token.
    const {
      access_token,
      refresh_token,
      user: userData,
    } = await this.authService.login(user);

    // 3. SECURITÉ : On cache le refresh_token dans un cookie HTTP-Only.
    // Le Front-end ne peut pas le lire en JS (anti-XSS), mais le navigateur l'enverra automatiquement.
    await this.authService.insertIntoCookie(
      refresh_token,
      'refresh_token',
      response,
      { maxAge: parseInt(process.env.JWT_REFRESH_EXPIRATION as string) * 1000 },
    );

    // 4. On ne renvoie que l'access_token en JSON.
    // Le Front le stockera en mémoire pour ses requêtes.
    return { access_token, user: userData };
  }

  @Get('refresh')
  async refresh(
    @Req() request: Request, // On a besoin de la requête pour lire les cookies envoyés par le navigateur
    @Res({ passthrough: true }) response: Response, // Pour renvoyer un nouveau cookie (rotation)
  ) {
    const refreshToken = request.cookies?.refresh_token;
    if (!refreshToken) {
      throw new UnauthorizedException(
        'Refresh token manquant dans les cookies',
      );
    }

    // 2. ROTATION DU TOKEN : On demande au service de vérifier l'ancien token
    // et de nous en donner deux nouveaux. C'est plus sûr que de garder le même.
    const {
      access_token,
      refresh_token: newRefreshToken,
      user: userData,
    } = await this.authService.refresh(refreshToken);

    // 3. On remplace l'ancien cookie par le nouveau dans le navigateur
    await this.authService.insertIntoCookie(
      newRefreshToken,
      'refresh_token',
      response,
      { maxAge: parseInt(process.env.JWT_REFRESH_EXPIRATION as string) * 1000 },
    );
    // 4. On donne le nouvel access_token au Front
    return { access_token, user: userData };
  }

  @Get('callback/google') async googleAuth(
    @Query('code')
    code: string,
    @Query('error') error: string,
    @Query('state') state: string,
    @Res({ passthrough: true })
    response: Response,
  ) {
    if (error) {
      return response.redirect('http://localhost:5173/login?error=cancelled');
    }
    try {
      console.log('🚀 ~ AuthController ~ googleAuth ~ code:', code);
      if (!code) {
        throw new UnauthorizedException(
          "Le code d'autorisation Google est manquant",
        );
      }
      const user = await this.authService.validateGoogleUser(code);
      const { access_token, refresh_token } =
        await this.authService.login(user);
      await this.authService.insertIntoCookie(
        refresh_token,
        'refresh_token',
        response,
        {
          maxAge: parseInt(process.env.JWT_REFRESH_EXPIRATION as string) * 1000,
        },
      );
      response.redirect(
        `http://localhost:5173/login-success?token=${access_token}&state=${state}`,
      );
    } catch (error) {
      return response.redirect(
        'http://localhost:5173/login?error=server_error',
      );
    }
  }
}
