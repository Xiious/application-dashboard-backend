import { Injectable } from '@nestjs/common';
import { CreateEnterpriseDto } from './dto/create-enterprise.dto';
import { UpdateEnterpriseDto } from './dto/update-enterprise.dto';
import { PrismaService } from '@src/prisma/prisma.service';
import { SaveEnterpriseReviewDto } from './dto/save-enterprise-review.dto';
import { promptEnterprise } from '@src/llm/prompt';
import { llmFormat } from '@src/llm/request';

@Injectable()
export class EnterpriseService {
  constructor(private readonly prisma: PrismaService) {}

  create(saveEnterpriseReview: SaveEnterpriseReviewDto) {
    return this.prisma.enterprise.create({
      data: { ...saveEnterpriseReview },
    });
  }

  async analyze(createEnterpriseDto: CreateEnterpriseDto) {
    const textToSendDto = createEnterpriseDto.textToSend;
    const llmResponse = await llmFormat(promptEnterprise, textToSendDto);
    return JSON.parse(llmResponse);
  }

  findAll() {
    return `This action returns all enterprise`;
  }

  findOne(id: number) {
    return `This action returns a #${id} enterprise`;
  }

  update(id: number, updateEnterpriseDto: UpdateEnterpriseDto) {
    return `This action updates a #${id} enterprise`;
  }

  remove(id: number) {
    return `This action removes a #${id} enterprise`;
  }
}
