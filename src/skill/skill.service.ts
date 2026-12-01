import { Injectable } from '@nestjs/common';
import { CreateSkillDto } from './dto/create-skill.dto';
import { UpdateSkillDto } from './dto/update-skill.dto';
import { PrismaService } from '@src/prisma/prisma.service';
import { Prisma } from '@prisma/client';

const skillSelect: Prisma.skillSelect = {
  id: true,
  title: true,
  content: true,
  updated_at: true,
};

@Injectable()
export class SkillService {
  constructor(private prisma: PrismaService) {}

  async create(data: CreateSkillDto, userId: string) {
    return this.prisma.skill.create({
      data: { ...data, owner: { connect: { id: userId } } },
      select: skillSelect,
    });
  }

  async findAll(userId: string) {
    return this.prisma.skill.findMany({
      where: { owner_id: userId },
      select: skillSelect,
    });
  }

  async findOne(id: string, userId: string) {
    return this.prisma.skill.findUniqueOrThrow({
      where: { id, owner_id: userId },
      select: skillSelect,
    });
  }

  async update(id: string, updateSkillDto: UpdateSkillDto, userId: string) {
    return this.prisma.skill.update({
      where: { id, owner_id: userId },
      data: updateSkillDto,
      select: skillSelect,
    });
  }

  async remove(id: string, userId: string) {
    return this.prisma.skill.delete({ where: { id, owner_id: userId } });
  }
}
