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
import { JobOfferService } from './job-offer.service';
import { CreateJobOfferDto } from './dto/create-job-offer.dto';
import { UpdateJobOfferDto } from './dto/update-job-offer.dto';
import { AuthGuard } from '@src/auth/guards/auth.guard';
import { User } from '@src/utils/user.decorator';
import { SaveJobOfferReviewDto } from './dto/save-job-offer-review.dto';

@UseGuards(AuthGuard)
@Controller('job-offer')
export class JobOfferController {
  constructor(private readonly jobOfferService: JobOfferService) {}

  @Post()
  create(
    @Body() SaveJobOfferReviewDto: SaveJobOfferReviewDto,
    @User() userId: string,
  ) {
    return this.jobOfferService.create(SaveJobOfferReviewDto, userId);
  }

  @Post('analyze')
  analyze(@Body() createJobOfferDto: CreateJobOfferDto) {
    return this.jobOfferService.analyze(createJobOfferDto);
  }

  @Get()
  findAll() {
    return this.jobOfferService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    return this.jobOfferService.findOne(+id);
  }

  @Patch(':id')
  update(
    @Param('id') id: string,
    @Body() updateJobOfferDto: UpdateJobOfferDto,
  ) {
    return this.jobOfferService.update(+id, updateJobOfferDto);
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    return this.jobOfferService.remove(+id);
  }
}
