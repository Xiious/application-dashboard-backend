import { Module } from '@nestjs/common';
import { AppController } from './app.controller';
import { AppService } from './app.service';
import { UserModule } from './user/user.module';
import { PrismaModule } from './prisma/prisma.module';
import { CvModule } from './cv/cv.module';
import { ConfigModule } from '@nestjs/config';
import { ExperienceModule } from './experience/experience.module';
import { FormationModule } from './formation/formation.module';
import { SkillModule } from './skill/skill.module';
import { AuthModule } from './auth/auth.module';
import { JobOfferModule } from './job-offer/job-offer.module';
import { EnterpriseModule } from './enterprise/enterprise.module';
import { RemindersModule } from './reminders/reminders.module';

@Module({
  imports: [
    ConfigModule.forRoot({ isGlobal: true }),
    UserModule,
    PrismaModule,
    CvModule,
    ExperienceModule,
    FormationModule,
    SkillModule,
    AuthModule,
    JobOfferModule,
    EnterpriseModule,
    RemindersModule,
  ],
  controllers: [AppController],
  providers: [AppService],
})
export class AppModule {}
