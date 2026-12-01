import { IsString } from 'class-validator';

export class CreateEnterpriseDto {
  @IsString()
  textToSend: string;
}
