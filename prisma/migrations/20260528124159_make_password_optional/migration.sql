/*
  Warnings:

  - The primary key for the `application` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `cv_has_experience` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `cv_has_formation` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `cv_has_skill` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `cv_interactif` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `enterprise` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `experience` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `formation` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `interaction` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `job_offer` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `question` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `skill` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `template` table will be changed. If it partially fails, the table could be left without primary key constraint.
  - The primary key for the `user` table will be changed. If it partially fails, the table could be left without primary key constraint.

*/
-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_cv_interactif_id_fkey`;

-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_job_offer_id_fkey`;

-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_template_id_fkey`;

-- DropForeignKey
ALTER TABLE `application` DROP FOREIGN KEY `application_user_id_fkey`;

-- DropForeignKey
ALTER TABLE `cv_has_experience` DROP FOREIGN KEY `cv_has_experience_cv_id_fkey`;

-- DropForeignKey
ALTER TABLE `cv_has_experience` DROP FOREIGN KEY `cv_has_experience_experience_id_fkey`;

-- DropForeignKey
ALTER TABLE `cv_has_formation` DROP FOREIGN KEY `cv_has_formation_cv_id_fkey`;

-- DropForeignKey
ALTER TABLE `cv_has_formation` DROP FOREIGN KEY `cv_has_formation_formation_id_fkey`;

-- DropForeignKey
ALTER TABLE `cv_has_skill` DROP FOREIGN KEY `cv_has_skill_cv_id_fkey`;

-- DropForeignKey
ALTER TABLE `cv_has_skill` DROP FOREIGN KEY `cv_has_skill_skill_id_fkey`;

-- DropForeignKey
ALTER TABLE `cv_interactif` DROP FOREIGN KEY `cv_interactif_user_id_fkey`;

-- DropForeignKey
ALTER TABLE `experience` DROP FOREIGN KEY `experience_owner_id_fkey`;

-- DropForeignKey
ALTER TABLE `formation` DROP FOREIGN KEY `formation_owner_id_fkey`;

-- DropForeignKey
ALTER TABLE `interaction` DROP FOREIGN KEY `interaction_application_id_fkey`;

-- DropForeignKey
ALTER TABLE `job_offer` DROP FOREIGN KEY `job_offer_enterprise_id_fkey`;

-- DropForeignKey
ALTER TABLE `job_offer` DROP FOREIGN KEY `job_offer_user_id_fkey`;

-- DropForeignKey
ALTER TABLE `question` DROP FOREIGN KEY `question_job_offer_id_fkey`;

-- DropForeignKey
ALTER TABLE `skill` DROP FOREIGN KEY `skill_owner_id_fkey`;

-- DropForeignKey
ALTER TABLE `template` DROP FOREIGN KEY `template_user_id_fkey`;

-- DropIndex
DROP INDEX `cv_has_experience_experience_id_fkey` ON `cv_has_experience`;

-- DropIndex
DROP INDEX `cv_has_formation_formation_id_fkey` ON `cv_has_formation`;

-- DropIndex
DROP INDEX `cv_has_skill_skill_id_fkey` ON `cv_has_skill`;

-- AlterTable
ALTER TABLE `application` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `user_id` VARCHAR(191) NOT NULL,
    MODIFY `job_offer_id` VARCHAR(191) NOT NULL,
    MODIFY `template_id` VARCHAR(191) NULL,
    MODIFY `cv_interactif_id` VARCHAR(191) NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `cv_has_experience` DROP PRIMARY KEY,
    MODIFY `cv_id` VARCHAR(191) NOT NULL,
    MODIFY `experience_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`cv_id`, `experience_id`);

-- AlterTable
ALTER TABLE `cv_has_formation` DROP PRIMARY KEY,
    MODIFY `cv_id` VARCHAR(191) NOT NULL,
    MODIFY `formation_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`cv_id`, `formation_id`);

-- AlterTable
ALTER TABLE `cv_has_skill` DROP PRIMARY KEY,
    MODIFY `cv_id` VARCHAR(191) NOT NULL,
    MODIFY `skill_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`cv_id`, `skill_id`);

-- AlterTable
ALTER TABLE `cv_interactif` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `share_link` VARCHAR(191) NOT NULL,
    MODIFY `user_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `enterprise` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `experience` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `owner_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `formation` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `owner_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `interaction` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `application_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `job_offer` DROP PRIMARY KEY,
    ADD COLUMN `contractType` VARCHAR(255) NULL,
    ADD COLUMN `location` VARCHAR(255) NULL,
    ADD COLUMN `salary` VARCHAR(255) NULL,
    ADD COLUMN `technologies` JSON NULL,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `enterprise_id` VARCHAR(191) NULL,
    MODIFY `user_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `question` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `job_offer_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `skill` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `owner_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `template` DROP PRIMARY KEY,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `user_id` VARCHAR(191) NOT NULL,
    ADD PRIMARY KEY (`id`);

-- AlterTable
ALTER TABLE `user` DROP PRIMARY KEY,
    ADD COLUMN `refreshToken` VARCHAR(255) NULL,
    MODIFY `id` VARCHAR(191) NOT NULL,
    MODIFY `password` VARCHAR(255) NULL,
    ADD PRIMARY KEY (`id`);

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
ALTER TABLE `experience` ADD CONSTRAINT `experience_owner_id_fkey` FOREIGN KEY (`owner_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_cv_id_fkey` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_experience_id_fkey` FOREIGN KEY (`experience_id`) REFERENCES `experience`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `formation` ADD CONSTRAINT `formation_owner_id_fkey` FOREIGN KEY (`owner_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_cv_id_fkey` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_formation_id_fkey` FOREIGN KEY (`formation_id`) REFERENCES `formation`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `skill` ADD CONSTRAINT `skill_owner_id_fkey` FOREIGN KEY (`owner_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_cv_id_fkey` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_skill_id_fkey` FOREIGN KEY (`skill_id`) REFERENCES `skill`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `template` ADD CONSTRAINT `template_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;
