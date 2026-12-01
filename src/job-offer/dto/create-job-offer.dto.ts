import { IsString } from 'class-validator';

export class CreateJobOfferDto {
  @IsString()
  textToSend: string;
}
