/*
  Warnings:

  - You are about to drop the `User` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropTable
DROP TABLE `User`;

-- CreateTable
CREATE TABLE `application` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `send_date` DATETIME(0) NULL,
    `content_generated` TEXT NULL,
    `cv_link_tracking` VARCHAR(50) NULL,
    `status` ENUM('Draft', 'Sent', 'Viewed', 'Replied', 'Refused') NULL DEFAULT 'Draft',
    `user_id` INTEGER NOT NULL,
    `job_offer_id` INTEGER NOT NULL,
    `recruiter_id` INTEGER NULL,
    `template_id` INTEGER NULL,
    `cv_interactif_id` INTEGER NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    INDEX `cv_interactif_id`(`cv_interactif_id`),
    INDEX `job_offer_id`(`job_offer_id`),
    INDEX `recruiter_id`(`recruiter_id`),
    INDEX `template_id`(`template_id`),
    INDEX `user_id`(`user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `cv_has_experience` (
    `cv_id` INTEGER NOT NULL,
    `experience_id` INTEGER NOT NULL,

    INDEX `experience_id`(`experience_id`),
    PRIMARY KEY (`cv_id`, `experience_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `cv_has_formation` (
    `cv_id` INTEGER NOT NULL,
    `formation_id` INTEGER NOT NULL,

    INDEX `formation_id`(`formation_id`),
    PRIMARY KEY (`cv_id`, `formation_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `cv_has_skill` (
    `cv_id` INTEGER NOT NULL,
    `skill_id` INTEGER NOT NULL,

    INDEX `skill_id`(`skill_id`),
    PRIMARY KEY (`cv_id`, `skill_id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `cv_interactif` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(50) NULL,
    `visibility` BOOLEAN NULL DEFAULT true,
    `share_link` VARCHAR(255) NULL,
    `user_id` INTEGER NULL,

    INDEX `user_id`(`user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `enterprise` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL,
    `description` TEXT NULL,
    `technical_information` TEXT NULL,
    `contact_information` TEXT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `experience` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(50) NULL,
    `content` TEXT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `formation` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(50) NULL,
    `content` TEXT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `interaction` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `type` ENUM('Appel', 'Mail', 'Entretien', 'Autre') NULL,
    `date` DATETIME(0) NULL,
    `content` TEXT NULL,
    `job_offer_id` INTEGER NULL,

    INDEX `job_offer_id`(`job_offer_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `job_offer` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `source_link` VARCHAR(255) NULL,
    `title` VARCHAR(50) NOT NULL,
    `description` TEXT NULL,
    `status_crm` VARCHAR(50) NULL,
    `enterprise_id` INTEGER NULL,
    `user_id` INTEGER NULL,

    INDEX `enterprise_id`(`enterprise_id`),
    INDEX `user_id`(`user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `question` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `content` TEXT NULL,
    `job_offer_id` INTEGER NULL,

    INDEX `job_offer_id`(`job_offer_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `recruiter` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NULL,
    `enterprise_id` INTEGER NULL,

    INDEX `enterprise_id`(`enterprise_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `skill` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(50) NULL,
    `content` TEXT NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `template` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `title` VARCHAR(50) NULL,
    `content` TEXT NULL,
    `user_id` INTEGER NULL,

    INDEX `user_id`(`user_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `user` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NULL,
    `firstname` VARCHAR(50) NULL,
    `mail` VARCHAR(50) NOT NULL,
    `password` VARCHAR(100) NOT NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    UNIQUE INDEX `mail`(`mail`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_2` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_3` FOREIGN KEY (`recruiter_id`) REFERENCES `recruiter`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_4` FOREIGN KEY (`template_id`) REFERENCES `template`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `application` ADD CONSTRAINT `application_ibfk_5` FOREIGN KEY (`cv_interactif_id`) REFERENCES `cv_interactif`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_ibfk_1` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_experience` ADD CONSTRAINT `cv_has_experience_ibfk_2` FOREIGN KEY (`experience_id`) REFERENCES `experience`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_ibfk_1` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_formation` ADD CONSTRAINT `cv_has_formation_ibfk_2` FOREIGN KEY (`formation_id`) REFERENCES `formation`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_ibfk_1` FOREIGN KEY (`cv_id`) REFERENCES `cv_interactif`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_has_skill` ADD CONSTRAINT `cv_has_skill_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skill`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `cv_interactif` ADD CONSTRAINT `cv_interactif_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `interaction` ADD CONSTRAINT `interaction_ibfk_1` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `job_offer` ADD CONSTRAINT `job_offer_ibfk_1` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `job_offer` ADD CONSTRAINT `job_offer_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `question` ADD CONSTRAINT `question_ibfk_1` FOREIGN KEY (`job_offer_id`) REFERENCES `job_offer`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `recruiter` ADD CONSTRAINT `recruiter_ibfk_1` FOREIGN KEY (`enterprise_id`) REFERENCES `enterprise`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `template` ADD CONSTRAINT `template_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
