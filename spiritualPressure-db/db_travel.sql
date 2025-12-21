
/*
 Navicat Premium Dump SQL

 Source Server         : localhost-3306
 Source Server Type    : MySQL
 Source Server Version : 80044 (8.0.44)
 Source Host           : localhost:3306
 Source Schema         : db_travel

 Target Server Type    : MySQL
 Target Server Version : 80044 (8.0.44)
 File Encoding         : 65001

 Date: 21/12/2025 11:44:22
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for admin
-- ----------------------------
DROP TABLE IF EXISTS `admin`;
CREATE TABLE `admin`  (
                          `id` int NOT NULL,
                          `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                          `password` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                          PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for chat_groups
-- ----------------------------
DROP TABLE IF EXISTS `chat_groups`;
CREATE TABLE `chat_groups`  (
                                `id` bigint NOT NULL AUTO_INCREMENT,
                                `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
                                `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL,
                                `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
                                `creator_id` bigint NOT NULL,
                                `max_members` int NULL DEFAULT 500,
                                `status` int NULL DEFAULT NULL,
                                `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                PRIMARY KEY (`id`) USING BTREE,
                                INDEX `idx_creator_id`(`creator_id` ASC) USING BTREE,
                                INDEX `idx_status`(`status` ASC) USING BTREE,
                                CONSTRAINT `chat_groups_ibfk_1` FOREIGN KEY (`creator_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for chat_meoji
-- ----------------------------
DROP TABLE IF EXISTS `chat_meoji`;
CREATE TABLE `chat_meoji`  (
                               `id` int NOT NULL AUTO_INCREMENT,
                               `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                               `description` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                               `emoji_char` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                               `emoji_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                               `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                               `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                               PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for community
-- ----------------------------
DROP TABLE IF EXISTS `community`;
CREATE TABLE `community`  (
                              `id` int NOT NULL AUTO_INCREMENT,
                              `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                              `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                              `imageUrl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                              `memberCount` int NOT NULL DEFAULT 0,
                              `createdAt` datetime NOT NULL,
                              `updatedAt` datetime NOT NULL,
                              `creatorId` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                              PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for emoji_image
-- ----------------------------
DROP TABLE IF EXISTS `emoji_image`;
CREATE TABLE `emoji_image`  (
                                `id` int NOT NULL AUTO_INCREMENT,
                                `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                                `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for friend_requests
-- ----------------------------
DROP TABLE IF EXISTS `friend_requests`;
CREATE TABLE `friend_requests`  (
                                    `id` bigint NOT NULL AUTO_INCREMENT,
                                    `sender_id` bigint NOT NULL,
                                    `receiver_id` bigint NOT NULL,
                                    `message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '申请附言',
                                    `status` int NULL DEFAULT NULL,
                                    `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                    `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                    PRIMARY KEY (`id`) USING BTREE,
                                    INDEX `idx_sender_id`(`sender_id` ASC) USING BTREE,
                                    INDEX `idx_receiver_id`(`receiver_id` ASC) USING BTREE,
                                    INDEX `idx_status`(`status` ASC) USING BTREE,
                                    CONSTRAINT `friend_requests_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
                                    CONSTRAINT `friend_requests_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_chat_messages
-- ----------------------------
DROP TABLE IF EXISTS `group_chat_messages`;
CREATE TABLE `group_chat_messages`  (
                                        `id` bigint NOT NULL AUTO_INCREMENT,
                                        `group_id` bigint NOT NULL,
                                        `sender_id` bigint NOT NULL,
                                        `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
                                        `message_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'TEXT' COMMENT 'TEXT, IMAGE, FILE, VOICE, VIDEO',
                                        `file_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件消息的URL',
                                        `file_size` bigint NULL DEFAULT 0 COMMENT '文件大小(字节)',
                                        `duration` int NULL DEFAULT 0 COMMENT '音频/视频时长(秒)',
                                        `send_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                        `status` int NULL DEFAULT NULL,
                                        PRIMARY KEY (`id`) USING BTREE,
                                        INDEX `idx_group_id`(`group_id` ASC) USING BTREE,
                                        INDEX `idx_sender_id`(`sender_id` ASC) USING BTREE,
                                        INDEX `idx_send_time`(`send_time` ASC) USING BTREE,
                                        CONSTRAINT `group_chat_messages_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `chat_groups` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
                                        CONSTRAINT `group_chat_messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for group_members
-- ----------------------------
DROP TABLE IF EXISTS `group_members`;
CREATE TABLE `group_members`  (
                                  `id` bigint NOT NULL AUTO_INCREMENT,
                                  `group_id` bigint NOT NULL,
                                  `user_id` bigint NOT NULL,
                                  `role` int NULL DEFAULT NULL,
                                  `join_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                  `last_read_message_id` bigint NULL DEFAULT 0 COMMENT '最后读取的消息ID',
                                  `status` int NULL DEFAULT NULL,
                                  PRIMARY KEY (`id`) USING BTREE,
                                  UNIQUE INDEX `uk_group_user`(`group_id` ASC, `user_id` ASC) USING BTREE,
                                  INDEX `idx_group_id`(`group_id` ASC) USING BTREE,
                                  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
                                  INDEX `idx_role`(`role` ASC) USING BTREE,
                                  CONSTRAINT `group_members_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `chat_groups` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
                                  CONSTRAINT `group_members_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for message_read_status
-- ----------------------------
DROP TABLE IF EXISTS `message_read_status`;
CREATE TABLE `message_read_status`  (
                                        `id` bigint NOT NULL AUTO_INCREMENT,
                                        `message_id` bigint NOT NULL,
                                        `user_id` bigint NOT NULL,
                                        `group_id` bigint NOT NULL,
                                        `read_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                        PRIMARY KEY (`id`) USING BTREE,
                                        UNIQUE INDEX `uk_message_user`(`message_id` ASC, `user_id` ASC) USING BTREE,
                                        INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
                                        INDEX `idx_group_id`(`group_id` ASC) USING BTREE,
                                        CONSTRAINT `message_read_status_ibfk_1` FOREIGN KEY (`message_id`) REFERENCES `group_chat_messages` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
                                        CONSTRAINT `message_read_status_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
                                        CONSTRAINT `message_read_status_ibfk_3` FOREIGN KEY (`group_id`) REFERENCES `chat_groups` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for months
-- ----------------------------
DROP TABLE IF EXISTS `months`;
CREATE TABLE `months`  (
                           `id` int NOT NULL AUTO_INCREMENT,
                           `created_at` datetime(6) NULL DEFAULT NULL,
                           `month_name` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                           PRIMARY KEY (`id`) USING BTREE,
                           UNIQUE INDEX `UK55l2j7yipysprj827839si1qw`(`month_name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of months
-- ----------------------------
INSERT INTO `months` VALUES (1, '2024-01-01 00:00:00.000000', '一月');
INSERT INTO `months` VALUES (2, '2024-01-01 00:00:00.000000', '二月');
INSERT INTO `months` VALUES (3, '2024-01-01 00:00:00.000000', '三月');
INSERT INTO `months` VALUES (4, '2024-01-01 00:00:00.000000', '四月');
INSERT INTO `months` VALUES (5, '2024-01-01 00:00:00.000000', '五月');
INSERT INTO `months` VALUES (6, '2024-01-01 00:00:00.000000', '六月');
INSERT INTO `months` VALUES (7, '2024-01-01 00:00:00.000000', '七月');
INSERT INTO `months` VALUES (8, '2024-01-01 00:00:00.000000', '八月');
INSERT INTO `months` VALUES (9, '2024-01-01 00:00:00.000000', '九月');
INSERT INTO `months` VALUES (10, '2024-01-01 00:00:00.000000', '十月');
INSERT INTO `months` VALUES (11, '2024-01-01 00:00:00.000000', '十一月');
INSERT INTO `months` VALUES (12, '2024-01-01 00:00:00.000000', '十二月');

-- ----------------------------
-- Table structure for myorders
-- ----------------------------
DROP TABLE IF EXISTS `myorders`;
CREATE TABLE `myorders`  (
                             `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                             `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                             `item_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                             `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                             `amount` decimal(10, 2) NOT NULL,
                             `status` enum('PENDING','PAID','COMPLETED') CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT 'PENDING',
                             `create_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                             PRIMARY KEY (`order_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for post_images
-- ----------------------------
DROP TABLE IF EXISTS `post_images`;
CREATE TABLE `post_images`  (
                                `id` bigint NOT NULL AUTO_INCREMENT,
                                `post_id` bigint NOT NULL,
                                `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                PRIMARY KEY (`id`) USING BTREE,
                                INDEX `post_id`(`post_id` ASC) USING BTREE,
                                CONSTRAINT `post_images_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `travel_posts` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for provinces
-- ----------------------------
DROP TABLE IF EXISTS `provinces`;
CREATE TABLE `provinces`  (
                              `id` int NOT NULL AUTO_INCREMENT,
                              `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '省份名称',
                              PRIMARY KEY (`id`) USING BTREE,
                              UNIQUE INDEX `name`(`name` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 35 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of provinces
-- ----------------------------
INSERT INTO `provinces` VALUES (1, '北京市');
INSERT INTO `provinces` VALUES (2, '上海市');
INSERT INTO `provinces` VALUES (3, '天津市');
INSERT INTO `provinces` VALUES (4, '重庆市');
INSERT INTO `provinces` VALUES (5, '河北省');
INSERT INTO `provinces` VALUES (6, '山西省');
INSERT INTO `provinces` VALUES (7, '辽宁省');
INSERT INTO `provinces` VALUES (8, '吉林省');
INSERT INTO `provinces` VALUES (9, '黑龙江省');
INSERT INTO `provinces` VALUES (10, '江苏省');
INSERT INTO `provinces` VALUES (11, '浙江省');
INSERT INTO `provinces` VALUES (12, '安徽省');
INSERT INTO `provinces` VALUES (13, '福建省');
INSERT INTO `provinces` VALUES (14, '江西省');
INSERT INTO `provinces` VALUES (15, '山东省');
INSERT INTO `provinces` VALUES (16, '河南省');
INSERT INTO `provinces` VALUES (17, '湖北省');
INSERT INTO `provinces` VALUES (18, '湖南省');
INSERT INTO `provinces` VALUES (19, '广东省');
INSERT INTO `provinces` VALUES (20, '海南省');
INSERT INTO `provinces` VALUES (21, '四川省');
INSERT INTO `provinces` VALUES (22, '贵州省');
INSERT INTO `provinces` VALUES (23, '云南省');
INSERT INTO `provinces` VALUES (24, '陕西省');
INSERT INTO `provinces` VALUES (25, '甘肃省');
INSERT INTO `provinces` VALUES (26, '青海省');
INSERT INTO `provinces` VALUES (27, '台湾省');
INSERT INTO `provinces` VALUES (28, '内蒙古自治区');
INSERT INTO `provinces` VALUES (29, '广西壮族自治区');
INSERT INTO `provinces` VALUES (30, '西藏自治区');
INSERT INTO `provinces` VALUES (31, '宁夏回族自治区');
INSERT INTO `provinces` VALUES (32, '新疆维吾尔自治区');
INSERT INTO `provinces` VALUES (33, '香港特别行政区');
INSERT INTO `provinces` VALUES (34, '澳门特别行政区');

-- ----------------------------
-- Table structure for cities
-- ----------------------------
DROP TABLE IF EXISTS `cities`;
CREATE TABLE `cities`  (
                          `id` int NOT NULL AUTO_INCREMENT,
                          `destination_id` int NOT NULL,
                          `city_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '城市名称',
                          `sort_order` int NULL DEFAULT NULL COMMENT '排序顺序',
                          `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                          PRIMARY KEY (`id`) USING BTREE,
                          INDEX `idx_destination_id`(`destination_id` ASC) USING BTREE,
                          CONSTRAINT `cities_ibfk_1` FOREIGN KEY (`destination_id`) REFERENCES `travel_destination` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cities
-- ----------------------------
INSERT INTO `cities` VALUES (1, 1, '北京', 1, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (2, 2, '上海', 1, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (3, 3, '广州', 1, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (4, 3, '深圳', 2, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (5, 4, '成都', 1, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (6, 4, '重庆', 2, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (7, 5, '杭州', 1, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (8, 6, '南京', 1, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (9, 7, '西安', 1, '2024-01-01 00:00:00');
INSERT INTO `cities` VALUES (10, 8, '厦门', 1, '2024-01-01 00:00:00');

-- ----------------------------
-- Table structure for region_tabs
-- ----------------------------
DROP TABLE IF EXISTS `region_tabs`;
CREATE TABLE `region_tabs`  (
                                `id` int NOT NULL AUTO_INCREMENT,
                                `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                `sort_order` int NULL DEFAULT NULL,
                                `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for single_chat_messages
-- ----------------------------
DROP TABLE IF EXISTS `single_chat_messages`;
CREATE TABLE `single_chat_messages`  (
                                         `id` bigint NOT NULL AUTO_INCREMENT,
                                         `sender_id` bigint NOT NULL,
                                         `receiver_id` bigint NOT NULL,
                                         `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
                                         `message_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT 'TEXT' COMMENT 'TEXT, IMAGE, FILE, VOICE, VIDEO',
                                         `file_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '文件消息的URL',
                                         `file_size` bigint NULL DEFAULT 0 COMMENT '文件大小(字节)',
                                         `duration` int NULL DEFAULT 0 COMMENT '音频/视频时长(秒)',
                                         `send_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                         `read_time` datetime NULL DEFAULT NULL COMMENT '消息被阅读的时间',
                                         `status` int NULL DEFAULT NULL,
                                         `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
                                         PRIMARY KEY (`id`) USING BTREE,
                                         INDEX `idx_sender_receiver`(`sender_id` ASC, `receiver_id` ASC) USING BTREE,
                                         INDEX `idx_receiver_sender`(`receiver_id` ASC, `sender_id` ASC) USING BTREE,
                                         INDEX `idx_send_time`(`send_time` ASC) USING BTREE,
                                         INDEX `idx_status`(`status` ASC) USING BTREE,
                                         CONSTRAINT `single_chat_messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
                                         CONSTRAINT `single_chat_messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 23 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_attractions
-- ----------------------------
DROP TABLE IF EXISTS `travel_attractions`;
CREATE TABLE `travel_attractions`  (
                                       `id` int NOT NULL AUTO_INCREMENT,
                                       `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                       `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                       `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                       `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                       `price` decimal(10, 2) NULL DEFAULT NULL,
                                       `rating` decimal(2, 1) NULL DEFAULT NULL,
                                       `tags` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                       PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_blog
-- ----------------------------
DROP TABLE IF EXISTS `travel_blog`;
CREATE TABLE `travel_blog`  (
                                `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
                                `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
                                `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '内容',
                                `location` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '地点',
                                `cover_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片',
                                `likes` int NULL DEFAULT 0 COMMENT '喜欢',
                                `price` decimal(10, 2) NOT NULL COMMENT '价格',
                                `browse` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '浏览',
                                `state` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态',
                                `favorites` int NULL DEFAULT 0 COMMENT '收藏',
                                `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                `updata_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 39 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_cards
-- ----------------------------
DROP TABLE IF EXISTS `travel_cards`;
CREATE TABLE `travel_cards`  (
                                 `id` int NOT NULL AUTO_INCREMENT,
                                 `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                 `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                 `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `likes` int NULL DEFAULT 0,
                                 `saved` tinyint(1) NULL DEFAULT 0,
                                 `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `badge_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `badge_text` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `score` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 33 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_carousel
-- ----------------------------
DROP TABLE IF EXISTS `travel_carousel`;
CREATE TABLE `travel_carousel`  (
                                    `id` int NOT NULL AUTO_INCREMENT,
                                    `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                    `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                    `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
                                    `description` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
                                    `created_at` datetime NULL DEFAULT NULL,
                                    `updated_at` datetime NULL DEFAULT NULL,
                                    `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL,
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_collection
-- ----------------------------
DROP TABLE IF EXISTS `travel_collection`;
CREATE TABLE `travel_collection`  (
                                      `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
                                      `username` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '用户名',
                                      `collectionname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '收藏名',
                                      `price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '价格',
                                      `profile` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '简介',
                                      `location` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '地点',
                                      `characteristics` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '特色',
                                      `score` varchar(5) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '评分',
                                      `collection` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '收藏',
                                      `sales` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '销量',
                                      `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '图片',
                                      `classification` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NULL DEFAULT '0' COMMENT '分类',
                                      `createTime` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      `updateTime` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                      PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for travel_destination
-- ----------------------------
DROP TABLE IF EXISTS `travel_destination`;
CREATE TABLE `travel_destination`  (
                                       `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
                                       `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '名称',
                                       `price` decimal(10, 2) NOT NULL COMMENT '价格',
                                       `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '大洲',
                                       `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片',
                                       `created_at` datetime NULL DEFAULT NULL COMMENT '创建时间',
                                       `cities` varchar(1024) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '城市',
                                       `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '描述',
                                       `rating` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '评分',
                                       `badgeText` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '标签',
                                       `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '状态',
                                       `isDiscounted` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '折扣',
                                       `update_at` datetime NULL DEFAULT NULL COMMENT '更新时间',
                                       `isFeatured` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '特色',
                                       PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 82 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of travel_destination
-- ----------------------------
INSERT INTO `travel_destination` VALUES (1, '北京', 1000.00, '中国', 'https://example.com/beijing.jpg', '2024-01-01 00:00:00', '北京', '中国首都，历史文化名城', '4.8', '热门景点', 'active', 'false', '2024-01-01 00:00:00', 'true');
INSERT INTO `travel_destination` VALUES (2, '上海', 1200.00, '中国', 'https://example.com/shanghai.jpg', '2024-01-01 00:00:00', '上海', '国际大都市，东方明珠', '4.9', '现代化城市', 'active', 'true', '2024-01-01 00:00:00', 'true');
INSERT INTO `travel_destination` VALUES (3, '广州', 900.00, '中国', 'https://example.com/guangzhou.jpg', '2024-01-01 00:00:00', '广州,深圳', '南粤文化中心，美食之都', '4.7', '美食天堂', 'active', 'false', '2024-01-01 00:00:00', 'false');
INSERT INTO `travel_destination` VALUES (4, '成都', 800.00, '中国', 'https://example.com/chengdu.jpg', '2024-01-01 00:00:00', '成都,重庆', '天府之国，休闲之都', '4.6', '慢生活', 'active', 'true', '2024-01-01 00:00:00', 'true');
INSERT INTO `travel_destination` VALUES (5, '杭州', 950.00, '中国', 'https://example.com/hangzhou.jpg', '2024-01-01 00:00:00', '杭州', '人间天堂，西湖美景', '4.8', '自然风光', 'active', 'false', '2024-01-01 00:00:00', 'false');
INSERT INTO `travel_destination` VALUES (6, '南京', 850.00, '中国', 'https://example.com/nanjing.jpg', '2024-01-01 00:00:00', '南京', '六朝古都，历史名城', '4.7', '历史文化', 'active', 'false', '2024-01-01 00:00:00', 'false');
INSERT INTO `travel_destination` VALUES (7, '西安', 750.00, '中国', 'https://example.com/xian.jpg', '2024-01-01 00:00:00', '西安', '十三朝古都，兵马俑', '4.6', '历史遗迹', 'active', 'true', '2024-01-01 00:00:00', 'true');
INSERT INTO `travel_destination` VALUES (8, '厦门', 1050.00, '中国', 'https://example.com/xiamen.jpg', '2024-01-01 00:00:00', '厦门', '海上花园，鼓浪屿', '4.9', '海滨城市', 'active', 'false', '2024-01-01 00:00:00', 'false');

-- ----------------------------
-- Table structure for travel_foods
-- ----------------------------
DROP TABLE IF EXISTS `travel_foods`;
CREATE TABLE `travel_foods`  (
                                 `id` int NOT NULL AUTO_INCREMENT,
                                 `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '美食名称',
                                 `province_id` int NULL DEFAULT NULL COMMENT '所属省份ID',
                                 `price` decimal(10, 2) NOT NULL COMMENT '价格',
                                 `sales` int NULL DEFAULT 0 COMMENT '销量',
                                 `rating` decimal(3, 1) NULL DEFAULT 0.0 COMMENT '评分',
                                 `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL COMMENT '美食描述',
                                 `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '美食分类',
                                 `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '美食状态',
                                 `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '美食位置',
                                 `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '电话',
                                 `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '美食图片URL',
                                 `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                 `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                 PRIMARY KEY (`id`) USING BTREE,
                                 INDEX `province_id`(`province_id` ASC) USING BTREE,
                                 CONSTRAINT `travel_foods_ibfk_1` FOREIGN KEY (`province_id`) REFERENCES `provinces` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 40 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_hotel
-- ----------------------------
DROP TABLE IF EXISTS `travel_hotel`;
CREATE TABLE `travel_hotel`  (
                                 `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
                                 `hotelname` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店名',
                                 `sales` decimal(10, 1) NULL DEFAULT NULL COMMENT '酒店销量',
                                 `evaluation` varbinary(10) NULL DEFAULT NULL COMMENT '酒店评分',
                                 `hoteldescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL COMMENT '酒店描述',
                                 `hotelimage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店图片',
                                 `description` varbinary(255) NULL DEFAULT NULL COMMENT '酒店简介',
                                 `hotelprice` decimal(10, 2) NULL DEFAULT NULL COMMENT '酒店价格',
                                 `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                 `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                 `hotelAddress` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店地址',
                                 `hotelStar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店星级',
                                 `hotelFacility` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店设施',
                                 `hotelStatus` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT '0' COMMENT '酒店状态',
                                 `hotelTraffic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店交通',
                                 `hotelService` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店服务',
                                 `hotelPhone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店电话',
                                 `hotelType` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '酒店类型',
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 73 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_news
-- ----------------------------
DROP TABLE IF EXISTS `travel_news`;
CREATE TABLE `travel_news`  (
                                `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
                                `created_at` datetime NOT NULL COMMENT '发生时间',
                                `updated_at` datetime NOT NULL COMMENT '更新时间',
                                `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                `views` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                `likes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                `content` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '内容',
                                `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                `travel_date` datetime NULL DEFAULT NULL,
                                `destination` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '地点',
                                `coverImage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '图片',
                                `cover_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_notes
-- ----------------------------
DROP TABLE IF EXISTS `travel_notes`;
CREATE TABLE `travel_notes`  (
                                 `id` int NOT NULL AUTO_INCREMENT,
                                 `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                 `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `coverImage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `views` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `travel_date` datetime NULL DEFAULT NULL,
                                 `color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `likes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `destination` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `created_at` datetime NULL DEFAULT NULL,
                                 `updated_at` datetime NULL DEFAULT NULL,
                                 `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '',
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 38 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_orders
-- ----------------------------
DROP TABLE IF EXISTS `travel_orders`;
CREATE TABLE `travel_orders`  (
                                  `id` int NOT NULL AUTO_INCREMENT,
                                  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                  `price` int NOT NULL,
                                  `totalAmount` decimal(10, 2) NOT NULL,
                                  `status` enum('PENDING','PAID','SHIPPED','COMPLETED') CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT 'PENDING',
                                  `orderDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                  `paymentDate` datetime NULL DEFAULT NULL,
                                  `paymentMethod` enum('BANK','PAYPAL','WECHAT') CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                  `sku` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                  `createTime` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                  PRIMARY KEY (`id`) USING BTREE,
                                  UNIQUE INDEX `sku`(`sku` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 63 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_payments
-- ----------------------------
DROP TABLE IF EXISTS `travel_payments`;
CREATE TABLE `travel_payments`  (
                                    `id` int NOT NULL AUTO_INCREMENT,
                                    `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                    `order_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                    `item_id` int NOT NULL DEFAULT 0,
                                    `item_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                    `amount` decimal(10, 2) NOT NULL,
                                    `payment_method` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                    `status` enum('PENDING','SUCCESS','FAILED','COMPLETED') CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT 'PENDING',
                                    `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                                    `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                    `version` int NULL DEFAULT 0,
                                    `quantity` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                    PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 194 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_posts
-- ----------------------------
DROP TABLE IF EXISTS `travel_posts`;
CREATE TABLE `travel_posts`  (
                                 `id` bigint NOT NULL AUTO_INCREMENT,
                                 `username` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                 `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                 `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                 `date` datetime(6) NULL DEFAULT NULL,
                                 `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                 `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
                                 `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                 `cover_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 `images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                 PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 75 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_recommend
-- ----------------------------
DROP TABLE IF EXISTS `travel_recommend`;
CREATE TABLE `travel_recommend`  (
                                     `id` int NOT NULL AUTO_INCREMENT,
                                     `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                     `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                     `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                     `details` varchar(5000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                     PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_recommendations
-- ----------------------------
DROP TABLE IF EXISTS `travel_recommendations`;
CREATE TABLE `travel_recommendations`  (
                                           `id` int NOT NULL AUTO_INCREMENT,
                                           `created_at` datetime(6) NULL DEFAULT NULL,
                                           `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                           `reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                           `image_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                           `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                           `score` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                           `tags` json NULL,
                                           `updated_at` datetime(6) NULL DEFAULT NULL,
                                           `recommendation_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                           `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                           `month_id` int NULL DEFAULT NULL,
                                           PRIMARY KEY (`id`) USING BTREE,
                                           INDEX `FKrjl6kdotd5t26e8pbim0bsla7`(`month_id` ASC) USING BTREE,
                                           CONSTRAINT `FKrjl6kdotd5t26e8pbim0bsla7` FOREIGN KEY (`month_id`) REFERENCES `months` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for travel_safetytips
-- ----------------------------
DROP TABLE IF EXISTS `travel_safetytips`;
CREATE TABLE `travel_safetytips`  (
                                      `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
                                      `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '标题',
                                      `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '描述内容',
                                      `image_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '图片URL',
                                      `category_id` bigint NULL DEFAULT NULL COMMENT '分类ID',
                                      `sort_weight` int NULL DEFAULT 0 COMMENT '排序权重(0-999)',
                                      `status` tinyint NULL DEFAULT 1 COMMENT '状态(0-禁用,1-启用)',
                                      `creator_id` bigint NULL DEFAULT NULL COMMENT '创建人ID',
                                      `updater_id` bigint NULL DEFAULT NULL COMMENT '更新人ID',
                                      `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                      `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                      PRIMARY KEY (`id`) USING BTREE,
                                      INDEX `idx_category`(`category_id` ASC) USING BTREE,
                                      INDEX `idx_status`(`status` ASC) USING BTREE,
                                      INDEX `idx_sort`(`sort_weight` ASC) USING BTREE,
                                      INDEX `idx_create_time`(`create_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 31 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '安全知识提示表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_scenic
-- ----------------------------
DROP TABLE IF EXISTS `travel_scenic`;
CREATE TABLE `travel_scenic`  (
                                  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
                                  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '标题',
                                  `evaluation` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '评价',
                                  `sales` decimal(10, 1) NULL DEFAULT NULL COMMENT '销售 ',
                                  `subtitle` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL COMMENT '副标题',
                                  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '图片',
                                  `price` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '价格',
                                  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
                                  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '状态',
                                  `star` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '星级',
                                  `service` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '服务',
                                  `facility` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '基础设施',
                                  `type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '类型',
                                  `traffic` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '交通',
                                  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '位置',
                                  `feature` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '特色',
                                  `phone` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '联系',
                                  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 52 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_strategygroup
-- ----------------------------
DROP TABLE IF EXISTS `travel_strategygroup`;
CREATE TABLE `travel_strategygroup`  (
                                         `id` int NOT NULL AUTO_INCREMENT,
                                         `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                         `image` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                         `tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                         `tagIcon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                         `avatar` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                         `members` int NULL DEFAULT NULL,
                                         `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                         `price` decimal(10, 2) NULL DEFAULT NULL,
                                         `type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                         `groupName` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                         `groupDescription` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                         `dates` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                         `highlights` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                         PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for travel_worldcharacteristics
-- ----------------------------
DROP TABLE IF EXISTS `travel_worldcharacteristics`;
CREATE TABLE `travel_worldcharacteristics`  (
                                                `id` int NOT NULL AUTO_INCREMENT,
                                                `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                                `country` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                                                `image` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                                `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                                `features` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                                `history` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                                `culture` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                                `tags` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL,
                                                `category` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                                `color` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                                                PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 25 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for user_friends
-- ----------------------------
DROP TABLE IF EXISTS `user_friends`;
CREATE TABLE `user_friends`  (
                                 `id` bigint NOT NULL AUTO_INCREMENT,
                                 `user_id` bigint NOT NULL,
                                 `friend_id` bigint NOT NULL,
                                 `relation_status` int NOT NULL,
                                 `remark` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '好友备注',
                                 `created_at` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                                 `updated_at` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                                 PRIMARY KEY (`id`) USING BTREE,
                                 UNIQUE INDEX `uk_user_friend`(`user_id` ASC, `friend_id` ASC) USING BTREE,
                                 INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
                                 INDEX `idx_friend_id`(`friend_id` ASC) USING BTREE,
                                 INDEX `idx_relation_status`(`relation_status` ASC) USING BTREE,
                                 CONSTRAINT `user_friends_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT,
                                 CONSTRAINT `user_friends_ibfk_2` FOREIGN KEY (`friend_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Table structure for users
-- ----------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users`  (
                          `id` bigint NOT NULL AUTO_INCREMENT,
                          `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '用户头像',
                          `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '用户名',
                          `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                          `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
                          `phone` char(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '联系方式',
                          `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '昵称',
                          `travelmage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '旅行图片',
                          `experience` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT '经验 ',
                          `signature` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                          `updateTime` datetime NULL DEFAULT NULL COMMENT '更新时间',
                          `createTime` datetime NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
                          `iv` blob NULL,
                          `permissions` int NULL DEFAULT NULL,
                          `userId` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '用户Id',
                          `status` int NULL DEFAULT NULL,
                          `last_login_time` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
                          `online_status` int NULL DEFAULT NULL,
                          `websocket_session_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL COMMENT 'WebSocket会话ID',
                          `device_info` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                          `ip_address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                          `create_time` datetime NULL DEFAULT CURRENT_TIMESTAMP,
                          `avatar_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                          `display_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                          `mobile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NULL DEFAULT NULL,
                          `updata_time` datetime NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                          `user_id` bigint NULL DEFAULT NULL,
                          PRIMARY KEY (`id`) USING BTREE,
                          UNIQUE INDEX `username`(`username` ASC) USING BTREE,
                          UNIQUE INDEX `account`(`email` ASC) USING BTREE,
                          UNIQUE INDEX `UK63cf888pmqtt5tipcne79xsbm`(`mobile` ASC) USING BTREE,
                          INDEX `idx_online_status`(`online_status` ASC) USING BTREE,
                          INDEX `idx_last_login_time`(`last_login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 111 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_bin ROW_FORMAT = DYNAMIC;

SET FOREIGN_KEY_CHECKS = 1;
