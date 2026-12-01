import {
  Controller,
  Get,
  Post,
  Body,
  Patch,
  Delete,
  UseGuards,
} from '@nestjs/common';
import { UserService } from './user.service';
import { UpdateUserDto } from './dto/update-user.dto';
import { AuthGuard } from '@src/auth/guards/auth.guard';
import { User } from '@src/utils/user.decorator';

@UseGuards(AuthGuard)
@Controller('user')
export class UserController {
  constructor(private readonly userService: UserService) {}

  @Get()
  async findAll() {
    return this.userService.findAll();
  }

  @Get('me')
  async findOne(@User() userId: string) {
    return this.userService.findOne(userId);
  }

  @Patch('me')
  async update(@User() userId: string, @Body() updateUserDto: UpdateUserDto) {
    return this.userService.update(userId, updateUserDto);
  }

  @Delete('me')
  async remove(@User() userId: string) {
    return this.userService.remove(userId);
  }
}
