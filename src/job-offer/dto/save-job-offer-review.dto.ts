import { IsNotEmpty, IsOptional, IsString } from 'class-validator';

export class SaveJobOfferReviewDto {
  @IsString()
  @IsNotEmpty()
  title: string;

  @IsString()
  @IsOptional()
  contractType?: string;

  @IsString()
  @IsOptional()
  description?: string;

  @IsString()
  @IsOptional()
  location?: string;

  @IsString()
  @IsOptional()
  salary?: string;

  @IsString()
  @IsOptional()
  source_link: string;

  @IsString()
  @IsOptional()
  technologies: string;
}
