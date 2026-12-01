import { Injectable } from '@nestjs/common';
import { CreateFormationDto } from './dto/create-formation.dto';
import { UpdateFormationDto } from './dto/update-formation.dto';
import { Prisma } from '@prisma/client';
import { PrismaService } from '@src/prisma/prisma.service';

const formationSelect: Prisma.formationSelect = {
  id: true,
  title: true,
  content: true,
  updated_at: true,
};

@Injectable()
export class FormationService {
  constructor(private prisma: PrismaService) {}

  async create(data: CreateFormationDto, userId: string) {
    return this.prisma.formation.create({
      data: { ...data, owner: { connect: { id: userId } } },
      select: formationSelect,
    });
  }

  async findAll(userId: string) {
    return this.prisma.formation.findMany({
      where: { owner_id: userId },
      select: formationSelect,
    });
  }

  async findOne(id: string, userId: string) {
    return this.prisma.formation.findUniqueOrThrow({
      where: { id, owner_id: userId },
      select: formationSelect,
    });
  }

  async update(
    id: string,
    updateFormationDto: UpdateFormationDto,
    userId: string,
  ) {
    return this.prisma.formation.update({
      where: { id, owner_id: userId },
      data: updateFormationDto,
      select: formationSelect,
    });
  }

  async remove(id: string, userId: string) {
    return this.prisma.formation.delete({ where: { id, owner_id: userId } });
  }
}
