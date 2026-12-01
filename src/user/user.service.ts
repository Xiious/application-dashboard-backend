import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import { Prisma, user } from '@prisma/client';

export const userSelect: Prisma.userSelect = {
  id: true,
  email: true,
  firstname: true,
  lastname: true,
  created_at: true,
  updated_at: true,
};

@Injectable()
export class UserService {
  constructor(private prisma: PrismaService) {}

  async create(data: Prisma.userCreateInput) {
    return this.prisma.user.create({
      data,
      select: userSelect,
    });
  }

  async findAll(): Promise<user[]> {
    return this.prisma.user.findMany({
      select: userSelect,
    });
  }
  async findOne(id: string): Promise<user> {
    return this.prisma.user.findUniqueOrThrow({
      where: { id },
      select: userSelect,
    });
  }

  async findOneByEmail(email: string): Promise<user | null> {
    return this.prisma.user.findUnique({
      where: { email },
      select: userSelect,
    });
  }

  /*
   * cette méthode est spéciale pour le login.
   * contrairement aux autres, elle ne filtre pas les données car l'authService
   * a besoin du mot de passe haché pour le comparer à celui saisi par l'utilisateur.
   */
  async findOneByEmailWithPassword(email: string): Promise<user | null> {
    return this.prisma.user.findUnique({ where: { email } });
  }

  /*
   * utilisée lors de la route /auth/refresh.
   * ici aussi, on récupère l'objet complet car on a besoin de l'empreinte hachée
   * du refreshToken stockée en base de données.
   */
  async findOneByIdWithHash(id: string): Promise<user | null> {
    return this.prisma.user.findUnique({ where: { id } });
  }

  /*
   * c'est l'étape de stockage de sécurité.
   * quand l'utilisateur se connecte, on enregistre une version hachée de son
   * refresh token. si on passe null (par exemple lors d'une déconnexion),
   * cela invalide immédiatement la session.
   */
  async updateRefreshToken(
    userId: string,
    hashedToken: string | null,
  ): Promise<void> {
    await this.prisma.user.update({
      where: { id: userId },
      data: { refreshToken: hashedToken },
    });
  }

  async update(id: string, data: Prisma.userUpdateInput): Promise<user> {
    return this.prisma.user.update({
      where: { id },
      data,
      select: userSelect,
    });
  }

  async remove(id: string): Promise<user> {
    return this.prisma.user.delete({ where: { id } });
  }
}
