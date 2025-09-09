-- ------github commit hooks触发---------
-- 作者: TTT1231
-- 邮箱: 1799405509@qq.com
-- Git分支: main
-- 关联提交: aeb6ed4
-- 提交日期: 2025-09-09 15:33:43

-- -----------sh 脚本生成----------------
-- 迁移ID: 20250908082440_init_db_structure
-- 创建日期: 2025-09-09 15:18:04
-- 变更摘要: 初始化数据库表结构
-- 回滚方案: 删除全部表


-- CreateTable
CREATE TABLE `csp_reports` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `csp_report` TEXT NOT NULL,
    `csp_json` JSON NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `ip_address` VARCHAR(255) NULL,
    `user_agent` VARCHAR(255) NULL,
    `nonce` VARCHAR(255) NULL,
    `report_url` VARCHAR(255) NULL,

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `kaixiang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `kaixiang_name` VARCHAR(20) NOT NULL,
    `unbox_run_beat` VARCHAR(50) NOT NULL,
    `box_empty_run_time` VARCHAR(50) NULL,
    `robot_load` VARCHAR(50) NOT NULL,
    `working_radius` VARCHAR(20) NULL,
    `air_source_requirement` VARCHAR(20) NULL,
    `communication_mode` VARCHAR(20) NULL,
    `material` VARCHAR(100) NULL,
    `ambient_temperature` VARCHAR(20) NULL,
    `ambient_humidity` VARCHAR(50) NULL,
    `rated_voltage` VARCHAR(20) NULL,
    `equipment_noise` VARCHAR(20) NULL,
    `equipment_footprint` VARCHAR(50) NULL,
    `ip_level` VARCHAR(10) NULL,
    `butt_height` VARCHAR(20) NULL,
    `conversion_time` VARCHAR(255) NULL,
    `air_consumption` VARCHAR(20) NULL,
    `carton_direction` VARCHAR(255) NULL,
    `carton_size` VARCHAR(100) NULL,
    `product_size` VARCHAR(100) NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `productType` ENUM('OB') NOT NULL DEFAULT 'OB',

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `kaixiang_config` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `kaixiang_id` INTEGER NOT NULL,
    `item_category` VARCHAR(50) NOT NULL,
    `item_name` VARCHAR(50) NOT NULL,
    `main_configuration` VARCHAR(100) NULL,
    `brand` VARCHAR(50) NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    INDEX `kaixiang_id`(`kaixiang_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `maduo` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `mdName` VARCHAR(100) NOT NULL,
    `payload` INTEGER NOT NULL,
    `workRadius` INTEGER NOT NULL,
    `mdMaxHeight` INTEGER NOT NULL,
    `mdMaxSpeed` INTEGER NOT NULL,
    `maxPowerConsumption` FLOAT NOT NULL,
    `mdWeight` INTEGER NOT NULL,
    `footLengh` INTEGER NOT NULL,
    `footHeight` INTEGER NOT NULL,
    `minFactoryHeight` FLOAT NOT NULL,
    `productType` ENUM('MD', 'OB', 'PB', 'SK') NOT NULL DEFAULT 'MD',

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `mdproject` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `projectId` INTEGER NOT NULL,
    `projectName` VARCHAR(255) NOT NULL,
    `fileType` VARCHAR(255) NOT NULL DEFAULT 'zip',
    `file_size` FLOAT NULL,
    `file_data` LONGBLOB NOT NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    INDEX `projectId`(`projectId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `opproject` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `projectId` INTEGER NOT NULL,
    `projectName` VARCHAR(255) NOT NULL,
    `fileType` VARCHAR(255) NOT NULL DEFAULT 'zip',
    `file_size` FLOAT NULL,
    `file_data` LONGBLOB NOT NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    INDEX `projectId`(`projectId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `users` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `userName` VARCHAR(50) NULL,
    `userEmail` VARCHAR(100) NULL,
    `userAccount` VARCHAR(50) NOT NULL,
    `userPassword` VARCHAR(100) NOT NULL,
    `userPhone` VARCHAR(20) NULL,
    `userAddress` VARCHAR(200) NULL,
    `userCompanyName` VARCHAR(100) NULL,
    `userFirstName` VARCHAR(10) NULL,
    `userSex` ENUM('男', '女') NOT NULL,
    `userAuth` ENUM('超级管理员', '管理员', '普通用户') NOT NULL DEFAULT '普通用户',

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `zhuangxiang` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `zhuangxiangName` VARCHAR(100) NOT NULL,
    `workSpeedMin` INTEGER NOT NULL,
    `workSpeedMax` INTEGER NOT NULL,
    `suitProductSize` VARCHAR(100) NOT NULL,
    `suitBoxSize` VARCHAR(200) NOT NULL,
    `suitProduct` VARCHAR(200) NOT NULL,
    `maxAdvantage` VARCHAR(100) NOT NULL,
    `mainMatrial` VARCHAR(255) NOT NULL,
    `maxKW` INTEGER NOT NULL,
    `extraPayload` VARCHAR(100) NOT NULL,
    `profileSize` VARCHAR(200) NOT NULL,
    `coordinateRobot` VARCHAR(100) NOT NULL,
    `pbWeight` INTEGER NOT NULL,
    `productType` ENUM('PB') NOT NULL DEFAULT 'PB',

    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `zhuangxiang_config` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `zhuangxiang_id` INTEGER NOT NULL,
    `component_type` VARCHAR(50) NOT NULL,
    `brand` VARCHAR(100) NOT NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    INDEX `idx_zhuangxiang_id`(`zhuangxiang_id`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- CreateTable
CREATE TABLE `zhuangxiangproject` (
    `id` INTEGER NOT NULL AUTO_INCREMENT,
    `projectId` INTEGER NOT NULL,
    `projectName` VARCHAR(255) NOT NULL,
    `fileType` VARCHAR(255) NOT NULL DEFAULT 'zip',
    `file_size` FLOAT NULL,
    `file_data` LONGBLOB NOT NULL,
    `created_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),
    `updated_at` TIMESTAMP(0) NULL DEFAULT CURRENT_TIMESTAMP(0),

    INDEX `projectId`(`projectId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `kaixiang_config` ADD CONSTRAINT `kaixiang_config_ibfk_1` FOREIGN KEY (`kaixiang_id`) REFERENCES `kaixiang`(`id`) ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `mdproject` ADD CONSTRAINT `mdproject_ibfk_1` FOREIGN KEY (`projectId`) REFERENCES `maduo`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `opproject` ADD CONSTRAINT `opproject_ibfk_1` FOREIGN KEY (`projectId`) REFERENCES `kaixiang`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE `zhuangxiang_config` ADD CONSTRAINT `fk_zhuangxiang_config` FOREIGN KEY (`zhuangxiang_id`) REFERENCES `zhuangxiang`(`id`) ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `zhuangxiangproject` ADD CONSTRAINT `zhuangxiangproject_ibfk_1` FOREIGN KEY (`projectId`) REFERENCES `zhuangxiang`(`id`) ON DELETE NO ACTION ON UPDATE NO ACTION;
