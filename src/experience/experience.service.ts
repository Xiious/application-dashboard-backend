import { Injectable } from '@nestjs/common';
import { CreateExperienceDto } from './dto/create-experience.dto';
import { UpdateExperienceDto } from './dto/update-experience.dto';
import { Prisma } from '@prisma/client';
import { PrismaService } from '@src/prisma/prisma.service';

const expSelect: Prisma.experienceSelect = {
  id: true,
  title: true,
  content: true,
  updated_at: true,
};

@Injectable()
export class ExperienceService {
  constructor(private prisma: PrismaService) {}

  async create(data: CreateExperienceDto, userId: string) {
    return this.prisma.experience.create({
      data: { ...data, owner: { connect: { id: userId } } },
      select: expSelect,
    });
  }

  //  =========== Test p2003 ============
  // async create(data: CreateExperienceDto, userId: string) {
  //   return this.prisma.experience.create({
  //     data: {
  //       ...data,

  //       owner_id: 'id-bidon',
  //     } as any,
  //     select: expSelect,
  //   });
  // }

  async findAll(userId: string) {
    return this.prisma.experience.findMany({
      where: { owner_id: userId },
      select: expSelect,
    });
  }

  async findOne(id: string, userId: string) {
    return this.prisma.experience.findUniqueOrThrow({
      where: { id, owner_id: userId },
      select: expSelect,
    });
  }

  async update(
    id: string,
    updateExperienceDto: UpdateExperienceDto,
    userId: string,
  ) {
    return this.prisma.experience.update({
      where: { id, owner_id: userId },
      data: updateExperienceDto,
      select: expSelect,
    });
  }

  async remove(id: string, userId: string) {
    return this.prisma.experience.delete({ where: { id, owner_id: userId } });
  }
}
