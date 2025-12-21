-- 测试数据插入脚本
-- 为每张表插入10条测试数据

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- 插入 users 表测试数据
-- ----------------------------
INSERT INTO `users` (`username`, `email`, `password`, `phone`, `nickname`, `createTime`, `userId`) VALUES
('user001', 'user001@example.com', 'password123', '13800138001', '旅行者小明', NOW(), 'USER0001'),
('user002', 'user002@example.com', 'password123', '13800138002', '背包客小红', NOW(), 'USER0002'),
('user003', 'user003@example.com', 'password123', '13800138003', '摄影师小李', NOW(), 'USER0003'),
('user004', 'user004@example.com', 'password123', '13800138004', '美食家小王', NOW(), 'USER0004'),
('user005', 'user005@example.com', 'password123', '13800138005', '探险家小张', NOW(), 'USER0005'),
('user006', 'user006@example.com', 'password123', '13800138006', '文化爱好者小刘', NOW(), 'USER0006'),
('user007', 'user007@example.com', 'password123', '13800138007', '亲子游妈妈', NOW(), 'USER0007'),
('user008', 'user008@example.com', 'password123', '13800138008', '商务旅行者', NOW(), 'USER0008'),
('user009', 'user009@example.com', 'password123', '13800138009', '退休老人', NOW(), 'USER0009'),
('user010', 'user010@example.com', 'password123', '13800138010', '学生党', NOW(), 'USER0010');

-- ----------------------------
-- 插入 months 表测试数据
-- ----------------------------
INSERT INTO `months` (`month_name`) VALUES
('一月'),
('二月'),
('三月'),
('四月'),
('五月'),
('六月'),
('七月'),
('八月'),
('九月'),
('十月');

-- ----------------------------
-- 插入 region_tabs 表测试数据
-- ----------------------------
INSERT INTO `region_tabs` (`name`, `sort_order`) VALUES
('热门目的地', 1),
('自然风光', 2),
('历史文化', 3),
('美食之旅', 4),
('休闲度假', 5),
('亲子游玩', 6),
('商务出行', 7),
('摄影胜地', 8),
('探险体验', 9),
('购物天堂', 10);

-- ----------------------------
-- 插入 provinces 表测试数据
-- ----------------------------
INSERT INTO `provinces` (`name`) VALUES
('北京市'),
('上海市'),
('江苏省'),
('浙江省'),
('广东省'),
('四川省'),
('云南省'),
('陕西省'),
('福建省'),
('湖南省');

-- ----------------------------
-- 插入 travel_attractions 表测试数据
-- ----------------------------
INSERT INTO `travel_attractions` (`name`, `location`, `image_url`, `type`, `price`, `rating`, `tags`) VALUES
('故宫博物院', '北京市', 'https://example.com/forbidden_city.jpg', '历史建筑', 60.00, 4.8, '故宫,历史,文化'),
('外滩', '上海市', 'https://example.com/bund.jpg', '城市景观', 0.00, 4.7, '外滩,夜景,城市'),
('苏州园林', '江苏省苏州市', 'https://example.com/suzhou_garden.jpg', '园林', 40.00, 4.6, '园林,苏州,文化'),
('西湖', '浙江省杭州市', 'https://example.com/west_lake.jpg', '自然风光', 0.00, 4.9, '西湖,杭州,自然风光'),
('长隆欢乐世界', '广东省广州市', 'https://example.com/chimelong.jpg', '主题乐园', 250.00, 4.5, '主题乐园,广州,亲子'),
('九寨沟', '四川省阿坝州', 'https://example.com/jiuzhaigou.jpg', '自然风光', 220.00, 4.9, '九寨沟,自然风光,四川'),
('丽江古城', '云南省丽江市', 'https://example.com/lijiang.jpg', '历史文化', 80.00, 4.7, '丽江,古城,云南'),
('兵马俑', '陕西省西安市', 'https://example.com/terracotta_army.jpg', '历史遗址', 120.00, 4.8, '兵马俑,历史,西安'),
('鼓浪屿', '福建省厦门市', 'https://example.com/gulangyu.jpg', '岛屿', 90.00, 4.6, '鼓浪屿,厦门,岛屿'),
('张家界', '湖南省张家界市', 'https://example.com/zhangjiajie.jpg', '自然风光', 248.00, 4.8, '张家界,自然风光,湖南');

-- ----------------------------
-- 插入 travel_destination 表测试数据
-- ----------------------------
INSERT INTO `travel_destination` (`name`, `price`, `category`, `image`, `cities`, `description`, `rating`) VALUES
('北京旅游', 1200.00, '亚洲', 'https://example.com/beijing.jpg', '北京', '中国首都，历史文化名城', '4.8'),
('上海旅游', 1500.00, '亚洲', 'https://example.com/shanghai.jpg', '上海', '中国经济中心，现代化大都市', '4.7'),
('苏州旅游', 800.00, '亚洲', 'https://example.com/suzhou.jpg', '苏州', '园林之城，江南水乡', '4.6'),
('杭州旅游', 900.00, '亚洲', 'https://example.com/hangzhou.jpg', '杭州', '人间天堂，西湖美景', '4.9'),
('广州旅游', 1000.00, '亚洲', 'https://example.com/guangzhou.jpg', '广州', '美食之都，岭南文化', '4.5'),
('成都旅游', 1100.00, '亚洲', 'https://example.com/chengdu.jpg', '成都', '天府之国，休闲之都', '4.7'),
('丽江旅游', 1300.00, '亚洲', 'https://example.com/lijiang_travel.jpg', '丽江', '纳西古城，自然风光', '4.8'),
('西安旅游', 1200.00, '亚洲', 'https://example.com/xian.jpg', '西安', '十三朝古都，历史厚重', '4.7'),
('厦门旅游', 1000.00, '亚洲', 'https://example.com/xiamen.jpg', '厦门', '海滨城市，浪漫之都', '4.6'),
('张家界旅游', 1400.00, '亚洲', 'https://example.com/zhangjiajie_travel.jpg', '张家界', '奇峰异石，自然风光', '4.9');

-- ----------------------------
-- 插入 travel_foods 表测试数据
-- ----------------------------
INSERT INTO `travel_foods` (`name`, `province_id`, `price`, `sales`, `rating`, `description`, `category`, `location`) VALUES
('北京烤鸭', 1, 198.00, 1000, 4.9, '北京传统名菜', '特色菜', '北京市'),
('南翔小笼包', 2, 38.00, 1500, 4.7, '上海传统小吃', '小吃', '上海市'),
('苏州松鼠桂鱼', 3, 128.00, 800, 4.8, '苏州传统名菜', '特色菜', '江苏省苏州市'),
('杭州西湖醋鱼', 4, 88.00, 900, 4.6, '杭州传统名菜', '特色菜', '浙江省杭州市'),
('广州早茶', 5, 68.00, 2000, 4.8, '广州传统早餐', '早餐', '广东省广州市'),
('四川火锅', 6, 158.00, 1800, 4.9, '四川特色美食', '特色菜', '四川省成都市'),
('云南过桥米线', 7, 48.00, 1200, 4.7, '云南传统小吃', '小吃', '云南省昆明市'),
('陕西肉夹馍', 8, 12.00, 2500, 4.8, '陕西传统小吃', '小吃', '陕西省西安市'),
('福建佛跳墙', 9, 298.00, 600, 4.9, '福建传统名菜', '特色菜', '福建省福州市'),
('湖南剁椒鱼头', 10, 98.00, 1100, 4.7, '湖南传统名菜', '特色菜', '湖南省长沙市');

-- ----------------------------
-- 插入 travel_hotel 表测试数据
-- ----------------------------
INSERT INTO `travel_hotel` (`hotelname`, `sales`, `evaluation`, `hoteldescription`, `hotelimage`, `hotelprice`, `hotelAddress`, `hotelStar`) VALUES
('北京国际酒店', 1200.5, '4.8', '豪华五星级酒店', 'https://example.com/beijing_hotel.jpg', 888.00, '北京市朝阳区', '五星级'),
('上海外滩酒店', 1500.2, '4.7', '位于外滩的豪华酒店', 'https://example.com/shanghai_hotel.jpg', 999.00, '上海市黄浦区', '五星级'),
('苏州园林酒店', 900.8, '4.6', '园林风格酒店', 'https://example.com/suzhou_hotel.jpg', 666.00, '江苏省苏州市', '四星级'),
('杭州西湖酒店', 1100.3, '4.9', '可以看到西湖的酒店', 'https://example.com/hangzhou_hotel.jpg', 777.00, '浙江省杭州市', '五星级'),
('广州花园酒店', 1000.7, '4.5', '花园式酒店', 'https://example.com/guangzhou_hotel.jpg', 555.00, '广东省广州市', '四星级'),
('成都宽窄巷子酒店', 1200.4, '4.7', '位于宽窄巷子的特色酒店', 'https://example.com/chengdu_hotel.jpg', 444.00, '四川省成都市', '四星级'),
('丽江古城客栈', 1300.9, '4.8', '古城内的特色客栈', 'https://example.com/lijiang_hotel.jpg', 333.00, '云南省丽江市', '三星级'),
('西安兵马俑酒店', 1100.6, '4.7', '靠近兵马俑的酒店', 'https://example.com/xian_hotel.jpg', 555.00, '陕西省西安市', '四星级'),
('厦门鼓浪屿酒店', 1000.1, '4.6', '鼓浪屿上的精品酒店', 'https://example.com/xiamen_hotel.jpg', 666.00, '福建省厦门市', '四星级'),
('张家界山顶酒店', 1400.8, '4.9', '位于山顶的特色酒店', 'https://example.com/zhangjiajie_hotel.jpg', 777.00, '湖南省张家界市', '四星级');

-- ----------------------------
-- 插入 travel_news 表测试数据
-- ----------------------------
INSERT INTO `travel_news` (`created_at`, `updated_at`, `title`, `tags`, `views`, `likes`, `content`, `author`, `location`, `coverImage`) VALUES
(NOW(), NOW(), '故宫博物院推出新展览', '故宫,展览,文化', '12345', '678', '故宫博物院将于下月推出"清代宫廷生活"特展', '故宫官方', '北京市', 'https://example.com/news1.jpg'),
(NOW(), NOW(), '上海外滩灯光秀全新升级', '上海,外滩,夜景', '23456', '789', '上海外滩灯光秀将于国庆期间全新升级', '上海旅游局', '上海市', 'https://example.com/news2.jpg'),
(NOW(), NOW(), '苏州园林入选世界文化遗产20周年', '苏州,园林,遗产', '11223', '456', '今年是苏州园林入选世界文化遗产20周年', '苏州文旅', '江苏省苏州市', 'https://example.com/news3.jpg'),
(NOW(), NOW(), '杭州西湖申遗成功10周年', '杭州,西湖,遗产', '34567', '890', '杭州西湖申遗成功10周年系列活动启动', '杭州文旅', '浙江省杭州市', 'https://example.com/news4.jpg'),
(NOW(), NOW(), '广州长隆推出暑期特惠', '广州,长隆,特惠', '45678', '901', '广州长隆欢乐世界推出暑期特惠活动', '长隆集团', '广东省广州市', 'https://example.com/news5.jpg'),
(NOW(), NOW(), '九寨沟景区恢复开放', '九寨沟,开放,四川', '56789', '123', '九寨沟景区经过修复后恢复开放', '四川文旅', '四川省阿坝州', 'https://example.com/news6.jpg'),
(NOW(), NOW(), '丽江古城举办文化旅游节', '丽江,古城,文化', '23456', '345', '丽江古城文化旅游节即将开幕', '丽江文旅', '云南省丽江市', 'https://example.com/news7.jpg'),
(NOW(), NOW(), '兵马俑博物馆新馆开放', '兵马俑,博物馆,西安', '67890', '456', '秦始皇帝陵兵马俑博物馆新馆正式开放', '西安文旅', '陕西省西安市', 'https://example.com/news8.jpg'),
(NOW(), NOW(), '厦门鼓浪屿限流措施', '厦门,鼓浪屿,限流', '34567', '567', '鼓浪屿景区实施新的限流措施', '厦门文旅', '福建省厦门市', 'https://example.com/news9.jpg'),
(NOW(), NOW(), '张家界天门山索道升级', '张家界,天门山,索道', '45678', '678', '张家界天门山索道完成升级改造', '张家界文旅', '湖南省张家界市', 'https://example.com/news10.jpg');

-- ----------------------------
-- 插入 travel_notes 表测试数据
-- ----------------------------
INSERT INTO `travel_notes` (`title`, `author`, `content`, `tags`, `coverImage`, `views`, `travel_date`, `likes`, `destination`, `created_at`, `username`) VALUES
('北京三日游攻略', 'user001', '北京三日游的详细攻略，包括景点、美食和住宿', '北京,攻略,旅游', 'https://example.com/note1.jpg', '1234', '2023-05-15', '67', '北京', NOW(), 'user001'),
('上海外滩夜景拍摄技巧', 'user003', '如何拍摄出美丽的外滩夜景', '上海,摄影,夜景', 'https://example.com/note2.jpg', '2345', '2023-06-20', '89', '上海', NOW(), 'user003'),
('苏州园林游览指南', 'user002', '苏州园林的最佳游览路线和时间', '苏州,园林,攻略', 'https://example.com/note3.jpg', '1122', '2023-04-10', '45', '苏州', NOW(), 'user002'),
('杭州西湖十景详解', 'user004', '杭州西湖十景的详细介绍和游览建议', '杭州,西湖,景点', 'https://example.com/note4.jpg', '3456', '2023-03-25', '90', '杭州', NOW(), 'user004'),
('广州美食地图', 'user004', '广州必吃的美食推荐', '广州,美食,攻略', 'https://example.com/note5.jpg', '4567', '2023-07-05', '123', '广州', NOW(), 'user004'),
('九寨沟摄影之旅', 'user003', '九寨沟的摄影技巧和最佳拍摄地点', '九寨沟,摄影,自然风光', 'https://example.com/note6.jpg', '5678', '2023-08-15', '45', '九寨沟', NOW(), 'user003'),
('丽江古城生活日记', 'user001', '在丽江古城的生活体验', '丽江,古城,生活', 'https://example.com/note7.jpg', '2345', '2023-09-20', '345', '丽江', NOW(), 'user001'),
('西安历史文化之旅', 'user006', '西安的历史文化景点详解', '西安,历史,文化', 'https://example.com/note8.jpg', '6789', '2023-10-01', '567', '西安', NOW(), 'user006'),
('厦门鼓浪屿游记', 'user007', '鼓浪屿的浪漫之旅', '厦门,鼓浪屿,浪漫', 'https://example.com/note9.jpg', '3456', '2023-11-10', '678', '厦门', NOW(), 'user007'),
('张家界徒步攻略', 'user005', '张家界天门山的徒步路线', '张家界,徒步,探险', 'https://example.com/note10.jpg', '4567', '2023-12-05', '789', '张家界', NOW(), 'user005');

-- ----------------------------
-- 插入 travel_posts 表测试数据
-- ----------------------------
INSERT INTO `travel_posts` (`username`, `title`, `location`, `content`, `created_at`, `cover_image`, `tags`) VALUES
('user001', '北京故宫一日游', '北京市', '今天参观了故宫，感受到了中国古代文化的博大精深...', NOW(), 'https://example.com/post1.jpg', '故宫,北京,文化'),
('user002', '上海外滩夜景', '上海市', '外滩的夜景真的太美了，东方明珠塔灯火辉煌...', NOW(), 'https://example.com/post2.jpg', '外滩,上海,夜景'),
('user003', '苏州园林之美', '江苏省苏州市', '苏州园林的精致设计让人叹为观止...', NOW(), 'https://example.com/post3.jpg', '苏州,园林,建筑'),
('user004', '杭州西湖美景', '浙江省杭州市', '西湖的风景如画，断桥残雪名不虚传...', NOW(), 'https://example.com/post4.jpg', '杭州,西湖,自然风光'),
('user005', '广州长隆欢乐世界', '广东省广州市', '长隆欢乐世界的过山车太刺激了...', NOW(), 'https://example.com/post5.jpg', '广州,长隆,主题乐园'),
('user006', '九寨沟的秋天', '四川省阿坝州', '九寨沟的秋天五彩斑斓，宛如童话世界...', NOW(), 'https://example.com/post6.jpg', '九寨沟,秋天,自然风光'),
('user007', '丽江古城的夜晚', '云南省丽江市', '丽江古城的夜晚充满了浪漫气息...', NOW(), 'https://example.com/post7.jpg', '丽江,古城,夜晚'),
('user008', '西安兵马俑震撼', '陕西省西安市', '兵马俑的规模和精细程度让人震撼...', NOW(), 'https://example.com/post8.jpg', '西安,兵马俑,历史'),
('user009', '厦门鼓浪屿的阳光', '福建省厦门市', '鼓浪屿的阳光、沙滩和建筑都很美...', NOW(), 'https://example.com/post9.jpg', '厦门,鼓浪屿,海滨'),
('user010', '张家界天门山', '湖南省张家界市', '天门山的玻璃栈道太惊险了...', NOW(), 'https://example.com/post10.jpg', '张家界,天门山,探险');

-- ----------------------------
-- 插入 travel_recommendations 表测试数据
-- ----------------------------
INSERT INTO `travel_recommendations` (`description`, `reason`, `image_url`, `name`, `score`, `tags`, `recommendation_type`, `user_id`, `month_id`) VALUES
('故宫是中国明清两代的皇家宫殿，是世界上现存规模最大、保存最为完整的木质结构古建筑之一。', '历史文化价值高', 'https://example.com/recommend1.jpg', '故宫博物院', '4.8', '["历史","文化","建筑"]', 'sightseeing', 'USER0001', 1),
('外滩是上海的标志性景观，拥有52幢风格各异的古典复兴大楼，是中国近现代重要史迹及代表性建筑。', '城市景观优美', 'https://example.com/recommend2.jpg', '外滩', '4.7', '["城市","夜景","建筑"]', 'sightseeing', 'USER0002', 2),
('苏州园林是中国古典园林的杰出代表，以拙政园、留园为代表的苏州园林已被列入世界文化遗产。', '园林艺术典范', 'https://example.com/recommend3.jpg', '苏州园林', '4.6', '["园林","文化","建筑"]', 'sightseeing', 'USER0003', 3),
('西湖是中国十大风景名胜之一，以其秀丽的湖光山色和众多的名胜古迹而闻名中外。', '自然风光优美', 'https://example.com/recommend4.jpg', '西湖', '4.9', '["自然风光","湖泊","文化"]', 'sightseeing', 'USER0004', 4),
('长隆欢乐世界是中国目前为止设备最先进、科技含量最高、游乐设备最多的超级游乐园。', '娱乐设施丰富', 'https://example.com/recommend5.jpg', '长隆欢乐世界', '4.5', '["主题乐园","娱乐","亲子"]', 'entertainment', 'USER0005', 5),
('九寨沟以翠海、叠瀑、彩林、雪峰、藏情、蓝冰"六绝"著称于世，被誉为"童话世界"。', '自然风光独特', 'https://example.com/recommend6.jpg', '九寨沟', '4.9', '["自然风光","湖泊","森林"]', 'sightseeing', 'USER0006', 6),
('丽江古城是中国历史文化名城，世界文化遗产，具有鲜明的纳西族风格。', '民族文化特色', 'https://example.com/recommend7.jpg', '丽江古城', '4.7', '["古城","民族文化","建筑"]', 'sightseeing', 'USER0007', 7),
('兵马俑是世界第八大奇迹，是中国古代辉煌文明的一张金字名片。', '历史价值极高', 'https://example.com/recommend8.jpg', '兵马俑', '4.8', '["历史","考古","文化"]', 'sightseeing', 'USER0008', 8),
('鼓浪屿是厦门最大的一个屿，岛上气候宜人，四季如春，有"海上花园"的美称。', '海滨风光优美', 'https://example.com/recommend9.jpg', '鼓浪屿', '4.6', '["岛屿","海滨","建筑"]', 'sightseeing', 'USER0009', 9),
('张家界以其独特的石英砂岩峰林地貌而闻名，被誉为"扩大的盆景，缩小的仙境"。', '地貌独特', 'https://example.com/recommend10.jpg', '张家界', '4.8', '["自然风光","山峰","探险"]', 'sightseeing', 'USER0010', 10),

-- ----------------------------
-- 插入 travel_orders 表测试数据
-- ----------------------------
INSERT INTO `travel_orders` (`image`, `price`, `totalAmount`, `status`, `paymentMethod`, `sku`, `title`, `description`) VALUES
('https://example.com/order1.jpg', 60, 60.00, 'PAID', 'WECHAT', 'TICKET001', '故宫博物院门票', '故宫博物院成人门票一张'),
('https://example.com/order2.jpg', 250, 250.00, 'COMPLETED', 'ALIPAY', 'TICKET002', '长隆欢乐世界门票', '长隆欢乐世界成人门票一张'),
('https://example.com/order3.jpg', 220, 220.00, 'PAID', 'WECHAT', 'TICKET003', '九寨沟门票', '九寨沟景区成人门票一张'),
('https://example.com/order4.jpg', 80, 80.00, 'PENDING', 'BANK', 'TICKET004', '丽江古城门票', '丽江古城成人门票一张'),
('https://example.com/order5.jpg', 120, 120.00, 'COMPLETED', 'WECHAT', 'TICKET005', '兵马俑门票', '兵马俑博物馆成人门票一张'),
('https://example.com/order6.jpg', 90, 90.00, 'PAID', 'ALIPAY', 'TICKET006', '鼓浪屿门票', '鼓浪屿成人门票一张'),
('https://example.com/order7.jpg', 248, 248.00, 'PENDING', 'WECHAT', 'TICKET007', '张家界门票', '张家界国家森林公园成人门票一张'),
('https://example.com/order8.jpg', 40, 40.00, 'COMPLETED', 'BANK', 'TICKET008', '苏州园林门票', '苏州拙政园成人门票一张'),
('https://example.com/order9.jpg', 158, 158.00, 'PAID', 'WECHAT', 'FOOD001', '四川火锅套餐', '双人四川火锅套餐'),
('https://example.com/order10.jpg', 68, 68.00, 'COMPLETED', 'ALIPAY', 'FOOD002', '广州早茶套餐', '双人广州早茶套餐');

-- ----------------------------
-- 插入 travel_payments 表测试数据
-- ----------------------------
INSERT INTO `travel_payments` (`username`, `order_id`, `item_id`, `item_name`, `amount`, `payment_method`, `status`, `quantity`) VALUES
('user001', 'ORDER0001', 1, '故宫博物院门票', 60.00, 'WECHAT', 'SUCCESS', '1'),
('user002', 'ORDER0002', 2, '长隆欢乐世界门票', 250.00, 'ALIPAY', 'SUCCESS', '1'),
('user003', 'ORDER0003', 3, '九寨沟门票', 220.00, 'WECHAT', 'SUCCESS', '1'),
('user004', 'ORDER0004', 4, '丽江古城门票', 80.00, 'BANK', 'PENDING', '1'),
('user005', 'ORDER0005', 5, '兵马俑门票', 120.00, 'WECHAT', 'SUCCESS', '1'),
('user006', 'ORDER0006', 6, '鼓浪屿门票', 90.00, 'ALIPAY', 'SUCCESS', '1'),
('user007', 'ORDER0007', 7, '张家界门票', 248.00, 'WECHAT', 'PENDING', '1'),
('user008', 'ORDER0008', 8, '苏州园林门票', 40.00, 'BANK', 'SUCCESS', '1'),
('user009', 'ORDER0009', 9, '四川火锅套餐', 158.00, 'WECHAT', 'SUCCESS', '1'),
('user010', 'ORDER0010', 10, '广州早茶套餐', 68.00, 'ALIPAY', 'SUCCESS', '1');

-- ----------------------------
-- 插入 travel_scenic 表测试数据
-- ----------------------------
INSERT INTO `travel_scenic` (`title`, `evaluation`, `sales`, `subtitle`, `image`, `price`, `status`, `star`, `service`, `facility`, `type`, `traffic`, `location`, `feature`, `phone`) VALUES
('故宫博物院', '4.8分', 12345.6, '明清皇家宫殿', 'https://example.com/scenic1.jpg', 60.00, '开放', 'AAAAA', '导游服务', '停车场,餐厅', '历史建筑', '地铁1号线天安门东站', '北京市东城区', '世界文化遗产', '010-85007421'),
('外滩', '4.7分', 23456.3, '上海标志性景观', 'https://example.com/scenic2.jpg', 0.00, '开放', 'AAAAA', '免费参观', '停车场', '城市景观', '地铁2号线南京东路站', '上海市黄浦区', '万国建筑博览群', '021-63293413'),
('苏州园林', '4.6分', 11223.8, '中国古典园林典范', 'https://example.com/scenic3.jpg', 40.00, '开放', 'AAAAA', '导游服务', '停车场,餐厅', '园林', '地铁4号线北寺塔站', '江苏省苏州市姑苏区', '世界文化遗产', '0512-962010'),
('西湖', '4.9分', 34567.1, '人间天堂', 'https://example.com/scenic4.jpg', 0.00, '开放', 'AAAAA', '免费参观', '停车场,游船', '自然风光', '地铁1号线龙翔桥站', '浙江省杭州市西湖区', '世界文化遗产', '0571-87179617'),
('长隆欢乐世界', '4.5分', 45678.9, '亚洲顶级主题乐园', 'https://example.com/scenic5.jpg', 250.00, '开放', 'AAAAA', '游乐设施', '停车场,餐厅,商店', '主题乐园', '地铁3号线汉溪长隆站', '广东省广州市番禺区', '机动游戏', '400-883-0083'),
('九寨沟', '4.9分', 56789.2, '童话世界', 'https://example.com/scenic6.jpg', 220.00, '开放', 'AAAAA', '导游服务', '停车场,餐厅', '自然风光', '九寨沟黄龙机场', '四川省阿坝州九寨沟县', '世界自然遗产', '0837-7739753'),
('丽江古城', '4.7分', 23456.5, '纳西古城', 'https://example.com/scenic7.jpg', 80.00, '开放', 'AAAAA', '导游服务', '停车场,商店', '历史文化', '丽江三义机场', '云南省丽江市古城区', '世界文化遗产', '0888-5111118'),
('兵马俑', '4.8分', 67890.4, '世界第八大奇迹', 'https://example.com/scenic8.jpg', 120.00, '开放', 'AAAAA', '导游服务', '停车场,餐厅,博物馆', '历史遗址', '西安咸阳国际机场', '陕西省西安市临潼区', '世界文化遗产', '029-81399127'),
('鼓浪屿', '4.6分', 34567.7, '海上花园', 'https://example.com/scenic9.jpg', 90.00, '开放', 'AAAAA', '导游服务', '停车场,餐厅', '岛屿', '厦门高崎国际机场', '福建省厦门市思明区', '世界文化遗产', '0592-2060777'),
('张家界', '4.8分', 45678.3, '奇峰异石', 'https://example.com/scenic10.jpg', 248.00, '开放', 'AAAAA', '导游服务', '停车场,餐厅,索道', '自然风光', '张家界荷花国际机场', '湖南省张家界市武陵源区', '世界自然遗产', '0744-5712189');

-- ----------------------------
-- 插入 travel_blog 表测试数据
-- ----------------------------
INSERT INTO `travel_blog` (`title`, `content`, `location`, `cover_image`, `likes`, `price`, `browse`, `state`, `favorites`) VALUES
('北京三日游攻略', '北京是中国的首都，有着丰富的历史文化和现代景观。第一天可以参观故宫和天安门，第二天去长城，第三天逛颐和园...', '北京市', 'https://example.com/blog1.jpg', 1234, 599.00, '12345', '0', 456),
('上海美食地图', '上海有着丰富的美食文化，从南翔小笼包到生煎包，从本帮菜到各国料理，应有尽有...', '上海市', 'https://example.com/blog2.jpg', 2345, 299.00, '23456', '0', 678),
('苏州园林之旅', '苏州园林是中国古典园林的代表，拙政园、留园、狮子林各有特色...', '江苏省苏州市', 'https://example.com/blog3.jpg', 1122, 399.00, '11223', '0', 345),
('杭州西湖十景', '西湖十景包括苏堤春晓、曲院风荷、平湖秋月、断桥残雪等，每个季节都有不同的美景...', '浙江省杭州市', 'https://example.com/blog4.jpg', 3456, 499.00, '34567', '0', 890),
('广州长隆游玩指南', '长隆欢乐世界有很多刺激的游乐设施，垂直过山车、十环过山车、大摆锤等...', '广东省广州市', 'https://example.com/blog5.jpg', 4567, 799.00, '45678', '0', 123),
('九寨沟摄影技巧', '九寨沟的水呈现出不同的颜色，拍摄时要注意光线和角度...', '四川省阿坝州', 'https://example.com/blog6.jpg', 5678, 899.00, '56789', '0', 456),
('丽江古城的慢生活', '丽江古城的生活节奏很慢，可以在古城里漫步，品尝纳西族美食，体验民族文化...', '云南省丽江市', 'https://example.com/blog7.jpg', 2345, 699.00, '23456', '0', 345),
('西安历史文化之旅', '西安是十三朝古都，兵马俑、华清池、大雁塔等景点都值得一游...', '陕西省西安市', 'https://example.com/blog8.jpg', 6789, 599.00, '67890', '0', 567),
('厦门鼓浪屿攻略', '鼓浪屿是一个充满文艺气息的小岛，可以参观各种特色建筑，品尝海鲜...', '福建省厦门市', 'https://example.com/blog9.jpg', 3456, 499.00, '34567', '0', 678),
('张家界徒步路线', '张家界有很多徒步路线，天门山的玻璃栈道、袁家界的阿凡达取景地等...', '湖南省张家界市', 'https://example.com/blog10.jpg', 4567, 999.00, '45678', '0', 789);

-- ----------------------------
-- 插入 travel_cards 表测试数据
-- ----------------------------
INSERT INTO `travel_cards` (`title`, `description`, `image`, `likes`, `saved`, `category`, `badge_type`, `badge_text`, `score`) VALUES
('故宫博物院', '中国明清两代的皇家宫殿，世界文化遗产', 'https://example.com/card1.jpg', 1234, 1, '历史文化', 'hot', '热门', '4.8'),
('外滩夜景', '上海的标志性景观，夜景美不胜收', 'https://example.com/card2.jpg', 2345, 0, '城市景观', 'new', '新推荐', '4.7'),
('苏州园林', '中国古典园林的杰出代表', 'https://example.com/card3.jpg', 1122, 1, '自然风光', 'recommended', '推荐', '4.6'),
('西湖美景', '人间天堂，西湖十景闻名遐迩', 'https://example.com/card4.jpg', 3456, 1, '自然风光', 'hot', '热门', '4.9'),
('长隆欢乐世界', '亚洲顶级主题乐园', 'https://example.com/card5.jpg', 4567, 0, '主题乐园', 'new', '新推荐', '4.5'),
('九寨沟', '童话世界，人间仙境', 'https://example.com/card6.jpg', 5678, 1, '自然风光', 'recommended', '推荐', '4.9'),
('丽江古城', '纳西族古城，充满民族风情', 'https://example.com/card7.jpg', 2345, 1, '历史文化', 'hot', '热门', '4.7'),
('兵马俑', '世界第八大奇迹', 'https://example.com/card8.jpg', 6789, 0, '历史文化', 'recommended', '推荐', '4.8'),
('鼓浪屿', '海上花园，文艺小岛', 'https://example.com/card9.jpg', 3456, 1, '海滨风光', 'new', '新推荐', '4.6'),
('张家界', '奇峰异石，自然风光', 'https://example.com/card10.jpg', 4567, 0, '自然风光', 'hot', '热门', '4.8'),

-- ----------------------------
-- 插入 travel_carousel 表测试数据
-- ----------------------------
INSERT INTO `travel_carousel` (`image`, `title`, `location`, `description`, `created_at`, `updated_at`, `type`) VALUES
('https://example.com/carousel1.jpg', '故宫博物院', '北京市', '中国明清两代的皇家宫殿，世界文化遗产', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel2.jpg', '上海外滩', '上海市', '上海的标志性景观，夜景美不胜收', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel3.jpg', '苏州园林', '江苏省苏州市', '中国古典园林的杰出代表', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel4.jpg', '杭州西湖', '浙江省杭州市', '人间天堂，西湖十景闻名遐迩', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel5.jpg', '广州长隆', '广东省广州市', '亚洲顶级主题乐园', NOW(), NOW(), 'entertainment'),
('https://example.com/carousel6.jpg', '九寨沟', '四川省阿坝州', '童话世界，人间仙境', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel7.jpg', '丽江古城', '云南省丽江市', '纳西族古城，充满民族风情', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel8.jpg', '西安兵马俑', '陕西省西安市', '世界第八大奇迹', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel9.jpg', '厦门鼓浪屿', '福建省厦门市', '海上花园，文艺小岛', NOW(), NOW(), 'sightseeing'),
('https://example.com/carousel10.jpg', '张家界', '湖南省张家界市', '奇峰异石，自然风光', NOW(), NOW(), 'sightseeing');

-- ----------------------------
-- 插入 travel_collection 表测试数据
-- ----------------------------
INSERT INTO `travel_collection` (`username`, `collectionname`, `price`, `profile`, `location`, `characteristics`, `score`, `collection`, `sales`, `image`, `classification`) VALUES
('user001', '北京故宫三日游', 599.00, '参观故宫、天安门、长城等景点', '北京市', '历史文化', '4.8', '故宫,天安门,长城', '1234', 'https://example.com/collection1.jpg', '跟团游'),
('user002', '上海美食之旅', 299.00, '品尝上海本帮菜和特色小吃', '上海市', '美食', '4.7', '外滩,豫园,南京路', '2345', 'https://example.com/collection2.jpg', '自由行'),
('user003', '苏州园林一日游', 199.00, '参观拙政园、留园、狮子林', '江苏省苏州市', '园林', '4.6', '拙政园,留园,狮子林', '1122', 'https://example.com/collection3.jpg', '跟团游'),
('user004', '杭州西湖休闲游', 299.00, '游览西湖十景，品尝杭州美食', '浙江省杭州市', '自然风光', '4.9', '西湖,灵隐寺,宋城', '3456', 'https://example.com/collection4.jpg', '自由行'),
('user005', '广州长隆亲子游', 799.00, '游玩长隆欢乐世界和野生动物世界', '广东省广州市', '亲子', '4.5', '长隆欢乐世界,野生动物世界', '4567', 'https://example.com/collection5.jpg', '跟团游'),
('user006', '九寨沟摄影之旅', 899.00, '九寨沟深度摄影游', '四川省阿坝州', '摄影', '4.9', '九寨沟,黄龙', '5678', 'https://example.com/collection6.jpg', '自由行'),
('user007', '丽江古城文艺游', 699.00, '游览丽江古城和束河古镇', '云南省丽江市', '文艺', '4.7', '丽江古城,束河古镇', '2345', 'https://example.com/collection7.jpg', '自由行'),
('user008', '西安历史文化游', 599.00, '参观兵马俑、华清池、大雁塔', '陕西省西安市', '历史文化', '4.8', '兵马俑,华清池,大雁塔', '6789', 'https://example.com/collection8.jpg', '跟团游'),
('user009', '厦门鼓浪屿浪漫游', 499.00, '游览鼓浪屿和厦门大学', '福建省厦门市', '浪漫', '4.6', '鼓浪屿,厦门大学', '3456', 'https://example.com/collection9.jpg', '自由行'),
('user010', '张家界探险游', 999.00, '徒步天门山和袁家界', '湖南省张家界市', '探险', '4.8', '天门山,袁家界', '4567', 'https://example.com/collection10.jpg', '自由行'),

-- ----------------------------
-- 插入 travel_payments 表测试数据
-- ----------------------------
INSERT INTO `travel_payments` (`username`, `order_id`, `item_id`, `item_name`, `amount`, `payment_method`, `status`, `quantity`) VALUES
('user001', 'PAY0001', 1, '故宫博物院门票', 60.00, '微信支付', 'SUCCESS', '1'),
('user002', 'PAY0002', 2, '长隆欢乐世界门票', 250.00, '支付宝', 'SUCCESS', '1'),
('user003', 'PAY0003', 3, '九寨沟门票', 220.00, '微信支付', 'SUCCESS', '1'),
('user004', 'PAY0004', 4, '丽江古城门票', 80.00, '银行卡', 'PENDING', '1'),
('user005', 'PAY0005', 5, '兵马俑门票', 120.00, '微信支付', 'SUCCESS', '1'),
('user006', 'PAY0006', 6, '鼓浪屿门票', 90.00, '支付宝', 'SUCCESS', '1'),
('user007', 'PAY0007', 7, '张家界门票', 248.00, '微信支付', 'PENDING', '1'),
('user008', 'PAY0008', 8, '苏州园林门票', 40.00, '银行卡', 'SUCCESS', '1'),
('user009', 'PAY0009', 9, '四川火锅套餐', 158.00, '微信支付', 'SUCCESS', '1'),
('user010', 'PAY0010', 10, '广州早茶套餐', 68.00, '支付宝', 'SUCCESS', '1');

-- ----------------------------
-- 插入 travel_safetytips 表测试数据
-- ----------------------------
INSERT INTO `travel_safetytips` (`title`, `description`, `image_url`, `sort_weight`, `status`) VALUES
('旅游前的准备工作', '旅游前要检查身份证、护照等证件，准备好常用药品，了解目的地的天气情况...', 'https://example.com/safety1.jpg', 1, 1),
('在景区游玩的安全注意事项', '在景区游玩时要遵守景区规定，不要离开指定路线，注意防滑防摔...', 'https://example.com/safety2.jpg', 2, 1),
('食品安全注意事项', '在旅游过程中要注意饮食卫生，避免食用生冷食物，选择正规餐厅...', 'https://example.com/safety3.jpg', 3, 1),
('交通安全注意事项', '在旅游过程中要遵守交通规则，选择正规的交通工具，系好安全带...', 'https://example.com/safety4.jpg', 4, 1),
('财物安全注意事项', '在旅游过程中要保管好个人财物，避免携带大量现金，注意防盗防骗...', 'https://example.com/safety5.jpg', 5, 1),
('应急处理方法', '在旅游过程中如果遇到紧急情况，要保持冷静，及时拨打当地的紧急救援电话...', 'https://example.com/safety6.jpg', 6, 1),
('高原旅游注意事项', '在高原地区旅游时要注意预防高原反应，避免剧烈运动，保持充足的睡眠...', 'https://example.com/safety7.jpg', 7, 1),
('水上活动安全注意事项', '在进行水上活动时要穿戴好救生设备，听从教练的指导，不要独自下水...', 'https://example.com/safety8.jpg', 8, 1),
('登山安全注意事项', '在登山时要选择合适的装备，遵循登山路线，注意天气变化...', 'https://example.com/safety9.jpg', 9, 1),
('夜间出行安全注意事项', '在夜间出行时要选择明亮的路线，避免前往偏僻的地方，注意自身安全...', 'https://example.com/safety10.jpg', 10, 1),

-- ----------------------------
-- 插入 travel_strategygroup 表测试数据
-- ----------------------------
INSERT INTO `travel_strategygroup` (`title`, `image`, `tag`, `tagIcon`, `avatar`, `members`, `description`, `price`, `type`, `groupName`, `groupDescription`, `dates`, `highlights`) VALUES
('北京旅游攻略群', 'https://example.com/group1.jpg', '北京', 'icon-beijing', 'https://example.com/avatar1.jpg', 1234, '北京旅游攻略分享群', 0.00, '攻略群', '北京旅游爱好者', '分享北京旅游的攻略、美食、住宿等信息', '2023-01-01至2023-12-31', '故宫、长城、天安门'),
('上海美食交流群', 'https://example.com/group2.jpg', '上海', 'icon-shanghai', 'https://example.com/avatar2.jpg', 2345, '上海美食交流群', 0.00, '美食群', '上海美食爱好者', '分享上海的美食推荐、餐厅评价等信息', '2023-01-01至2023-12-31', '本帮菜、小笼包、生煎包'),
('苏州园林摄影群', 'https://example.com/group3.jpg', '苏州', 'icon-suzhou', 'https://example.com/avatar3.jpg', 1122, '苏州园林摄影交流群', 0.00, '摄影群', '苏州摄影爱好者', '分享苏州园林的摄影技巧、最佳拍摄地点等信息', '2023-01-01至2023-12-31', '拙政园、留园、狮子林'),
('杭州西湖休闲群', 'https://example.com/group4.jpg', '杭州', 'icon-hangzhou', 'https://example.com/avatar4.jpg', 3456, '杭州西湖休闲交流群', 0.00, '休闲群', '杭州休闲爱好者', '分享杭州西湖的游玩攻略、休闲活动等信息', '2023-01-01至2023-12-31', '西湖十景、灵隐寺、宋城'),
('广州长隆亲子群', 'https://example.com/group5.jpg', '广州', 'icon-guangzhou', 'https://example.com/avatar5.jpg', 4567, '广州长隆亲子交流群', 0.00, '亲子群', '广州亲子家庭', '分享长隆的游玩攻略、亲子活动等信息', '2023-01-01至2023-12-31', '长隆欢乐世界、野生动物世界'),
('九寨沟摄影群', 'https://example.com/group6.jpg', '九寨沟', 'icon-jiuzhaigou', 'https://example.com/avatar6.jpg', 5678, '九寨沟摄影交流群', 0.00, '摄影群', '九寨沟摄影爱好者', '分享九寨沟的摄影技巧、最佳拍摄时间等信息', '2023-01-01至2023-12-31', '五彩池、长海、诺日朗瀑布'),
('丽江古城文艺群', 'https://example.com/group7.jpg', '丽江', 'icon-lijiang', 'https://example.com/avatar7.jpg', 2345, '丽江古城文艺交流群', 0.00, '文艺群', '丽江文艺爱好者', '分享丽江的文艺活动、民宿推荐等信息', '2023-01-01至2023-12-31', '丽江古城、束河古镇、玉龙雪山'),
('西安历史文化群', 'https://example.com/group8.jpg', '西安', 'icon-xian', 'https://example.com/avatar8.jpg', 6789, '西安历史文化交流群', 0.00, '文化群', '西安历史爱好者', '分享西安的历史文化、景点介绍等信息', '2023-01-01至2023-12-31', '兵马俑、华清池、大雁塔'),
('厦门鼓浪屿浪漫群', 'https://example.com/group9.jpg', '厦门', 'icon-xiamen', 'https://example.com/avatar9.jpg', 3456, '厦门鼓浪屿浪漫交流群', 0.00, '浪漫群', '厦门浪漫爱好者', '分享厦门的浪漫景点、约会圣地等信息', '2023-01-01至2023-12-31', '鼓浪屿、厦门大学、曾厝垵'),
('张家界探险群', 'https://example.com/group10.jpg', '张家界', 'icon-zhangjiajie', 'https://example.com/avatar10.jpg', 4567, '张家界探险交流群', 0.00, '探险群', '张家界探险爱好者', '分享张家界的探险路线、徒步技巧等信息', '2023-01-01至2023-12-31', '天门山、袁家界、金鞭溪'),

-- ----------------------------
-- 插入 travel_worldcharacteristics 表测试数据
-- ----------------------------
INSERT INTO `travel_worldcharacteristics` (`name`, `country`, `image`, `description`, `features`, `history`, `culture`, `tags`, `category`, `color`) VALUES
('长城', '中国', 'https://example.com/world1.jpg', '中国古代的军事防御工程', '世界文化遗产', '始建于西周时期', '中国古代文化的象征', '长城,历史,文化', '历史建筑', '#FF0000'),
('埃菲尔铁塔', '法国', 'https://example.com/world2.jpg', '法国巴黎的标志性建筑', '世界著名建筑', '建成于1889年', '法国工业革命的象征', '埃菲尔铁塔,法国,建筑', '城市建筑', '#0000FF'),
('金字塔', '埃及', 'https://example.com/world3.jpg', '埃及古代法老的陵墓', '世界文化遗产', '始建于公元前2600年', '古埃及文明的象征', '金字塔,埃及,历史', '历史建筑', '#FFFF00'),
('悉尼歌剧院', '澳大利亚', 'https://example.com/world4.jpg', '澳大利亚悉尼的标志性建筑', '世界文化遗产', '建成于1973年', '现代建筑的代表', '悉尼歌剧院,澳大利亚,建筑', '现代建筑', '#00FF00'),
('自由女神像', '美国', 'https://example.com/world5.jpg', '美国纽约的标志性建筑', '世界文化遗产', '建成于1886年', '自由和民主的象征', '自由女神像,美国,建筑', '城市建筑', '#00FFFF'),
('泰姬陵', '印度', 'https://example.com/world6.jpg', '印度阿格拉的标志性建筑', '世界文化遗产', '建成于1653年', '爱情的象征', '泰姬陵,印度,建筑', '历史建筑', '#FF00FF'),
('大本钟', '英国', 'https://example.com/world7.jpg', '英国伦敦的标志性建筑', '世界著名建筑', '建成于1859年', '英国议会制度的象征', '大本钟,英国,建筑', '城市建筑', '#FFA500'),
('东京塔', '日本', 'https://example.com/world8.jpg', '日本东京的标志性建筑', '世界著名建筑', '建成于1958年', '日本战后复兴的象征', '东京塔,日本,建筑', '城市建筑', '#800080'),
('圣索菲亚大教堂', '土耳其', 'https://example.com/world9.jpg', '土耳其伊斯坦布尔的标志性建筑', '世界文化遗产', '建成于537年', '拜占庭建筑的代表', '圣索菲亚大教堂,土耳其,建筑', '历史建筑', '#008000'),
('罗马斗兽场', '意大利', 'https://example.com/world10.jpg', '意大利罗马的标志性建筑', '世界文化遗产', '建成于80年', '古罗马文明的象征', '罗马斗兽场,意大利,历史', '历史建筑', '#800000'),

-- ----------------------------
-- 插入 myorders 表测试数据
-- ----------------------------
INSERT INTO `myorders` (`order_id`, `amount`, `status`, `create_time`) VALUES
('ORDER2023001', 60.00, 'PAID', NOW()),
('ORDER2023002', 250.00, 'COMPLETED', NOW()),
('ORDER2023003', 220.00, 'PAID', NOW()),
('ORDER2023004', 80.00, 'PENDING', NOW()),
('ORDER2023005', 120.00, 'COMPLETED', NOW()),
('ORDER2023006', 90.00, 'PAID', NOW()),
('ORDER2023007', 248.00, 'PENDING', NOW()),
('ORDER2023008', 40.00, 'COMPLETED', NOW()),
('ORDER2023009', 158.00, 'PAID', NOW()),
('ORDER2023010', 68.00, 'COMPLETED', NOW());

-- ----------------------------
-- 插入 admin 表测试数据
-- ----------------------------
INSERT INTO `admin` (`username`, `password`, `email`, `phone`, `create_time`) VALUES
('admin001', 'admin123', 'admin001@example.com', '13900139001', NOW()),
('admin002', 'admin123', 'admin002@example.com', '13900139002', NOW()),
('admin003', 'admin123', 'admin003@example.com', '13900139003', NOW()),
('admin004', 'admin123', 'admin004@example.com', '13900139004', NOW()),
('admin005', 'admin123', 'admin005@example.com', '13900139005', NOW()),
('admin006', 'admin123', 'admin006@example.com', '13900139006', NOW()),
('admin007', 'admin123', 'admin007@example.com', '13900139007', NOW()),
('admin008', 'admin123', 'admin008@example.com', '13900139008', NOW()),
('admin009', 'admin123', 'admin009@example.com', '13900139009', NOW()),
('admin010', 'admin123', 'admin010@example.com', '13900139010', NOW());

-- ----------------------------
-- 插入 chat_groups 表测试数据
-- ----------------------------
INSERT INTO `chat_groups` (`group_name`, `group_description`, `creator_id`, `created_at`) VALUES
('北京旅游交流群', '北京旅游爱好者交流群', 1, NOW()),
('上海美食分享群', '上海美食爱好者分享群', 2, NOW()),
('苏州园林摄影群', '苏州园林摄影爱好者交流群', 3, NOW()),
('杭州西湖休闲群', '杭州西湖休闲爱好者交流群', 4, NOW()),
('广州长隆亲子群', '广州长隆亲子游爱好者交流群', 5, NOW()),
('九寨沟摄影群', '九寨沟摄影爱好者交流群', 6, NOW()),
('丽江古城文艺群', '丽江古城文艺爱好者交流群', 7, NOW()),
('西安历史文化群', '西安历史文化爱好者交流群', 8, NOW()),
('厦门鼓浪屿浪漫群', '厦门鼓浪屿浪漫爱好者交流群', 9, NOW()),
('张家界探险群', '张家界探险爱好者交流群', 10, NOW());

-- ----------------------------
-- 插入 group_members 表测试数据
-- ----------------------------
INSERT INTO `group_members` (`group_id`, `user_id`, `join_time`, `role`) VALUES
(1, 1, NOW(), 'ADMIN'),
(1, 2, NOW(), 'MEMBER'),
(2, 2, NOW(), 'ADMIN'),
(2, 3, NOW(), 'MEMBER'),
(3, 3, NOW(), 'ADMIN'),
(3, 4, NOW(), 'MEMBER'),
(4, 4, NOW(), 'ADMIN'),
(4, 5, NOW(), 'MEMBER'),
(5, 5, NOW(), 'ADMIN'),
(5, 6, NOW(), 'MEMBER');

-- ----------------------------
-- 插入 group_chat_messages 表测试数据
-- ----------------------------
INSERT INTO `group_chat_messages` (`group_id`, `sender_id`, `content`, `send_time`, `message_type`) VALUES
(1, 1, '大家好，欢迎加入北京旅游交流群！', NOW(), 'TEXT'),
(1, 2, '请问故宫博物院几点开门？', NOW(), 'TEXT'),
(2, 2, '大家好，欢迎加入上海美食分享群！', NOW(), 'TEXT'),
(2, 3, '上海有什么好吃的本帮菜推荐？', NOW(), 'TEXT'),
(3, 3, '大家好，欢迎加入苏州园林摄影群！', NOW(), 'TEXT'),
(3, 4, '苏州园林什么时候拍照最好？', NOW(), 'TEXT'),
(4, 4, '大家好，欢迎加入杭州西湖休闲群！', NOW(), 'TEXT'),
(4, 5, '西湖十景都有哪些？', NOW(), 'TEXT'),
(5, 5, '大家好，欢迎加入广州长隆亲子群！', NOW(), 'TEXT'),
(5, 6, '长隆欢乐世界适合多大的孩子玩？', NOW(), 'TEXT');

-- ----------------------------
-- 插入 single_chat_messages 表测试数据
-- ----------------------------
INSERT INTO `single_chat_messages` (`sender_id`, `receiver_id`, `content`, `send_time`, `message_type`) VALUES
(1, 2, '你好，我计划去北京旅游，有什么推荐的景点吗？', NOW(), 'TEXT'),
(2, 1, '故宫博物院和长城一定要去，非常值得一看！', NOW(), 'TEXT'),
(3, 4, '你好，我是摄影爱好者，想请教一下拍摄园林的技巧。', NOW(), 'TEXT'),
(4, 3, '拍摄园林时要注意构图和光线，最好选择早上或傍晚拍摄。', NOW(), 'TEXT'),
(5, 6, '你好，我计划带孩子去长隆玩，有什么需要注意的吗？', NOW(), 'TEXT'),
(6, 5, '一定要提前买好门票，避开周末和节假日，人会少一些。', NOW(), 'TEXT'),
(7, 8, '你好，我计划去西安旅游，有什么推荐的美食吗？', NOW(), 'TEXT'),
(8, 7, '肉夹馍、凉皮、羊肉泡馍一定要尝尝，非常好吃！', NOW(), 'TEXT'),
(9, 10, '你好，我计划去厦门旅游，有什么推荐的住宿吗？', NOW(), 'TEXT'),
(10, 9, '鼓浪屿上的民宿很有特色，推荐你住一晚体验一下。', NOW(), 'TEXT');

-- ----------------------------
-- 插入 user_friends 表测试数据
-- ----------------------------
INSERT INTO `user_friends` (`user_id`, `friend_id`, `relation_status`, `remark`) VALUES
(1, 2, 1, '旅游伙伴'),
(2, 1, 1, '小明'),
(3, 4, 1, '摄影爱好者'),
(4, 3, 1, '小李'),
(5, 6, 1, '亲子游伙伴'),
(6, 5, 1, '小张'),
(7, 8, 1, '历史爱好者'),
(8, 7, 1, '小刘'),
(9, 10, 1, '浪漫之旅伙伴'),
(10, 9, 1, '小王');

SET FOREIGN_KEY_CHECKS = 1;