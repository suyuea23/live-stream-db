/*
 Navicat Premium Data Transfer

 Source Server         : localhost_3306
 Source Server Type    : MySQL
 Source Server Version : 80041
 Source Host           : localhost:3306
 Source Schema         : livestream

 Target Server Type    : MySQL
 Target Server Version : 80041
 File Encoding         : 65001

 Date: 08/12/2025 10:45:01
*/
CREATE DATABASE livestream;
USE livestream;
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for comment
-- ----------------------------
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment`  (
  `comment_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `room_id` bigint NOT NULL,
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`comment_id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE,
  INDEX `room_id`(`room_id`) USING BTREE,
  CONSTRAINT `room_id` FOREIGN KEY (`room_id`) REFERENCES `live_room` (`room_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `user_id` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of comment
-- ----------------------------

-- ----------------------------
-- Table structure for gift
-- ----------------------------
DROP TABLE IF EXISTS `gift`;
CREATE TABLE `gift`  (
  `gift_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `price` int NOT NULL,
  PRIMARY KEY (`gift_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gift
-- ----------------------------
INSERT INTO `gift` VALUES (1, '盛典门票', 1);
INSERT INTO `gift` VALUES (2, '人气票', 1);
INSERT INTO `gift` VALUES (3, '心动盲盒', 150);
INSERT INTO `gift` VALUES (4, '星源水晶球', 1000);
INSERT INTO `gift` VALUES (5, '粉丝团灯牌', 1);
INSERT INTO `gift` VALUES (6, '幸运盲盒', 50);
INSERT INTO `gift` VALUES (7, '单推', 99);
INSERT INTO `gift` VALUES (8, '告白气球', 2000);
INSERT INTO `gift` VALUES (9, '摸摸头', 99);
INSERT INTO `gift` VALUES (10, '璀璨灯火', 1314);
INSERT INTO `gift` VALUES (11, '舞台天王', 6666);
INSERT INTO `gift` VALUES (12, '好活当赏', 6666);
INSERT INTO `gift` VALUES (13, '干杯', 299);

-- ----------------------------
-- Table structure for gift_record
-- ----------------------------
DROP TABLE IF EXISTS `gift_record`;
CREATE TABLE `gift_record`  (
  `record_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `anchor_id` bigint NULL DEFAULT NULL,
  `gift_id` int NOT NULL,
  `count` int NOT NULL,
  `total_cost` int NULL DEFAULT NULL,
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `userid`(`user_id`) USING BTREE,
  INDEX `anchor`(`anchor_id`) USING BTREE,
  INDEX `giftid`(`gift_id`) USING BTREE,
  CONSTRAINT `anchor` FOREIGN KEY (`anchor_id`) REFERENCES `user` (`account`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `giftid` FOREIGN KEY (`gift_id`) REFERENCES `gift` (`gift_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `userid` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of gift_record
-- ----------------------------
INSERT INTO `gift_record` VALUES (1, 9, 114514, 3, 1, 150, '2025-12-08 09:24:45');
INSERT INTO `gift_record` VALUES (2, 9, 114514, 10, 1, 1314, '2025-12-08 09:33:35');
INSERT INTO `gift_record` VALUES (3, 9, 114514, 11, 10, 66660, '2025-12-08 09:36:43');

-- ----------------------------
-- Table structure for live_room
-- ----------------------------
DROP TABLE IF EXISTS `live_room`;
CREATE TABLE `live_room`  (
  `room_id` bigint NOT NULL,
  `anchor_id` bigint NOT NULL,
  `title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` tinyint NULL DEFAULT NULL,
  `online_count` int NULL DEFAULT NULL,
  `start_time` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `end_time` timestamp NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`room_id`) USING BTREE,
  INDEX `anchor_id`(`anchor_id`) USING BTREE,
  INDEX `room_id`(`room_id`) USING BTREE,
  CONSTRAINT `anchor_id` FOREIGN KEY (`anchor_id`) REFERENCES `user` (`account`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of live_room
-- ----------------------------
INSERT INTO `live_room` VALUES (47377, 104, '泠鸢yousa的直播间', 2, 1111, '2025-12-08 09:18:26', '2025-12-08 09:18:26');
INSERT INTO `live_room` VALUES (48743, 101, 'hanser的直播间', 2, 999, '2025-12-08 09:19:34', '2025-12-08 09:19:37');
INSERT INTO `live_room` VALUES (392523, 102, '多多poi、的直播间', 2, 555, '2025-12-08 09:16:56', '2025-12-08 09:16:56');
INSERT INTO `live_room` VALUES (1546736, 103, '洛天依的直播间', 2, 666, '2025-12-08 09:16:33', '2025-12-08 09:16:33');
INSERT INTO `live_room` VALUES (8792912, 107, '咩栗的直播间', 2, 777, '2025-12-08 09:16:38', '2025-12-08 09:16:38');
INSERT INTO `live_room` VALUES (15152878, 105, '鹿乃ちゃん的直播间', 2, 888, '2025-12-08 09:16:40', '2025-12-08 09:16:40');
INSERT INTO `live_room` VALUES (22384516, 106, '呜米的直播间', 2, 2222, '2025-12-08 09:19:25', '2025-12-08 09:19:29');

-- ----------------------------
-- Table structure for recharge
-- ----------------------------
DROP TABLE IF EXISTS `recharge`;
CREATE TABLE `recharge`  (
  `recharge_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `rmb_amount` decimal(10, 2) NOT NULL,
  `vitual_amount` int NOT NULL,
  `pay_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `status` tinyint NULL DEFAULT 0 COMMENT '支付状态：0－待支付，1－成功，2－失败(默认0)',
  `create_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`recharge_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of recharge
-- ----------------------------

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT,
  `account` bigint NOT NULL COMMENT '登录账号',
  `user_pd` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `nickname` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `role` tinyint NOT NULL COMMENT '角色：0 - 普通用户，1 - 主播，2 - 管理员（非空，主播 / 管理员需单独配置）',
  `register_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`) USING BTREE,
  INDEX `account`(`account`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 101, '123', 'hanser', 1, '2025-12-08 09:05:56');
INSERT INTO `user` VALUES (2, 102, '123', '多多poi、', 1, '2025-12-08 09:05:25');
INSERT INTO `user` VALUES (3, 103, '123', '洛天依', 1, '2025-12-08 09:06:18');
INSERT INTO `user` VALUES (4, 104, '123', '泠鸢yousa', 1, '2025-12-08 09:06:30');
INSERT INTO `user` VALUES (5, 105, '123', '鹿乃ちゃん', 1, '2025-12-08 09:06:38');
INSERT INTO `user` VALUES (6, 106, '123', '呜米', 1, '2025-12-08 09:06:46');
INSERT INTO `user` VALUES (7, 107, '123', '咩栗', 1, '2025-12-08 09:06:59');
INSERT INTO `user` VALUES (8, 100, '123456', 'admin', 2, '2025-12-08 09:21:34');
INSERT INTO `user` VALUES (9, 114514, '123456', 'chofeng', 0, '2025-12-08 09:22:05');

-- ----------------------------
-- Table structure for virtual_account
-- ----------------------------
DROP TABLE IF EXISTS `virtual_account`;
CREATE TABLE `virtual_account`  (
  `account_id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NULL DEFAULT NULL,
  `balance` int NULL DEFAULT 0,
  `update_time` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`account_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '虚拟币账户表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of virtual_account
-- ----------------------------
INSERT INTO `virtual_account` VALUES (100, 8, 99999999, '2025-12-08 09:52:14');
INSERT INTO `virtual_account` VALUES (114514, 9, 987654321, '2025-12-08 09:51:01');

-- ----------------------------
-- Triggers structure for table gift_record
-- ----------------------------
DROP TRIGGER IF EXISTS `before_insert_gift_record`;
delimiter ;;
CREATE TRIGGER `before_insert_gift_record` BEFORE INSERT ON `gift_record` FOR EACH ROW BEGIN
IF NEW.create_time IS NULL THEN
SET NEW.create_time = NOW();
END IF;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table gift_record
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_gift_record_insert_total_cost`;
delimiter ;;
CREATE TRIGGER `tr_gift_record_insert_total_cost` BEFORE INSERT ON `gift_record` FOR EACH ROW BEGIN
    SET NEW.total_cost = IFNULL(
        (SELECT g.price * NEW.count FROM gift g WHERE g.gift_id = NEW.gift_id),
        0
    );
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table gift_record
-- ----------------------------
DROP TRIGGER IF EXISTS `tr_gift_record_insert_anchor_id`;
delimiter ;;
CREATE TRIGGER `tr_gift_record_insert_anchor_id` BEFORE INSERT ON `gift_record` FOR EACH ROW BEGIN
    SET NEW.anchor_id = IFNULL(
        (SELECT u.account FROM user u WHERE u.user_id = NEW.user_id),
        ''
    );
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table user
-- ----------------------------
DROP TRIGGER IF EXISTS `before_insert_user`;
delimiter ;;
CREATE TRIGGER `before_insert_user` BEFORE INSERT ON `user` FOR EACH ROW BEGIN
IF NEW.register_time IS NULL THEN
SET NEW.register_time = NOW();
END IF;
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table virtual_account
-- ----------------------------
DROP TRIGGER IF EXISTS `id`;
delimiter ;;
CREATE TRIGGER `id` BEFORE INSERT ON `virtual_account` FOR EACH ROW BEGIN
    SET NEW.user_id = IFNULL(
        (SELECT u.user_id FROM user u WHERE u.account = NEW.account_id),
        ''
    );
END
;;
delimiter ;

-- ----------------------------
-- Triggers structure for table virtual_account
-- ----------------------------
DROP TRIGGER IF EXISTS `time`;
delimiter ;;
CREATE TRIGGER `time` BEFORE INSERT ON `virtual_account` FOR EACH ROW BEGIN
IF NEW.update_time IS NULL THEN
SET NEW.update_time = NOW();
END IF;
END
;;
delimiter ;

SET FOREIGN_KEY_CHECKS = 1;
