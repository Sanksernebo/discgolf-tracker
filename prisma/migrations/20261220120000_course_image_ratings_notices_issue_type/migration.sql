-- AlterTable
ALTER TABLE `Course` ADD COLUMN `imageUrl` VARCHAR(191) NULL;

-- AlterTable
ALTER TABLE `IssueReport` ADD COLUMN `issueType` VARCHAR(191) NULL;

-- CreateTable
CREATE TABLE `CourseRating` (
    `id` VARCHAR(191) NOT NULL,
    `courseId` VARCHAR(191) NOT NULL,
    `deviceId` VARCHAR(191) NOT NULL,
    `overall` DOUBLE NOT NULL,
    `maintenance` INTEGER NOT NULL,
    `teeArea` INTEGER NOT NULL,
    `experience` INTEGER NOT NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `CourseRating_courseId_createdAt_idx`(`courseId`, `createdAt`),
    UNIQUE INDEX `CourseRating_courseId_deviceId_key`(`courseId`, `deviceId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `CourseNotice` (
    `id` VARCHAR(191) NOT NULL,
    `courseId` VARCHAR(191) NOT NULL,
    `type` VARCHAR(191) NOT NULL DEFAULT 'info',
    `titleEt` VARCHAR(160) NOT NULL,
    `titleEn` VARCHAR(160) NOT NULL,
    `messageEt` TEXT NOT NULL,
    `messageEn` TEXT NOT NULL,
    `isActive` BOOLEAN NOT NULL DEFAULT true,
    `startsAt` DATETIME(3) NULL,
    `endsAt` DATETIME(3) NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
    `updatedAt` DATETIME(3) NOT NULL,

    INDEX `CourseNotice_courseId_isActive_idx`(`courseId`, `isActive`),
    INDEX `CourseNotice_courseId_startsAt_endsAt_idx`(`courseId`, `startsAt`, `endsAt`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateIndex
CREATE INDEX `IssueReport_issueType_status_idx` ON `IssueReport`(`issueType`, `status`);

-- AddForeignKey
ALTER TABLE `CourseRating` ADD CONSTRAINT `CourseRating_courseId_fkey` FOREIGN KEY (`courseId`) REFERENCES `Course`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `CourseNotice` ADD CONSTRAINT `CourseNotice_courseId_fkey` FOREIGN KEY (`courseId`) REFERENCES `Course`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

