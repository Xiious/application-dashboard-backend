import { Controller, Post, Body, Inject } from '@nestjs/common';
import { ClientProxy } from '@nestjs/microservices';
import { CreateReminderDto } from './dto/create-reminder.dto';

@Controller('reminders')
export class RemindersController {
  constructor(
    @Inject('NATS_SERVICE') private readonly natsClient: ClientProxy,
  ) {}

  @Post()
  create(@Body() createReminderDto: CreateReminderDto) {
    // L'argument 1 est l'identifiant du message (le motif).
    // L'argument 2 est la charge utile (les données validées).
    return this.natsClient.send({ cmd: 'create_reminder' }, createReminderDto);
  }
}
