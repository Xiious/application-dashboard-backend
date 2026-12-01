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
import { SkillService } from './skill.service';
import { CreateSkillDto } from './dto/create-skill.dto';
import { UpdateSkillDto } from './dto/update-skill.dto';
import { AuthGuard } from '@src/auth/guards/auth.guard';
import { User } from '@src/utils/user.decorator';

@UseGuards(AuthGuard)
@Controller('skill')
export class SkillController {
  constructor(private readonly skillService: SkillService) {}

  @Post()
  async create(@Body() createSkillDto: CreateSkillDto, @User() userId: string) {
    return this.skillService.create(createSkillDto, userId);
  }

  @Get()
  async findAll(@User() userId: string) {
    return this.skillService.findAll(userId);
  }

  @Get(':id')
  async findOne(@Param('id') id: string, @User() userId: string) {
    return this.skillService.findOne(id, userId);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateSkillDto: UpdateSkillDto,
    @User() userId: string,
  ) {
    return this.skillService.update(id, updateSkillDto, userId);
  }

  @Delete(':id')
  async remove(@Param('id') id: string, @User() userId: string) {
    return this.skillService.remove(id, userId);
  }
}
