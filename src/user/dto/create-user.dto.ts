import {
  IsEmail,
  IsNotEmpty,
  IsOptional,
  IsStrongPassword,
} from 'class-validator';

export class CreateUserDto {
  @IsOptional()
  @IsNotEmpty()
  firstname: string;
  @IsOptional()
  @IsNotEmpty()
  lastname: string;
  @IsEmail()
  email: string;
  @IsStrongPassword({ minLength: 4 })
  password: string;
}
