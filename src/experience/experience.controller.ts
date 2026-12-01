import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  UseGuards,
} from '@nestjs/common';
import { ExperienceService } from './experience.service';
import { CreateExperienceDto } from './dto/create-experience.dto';
import { UpdateExperienceDto } from './dto/update-experience.dto';
import { User } from '@src/utils/user.decorator';
import { AuthGuard } from '@src/auth/guards/auth.guard';

@UseGuards(AuthGuard)
@Controller('experience')
export class ExperienceController {
  constructor(private readonly experienceService: ExperienceService) {}

  @Post()
  async create(
    @Body() createExperienceDto: CreateExperienceDto,
    @User() userId: string,
  ) {
    return this.experienceService.create(createExperienceDto, userId);
  }

  @Get()
  async findAll(@User() userId: string) {
    return this.experienceService.findAll(userId);
  }

  @Get(':id')
  async findOne(@Param('id') id: string, @User() userId: string) {
    return this.experienceService.findOne(id, userId);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateExperienceDto: UpdateExperienceDto,
    @User() userId: string,
  ) {
    return this.experienceService.update(id, updateExperienceDto, userId);
  }

  @Delete(':id')
  async remove(@Param('id') id: string, @User() userId: string) {
    return this.experienceService.remove(id, userId);
  }
}
