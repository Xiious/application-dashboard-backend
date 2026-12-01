import { IsNotEmpty, IsOptional, IsString } from 'class-validator';

export class SaveEnterpriseReviewDto {
  @IsNotEmpty()
  @IsString()
  name: string;
  @IsString()
  @IsOptional()
  description: string;
  @IsString()
  @IsOptional()
  technical_information: string;
  @IsString()
  @IsOptional()
  contact_information: string;
}
