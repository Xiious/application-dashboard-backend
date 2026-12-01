import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Param,
  Delete,
  Req,
} from '@nestjs/common';
import { FormationService } from './formation.service';
import { CreateFormationDto } from './dto/create-formation.dto';
import { UpdateFormationDto } from './dto/update-formation.dto';
import { User } from '@src/utils/user.decorator';

@Controller('formation')
export class FormationController {
  constructor(private readonly formationService: FormationService) {}

  @Post()
  async create(
    @Body() createFormationDto: CreateFormationDto,
    @User() userId: string,
  ) {
    return this.formationService.create(createFormationDto, userId);
  }

  @Get()
  async findAll(@User() userId: string) {
    return this.formationService.findAll(userId);
  }

  @Get(':id')
  async findOne(@Param('id') id: string, @User() userId: string) {
    return this.formationService.findOne(id, userId);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateFormationDto: UpdateFormationDto,
    @User() userId: string,
  ) {
    return this.formationService.update(id, updateFormationDto, userId);
  }

  @Delete(':id')
  async remove(@Param('id') id: string, @User() userId: string) {
    return this.formationService.remove(id, userId);
  }
}
