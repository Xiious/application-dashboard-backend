import { IsNotEmpty, IsOptional, IsString } from 'class-validator';

export class CreateFormationDto {
  @IsString()
  @IsNotEmpty()
  title: string;

  @IsString()
  @IsOptional()
  content?: string;
}
