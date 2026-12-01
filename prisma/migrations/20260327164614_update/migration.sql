/*
  Warnings:

  - Added the required column `owner_id` to the `experience` table without a default value. This is not possible if the table is not empty.
  - Added the required column `owner_id` to the `formation` table without a default value. This is not possible if the table is not empty.
  - Added the required column `owner_id` to the `skill` table without a default value. This is not possible if the table is not empty.

*/
-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_ibfk_1`;

-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_ibfk_2`;

-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_ibfk_3`;

-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_ibfk_4`;

-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_ibfk_5`;

-- DropForeignKey
ALTER TABLE `cv_has_experience` DROP FOREIGN KEY `cv_has_experience_ibfk_1`;

-- DropForeignKey
ALTER TABLE `cv_has_experience` DROP FOREIGN KEY `cv_has_experience_ibfk_2`;

-- DropForeignKey
ALTER TABLE `cv_has_formation` DROP FOREIGN KEY `cv_has_formation_ibfk_1`;

-- DropForeignKey
ALTER TABLE `cv_has_formation` DROP FOREIGN KEY `cv_has_formation_ibfk_2`;

-- DropForeignKey
ALTER TABLE `cv_has_skill` DROP FOREIGN KEY `cv_has_skill_ibfk_1`;

-- DropForeignKey
ALTER TABLE `cv_has_skill` DROP FOREIGN KEY `cv_has_skill_ibfk_2`;

-- DropForeignKey
ALTER TABLE `cv_interactif` DROP FOREIGN KEY `cv_interactif_ibfk_1`;

-- DropForeignKey
ALTER TABLE `interaction` DROP FOREIGN KEY `interaction_ibfk_1`;

-- DropForeignKey
ALTER TABLE `job_offer` DROP FOREIGN KEY `job_offer_ibfk_1`;

-- DropForeignKey
ALTER TABLE `job_offer` DROP FOREIGN KEY `job_offer_ibfk_2`;

-- DropForeignKey
ALTER TABLE `question` DROP FOREIGN KEY `question_ibfk_1`;

-- DropForeignKey
ALTER TABLE `recruiter` DROP FOREIGN KEY `recruiter_ibfk_1`;

-- DropForeignKey
ALTER TABLE `template` DROP FOREIGN KEY `template_ibfk_1`;

-- AlterTable
ALTER TABLE `experience` ADD COLUMN `owner_id` INTEGER NOT NULL;

-- AlterTable
ALTER TABLE `formation` ADD COLUMN `owner_id` INTEGER NOT NULL;

-- AlterTable
ALTER TABLE `skill` ADD COLUMN `owner_id` INTEGER NOT NULL;

-- CreateIndex
CREATE INDEX `experience_owner_id_idx` ON `experience`(`owner_id`);

-- CreateIndex
CREATE INDEX `formation_owner_id_idx` ON `formation`(`owner_id`);

-- CreateIndex
CREATE INDEX `skill_owner_id_idx` ON `skill`(`owner_id`);

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_2` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_3` FOREIGN KEY (`recruiter_id`) REFERENCES `recruiter`(`id`) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_4` FOREIGN KEY (`template_id`) REFERENCES `template`(`id`) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_5` FOREIGN KEY (`cv_interactif_id`) REFERENCES `cv_interactif`(`id`) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_ibfk_1` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_ibfk_2` FOREIGN KEY (`experience_id`) REFERENCES `experience`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_ibfk_1` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_ibfk_2` FOREIGN KEY (`formation_id`) REFERENCES `formation`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_ibfk_1` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skill`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_interactif` ADD CONSTRAINT `cv_interactif_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `experience` ADD CONSTRAINT `experience_owner_id_fkey` FOREIGN KEY (`owner_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `formation` ADD CONSTRAINT `formation_owner_id_fkey` FOREIGN KEY (`owner_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `interaction` ADD CONSTRAINT `interaction_ibfk_1` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `job_offer` ADD CONSTRAINT `job_offer_ibfk_1` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise`(`id`) ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `job_offer` ADD CONSTRAINT `job_offer_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `question` ADD CONSTRAINT `question_ibfk_1` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `recruiter` ADD CONSTRAINT `recruiter_ibfk_1` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `skill` ADD CONSTRAINT `skill_owner_id_fkey` FOREIGN KEY (`owner_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `template` ADD CONSTRAINT `template_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;
