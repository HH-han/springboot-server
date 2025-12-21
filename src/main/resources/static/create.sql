-- 创建旅游目的地表
CREATE TABLE `destination` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `name` VARCHAR(255) NOT NULL COMMENT '目的地名称',
  `category` VARCHAR(100) NOT NULL COMMENT '分类',
  `image` VARCHAR(255) COMMENT '图片URL',
  `price` DECIMAL(10,2) COMMENT '价格',
  `description` TEXT COMMENT '描述',
  `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `cities` TEXT COMMENT '城市列表，JSON格式',
  `rating` VARCHAR(10) COMMENT '评分',
  `badgeText` VARCHAR(50) COMMENT '标签文本',
  `status` VARCHAR(20) DEFAULT 'active' COMMENT '状态',
  `isDiscounted` VARCHAR(10) DEFAULT 'false' COMMENT '是否打折',
  `update_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `isFeatured` VARCHAR(10) DEFAULT 'false' COMMENT '是否精选',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='旅游目的地表';