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
import { EnterpriseService } from './enterprise.service';
import { CreateEnterpriseDto } from './dto/create-enterprise.dto';
import { UpdateEnterpriseDto } from './dto/update-enterprise.dto';
import { SaveEnterpriseReviewDto } from './dto/save-enterprise-review.dto';
import { AuthGuard } from '@src/auth/guards/auth.guard';

@UseGuards(AuthGuard)
@Controller('enterprise')
export class EnterpriseController {
  constructor(private readonly enterpriseService: EnterpriseService) {}

  @Post()
  create(@Body() SaveEnterpriseReviewDto: SaveEnterpriseReviewDto) {
    return this.enterpriseService.create(SaveEnterpriseReviewDto);
  }
  @Post('analyze')
  analyse(@Body() CreateEnterpriseDto: CreateEnterpriseDto) {
    return this.enterpriseService.analyze(CreateEnterpriseDto);
  }
  @Get()
  findAll() {
    return this.enterpriseService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.enterpriseService.findOne(+id);
  }

  @Patch(':id')
  update(
    @Param('id') id: string,
    @Body() updateEnterpriseDto: UpdateEnterpriseDto,
  ) {
    return this.enterpriseService.update(+id, updateEnterpriseDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.enterpriseService.remove(+id);
  }
}
