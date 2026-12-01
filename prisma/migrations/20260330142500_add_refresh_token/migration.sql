/*
  Warnings:

  - You are about to drop the column `cv_link_tracking` on the `application` table. All the data in the column will be lost.
  - You are about to drop the column `recruiter_id` on the `application` table. All the data in the column will be lost.
  - You are about to drop the column `created_at` on the `cv_has_experience` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `cv_has_experience` table. All the data in the column will be lost.
  - You are about to drop the column `created_at` on the `cv_has_formation` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `cv_has_formation` table. All the data in the column will be lost.
  - You are about to drop the column `created_at` on the `cv_has_skill` table. All the data in the column will be lost.
  - You are about to drop the column `updated_at` on the `cv_has_skill` table. All the data in the column will be lost.
  - You are about to drop the column `job_offer_id` on the `interaction` table. All the data in the column will be lost.
  - You are about to drop the column `status_crm` on the `job_offer` table. All the data in the column will be lost.
  - You are about to drop the `recruiter` table. If the table is not empty, all the data it contains will be lost.
  - A unique constraint covering the columns `[user_id,job_offer_id]` on the table `application` will be added. If there are existing duplicate values, this will fail.
  - A unique constraint covering the columns `[share_link]` on the table `cv_interactif` will be added. If there are existing duplicate values, this will fail.
  - Made the column `status` on table `application` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `application` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `application` required. This step will fail if there are existing NULL values in that column.
  - Made the column `visibility` on table `cv_interactif` required. This step will fail if there are existing NULL values in that column.
  - Made the column `share_link` on table `cv_interactif` required. This step will fail if there are existing NULL values in that column.
  - Made the column `user_id` on table `cv_interactif` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `cv_interactif` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `cv_interactif` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `enterprise` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `enterprise` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `experience` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `experience` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `formation` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `formation` required. This step will fail if there are existing NULL values in that column.
  - Added the required column `application_id` to the `interaction` table without a default value. This is not possible if the table is not empty.
  - Made the column `type` on table `interaction` required. This step will fail if there are existing NULL values in that column.
  - Made the column `date` on table `interaction` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `interaction` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `interaction` required. This step will fail if there are existing NULL values in that column.
  - Made the column `user_id` on table `job_offer` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `job_offer` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `job_offer` required. This step will fail if there are existing NULL values in that column.
  - Made the column `job_offer_id` on table `question` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `question` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `question` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `skill` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `skill` required. This step will fail if there are existing NULL values in that column.
  - Made the column `user_id` on table `template` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `template` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `template` required. This step will fail if there are existing NULL values in that column.
  - Made the column `created_at` on table `user` required. This step will fail if there are existing NULL values in that column.
  - Made the column `updated_at` on table `user` required. This step will fail if there are existing NULL values in that column.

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

-- DropIndex
DROP INDEX `recruiter_id` ON `application`;

-- DropIndex
DROP INDEX `user_id` ON `application`;

-- DropIndex
DROP INDEX `experience_id` ON `cv_has_experience`;

-- DropIndex
DROP INDEX `formation_id` ON `cv_has_formation`;

-- DropIndex
DROP INDEX `skill_id` ON `cv_has_skill`;

-- DropIndex
DROP INDEX `job_offer_id` ON `interaction`;

-- AlterTable
ALTER TABLE `application` DROP COLUMN `cv_link_tracking`,
    DROP COLUMN `recruiter_id`,
    MODIFY `status` ENUM('Draft', 'Sent', 'Viewed', 'Replied', 'Refused') NOT NULL DEFAULT 'Draft',
    MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `cv_has_experience` DROP COLUMN `created_at`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `order` INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE `cv_has_formation` DROP COLUMN `created_at`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `order` INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE `cv_has_skill` DROP COLUMN `created_at`,
    DROP COLUMN `updated_at`,
    ADD COLUMN `order` INTEGER NOT NULL DEFAULT 0;

-- AlterTable
ALTER TABLE `cv_interactif` ADD COLUMN `views` INTEGER NOT NULL DEFAULT 0,
    MODIFY `visibility` BOOLEAN NOT NULL DEFAULT true,
    MODIFY `share_link` VARCHAR(36) NOT NULL,
    MODIFY `user_id` INTEGER NOT NULL,
    MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `enterprise` MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `experience` MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `formation` MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `interaction` DROP COLUMN `job_offer_id`,
    ADD COLUMN `application_id` INTEGER NOT NULL,
    ADD COLUMN `is_deleted` BOOLEAN NOT NULL DEFAULT false,
    MODIFY `type` ENUM('Appel', 'Mail', 'Entretien', 'Autre') NOT NULL,
    MODIFY `date` DATETIME(0) NOT NULL,
    MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `job_offer` DROP COLUMN `status_crm`,
    ADD COLUMN `is_deleted` BOOLEAN NOT NULL DEFAULT false,
    MODIFY `user_id` INTEGER NOT NULL,
    MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `question` MODIFY `job_offer_id` INTEGER NOT NULL,
    MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `skill` MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `template` MODIFY `user_id` INTEGER NOT NULL,
    MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- AlterTable
ALTER TABLE `user` MODIFY `created_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0),
    MODIFY `updated_at` TIMESTAMP(0) NOT NULL DEFAULT CURRENT_TIMESTAMP(0);

-- DropTable
DROP TABLE `recruiter`;

-- CreateIndex
CREATE UNIQUE INDEX `application_user_id_job_offer_id_key` ON `application`(`user_id`, `job_offer_id`);

-- CreateIndex
CREATE UNIQUE INDEX `cv_interactif_share_link_key` ON `cv_interactif`(`share_link`);

-- CreateIndex
CREATE INDEX `interaction_application_id_idx` ON `interaction`(`application_id`);

-- AddForeignKey
ALTER TABLE `job_offer` ADD CONSTRAINT `job_offer_enterprise_id_fkey` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `job_offer` ADD CONSTRAINT `job_offer_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_job_offer_id_fkey` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_template_id_fkey` FOREIGN KEY (`template_id`) REFERENCES `template`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_cv_interactif_id_fkey` FOREIGN KEY (`cv_interactif_id`) REFERENCES `cv_interactif`(`id`) ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_interactif` ADD CONSTRAINT `cv_interactif_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `interaction` ADD CONSTRAINT `interaction_application_id_fkey` FOREIGN KEY (`application_id`) REFERENCES `application`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `question` ADD CONSTRAINT `question_job_offer_id_fkey` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_cv_id_fkey` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_experience_id_fkey` FOREIGN KEY (`experience_id`) REFERENCES `experience`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_cv_id_fkey` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_formation_id_fkey` FOREIGN KEY (`formation_id`) REFERENCES `formation`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_cv_id_fkey` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_skill_id_fkey` FOREIGN KEY (`skill_id`) REFERENCES `skill`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `template` ADD CONSTRAINT `template_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- RenameIndex
ALTER TABLE `application` RENAME INDEX `cv_interactif_id` TO `application_cv_interactif_id_idx`;

-- RenameIndex
ALTER TABLE `application` RENAME INDEX `job_offer_id` TO `application_job_offer_id_idx`;

-- RenameIndex
ALTER TABLE `application` RENAME INDEX `template_id` TO `application_template_id_idx`;

-- RenameIndex
ALTER TABLE `cv_interactif` RENAME INDEX `user_id` TO `cv_interactif_user_id_idx`;

-- RenameIndex
ALTER TABLE `job_offer` RENAME INDEX `enterprise_id` TO `job_offer_enterprise_id_idx`;

-- RenameIndex
ALTER TABLE `job_offer` RENAME INDEX `user_id` TO `job_offer_user_id_idx`;

-- RenameIndex
ALTER TABLE `question` RENAME INDEX `job_offer_id` TO `question_job_offer_id_idx`;

-- RenameIndex
ALTER TABLE `template` RENAME INDEX `user_id` TO `template_user_id_idx`;

-- RenameIndex
ALTER TABLE `user` RENAME INDEX `email` TO `user_email_key`;
