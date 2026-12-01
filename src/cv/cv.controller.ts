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
import { CvService } from './cv.service';
import { CreateCvDto } from './dto/create-cv.dto';
import { UpdateCvDto } from './dto/update-cv.dto';
import { AuthGuard } from '@src/auth/guards/auth.guard';
import { User } from '@src/utils/user.decorator';

@UseGuards(AuthGuard)
@Controller('cv')
export class CvController {
  constructor(private readonly cvService: CvService) {}

  @Post()
  async create(@Body() createCvDto: CreateCvDto, @User() userId: string) {
    return this.cvService.create(createCvDto, userId);
  }

  @Get()
  async findAll(@User() userId: string) {
    return this.cvService.findAll(userId);
  }

  @Get(':id')
  async findOne(@Param('id') id: string, @User() userId: string) {
    return this.cvService.findOne(id, userId);
  }

  @Patch(':id')
  async update(
    @Param('id') id: string,
    @Body() updateCvDto: UpdateCvDto,
    @User() userId: string,
  ) {
    return this.cvService.update(id, updateCvDto, userId);
  }

  @Delete(':id')
  async remove(@Param('id') id: string, @User() userId: string) {
    return this.cvService.remove(id, userId);
  }
}
