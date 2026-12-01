import { OmitType, PartialType } from '@nestjs/mapped-types';
import { CreateCvDto } from './create-cv.dto';
import { IsOptional, IsArray, ValidateNested } from 'class-validator';
import { Type } from 'class-transformer';
import { UpdateExperienceDto } from '@src/experience/dto/update-experience.dto';
import { UpdateSkillDto } from '@src/skill/dto/update-skill.dto';
import { UpdateFormationDto } from '@src/formation/dto/update-formation.dto';

export class UpdateCvDto extends PartialType(
  OmitType(CreateCvDto, ['experiences', 'formations', 'skills'] as const),
) {
  @IsOptional()
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => UpdateExperienceDto)
  experiences: UpdateExperienceDto[];

  @IsOptional()
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => UpdateFormationDto)
  formations: UpdateFormationDto[];

  @IsOptional()
  @IsArray()
  @ValidateNested({ each: true })
  @Type(() => UpdateSkillDto)
  skills: UpdateSkillDto[];
}
