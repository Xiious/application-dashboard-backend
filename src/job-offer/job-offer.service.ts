import { Injectable } from '@nestjs/common';
import { CreateJobOfferDto } from './dto/create-job-offer.dto';
import { SaveJobOfferReviewDto } from './dto/save-job-offer-review.dto';
import { UpdateJobOfferDto } from './dto/update-job-offer.dto';
import { PrismaService } from '@src/prisma/prisma.service';
import { promptJobOffer } from '../llm/prompt';
import { llmFormat } from '@src/llm/request';

@Injectable()
export class JobOfferService {
  constructor(private readonly prisma: PrismaService) {}

  async create(saveJobOfferReview: SaveJobOfferReviewDto, userId: string) {
    return this.prisma.job_offer.create({
      data: { ...saveJobOfferReview, user: { connect: { id: userId } } },
    });
  }

  async analyze(createJobOfferDto: CreateJobOfferDto) {
    const textToSendDto = createJobOfferDto.textToSend;
    const llmResponse = await llmFormat(promptJobOffer, textToSendDto);
    return JSON.parse(llmResponse);
  }

  findAll() {
    return `This action returns all jobOffer`;
  }

  findOne(id: number) {
    return `This action returns a #${id} jobOffer`;
  }

  update(id: number, updateJobOfferDto: UpdateJobOfferDto) {
    return `This action updates a #${id} jobOffer`;
  }

  remove(id: number) {
    return `This action removes a #${id} jobOffer`;
  }
}
