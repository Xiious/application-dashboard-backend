import {
  IsString,
  IsNotEmpty,
  IsDateString,
  IsOptional,
} from 'class-validator';

export class CreateReminderDto {
  @IsString()
  @IsNotEmpty()
  userId: string;

  @IsString()
  @IsNotEmpty()
  applicationId: string;

  @IsString()
  @IsNotEmpty()
  title: string;

  @IsString()
  @IsOptional() // Le contenu n'est pas obligatoire si le titre suffit
  content?: string;

  @IsDateString()
  @IsNotEmpty()
  triggerAt: string; // On remplace "date" par "triggerAt" pour s'aligner sur la BDD
}
