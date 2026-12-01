import { PartialType } from '@nestjs/mapped-types';
import { CreateFormationDto } from './create-formation.dto';
import { IsOptional, IsString } from 'class-validator';

export class UpdateFormationDto extends PartialType(CreateFormationDto) {
  @IsOptional()
  @IsString()
  id?: string;
}
