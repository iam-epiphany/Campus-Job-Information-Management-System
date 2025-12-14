/*
 Navicat Premium Data Transfer

 Source Server         : 本机
 Source Server Type    : MySQL
 Source Server Version : 50735
 Source Host           : localhost:3306
 Source Schema         : boot_zhaopin

 Target Server Type    : MySQL
 Target Server Version : 50735
 File Encoding         : 65001

 Date: 09/06/2024 14:47:40
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for apply
-- ----------------------------
DROP TABLE IF EXISTS `apply`;
CREATE TABLE `apply`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `p_id` int(11) NOT NULL COMMENT '职位Id',
  `resume_id` int(11) NULL DEFAULT NULL COMMENT '1代表在线简历，2附件简历',
  `state` int(11) NULL DEFAULT NULL,
  `handle_user` int(11) NULL DEFAULT NULL,
  `handle_time` date NULL DEFAULT NULL,
  `apply_time` date NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '申请职位表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of apply
-- ----------------------------
INSERT INTO `apply` VALUES (16, 9, 21, 2, 3, 1, '2024-04-22', '2020-04-22');
INSERT INTO `apply` VALUES (17, 9, 19, 1, 0, 1, '2024-06-09', '2020-04-22');
INSERT INTO `apply` VALUES (18, 9, 18, 1, 1, 1, '2024-04-22', '2024-04-22');

-- ----------------------------
-- Table structure for campus
-- ----------------------------
DROP TABLE IF EXISTS `campus`;
CREATE TABLE `campus`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `duty` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '在校职务',
  `award` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '获奖',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '获奖情况eduwork' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of campus
-- ----------------------------
INSERT INTO `campus` VALUES (5, 9, '班长', '软件开发大赛一等奖', '2024-04-22 15:06:40', '2024-04-22 15:09:19');

-- ----------------------------
-- Table structure for collection
-- ----------------------------
DROP TABLE IF EXISTS `collection`;
CREATE TABLE `collection`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `p_id` int(11) NOT NULL COMMENT '职位Id',
  `flag` int(11) NULL DEFAULT NULL COMMENT '1代表社会，2代表校园',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '收藏' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of collection
-- ----------------------------
INSERT INTO `collection` VALUES (13, 9, 18, 1);
INSERT INTO `collection` VALUES (14, 9, 19, 1);
INSERT INTO `collection` VALUES (15, 9, 21, 1);

-- ----------------------------
-- Table structure for department
-- ----------------------------
DROP TABLE IF EXISTS `department`;
CREATE TABLE `department`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `PK_NAME`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of department
-- ----------------------------
INSERT INTO `department` VALUES (13, '大河科技', '2024-04-22 14:42:32', '2024-04-22 14:41:50');
INSERT INTO `department` VALUES (14, '中国铁路局第五局', '2024-04-22 14:42:45', '2024-04-22 14:42:03');
INSERT INTO `department` VALUES (15, '中国人民银行', '2024-04-22 14:42:58', '2024-04-22 14:42:16');

-- ----------------------------
-- Table structure for education
-- ----------------------------
DROP TABLE IF EXISTS `education`;
CREATE TABLE `education`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `school` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '毕业院校',
  `level` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '学历',
  `from_time` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '从---时间',
  `to_time` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '到--',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '教育经历' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of education
-- ----------------------------
INSERT INTO `education` VALUES (5, 9, '清华大学', '本科', '2018-10-03', '2021-04-22', '2024-04-22 15:04:55', '2024-05-22 15:09:21');

-- ----------------------------
-- Table structure for grade
-- ----------------------------
DROP TABLE IF EXISTS `grade`;
CREATE TABLE `grade`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户id',
  `score` float NULL DEFAULT NULL COMMENT '分数',
  `classify` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '类型',
  `orig_quest` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '初始答案',
  `score_detail` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分数详情',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '成绩表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of grade
-- ----------------------------
INSERT INTO `grade` VALUES (5, 9, 0, NULL, '\"{1=B, 2=B, 3=B, 4=B, 5=C, 6=C, 7=B, 8=C, 9=C, 10=C}\"', '\"{1=n, 2=n, 3=n, 4=n, 5=n, 6=n, 7=n, 8=n, 9=n, 10=n}\"');

-- ----------------------------
-- Table structure for information
-- ----------------------------
DROP TABLE IF EXISTS `information`;
CREATE TABLE `information`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户id',
  `name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名字',
  `sex` varchar(3) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '性别',
  `email` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '邮箱',
  `poli_status` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '政治面貌',
  `phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '联系方式',
  `photo` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '头像',
  `files` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '附件文件',
  `job_intension` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '求职意向',
  `describes` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '描述',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `doubleKey`(`user_id`, `name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户信息表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of information
-- ----------------------------
INSERT INTO `information` VALUES (8, 9, '周树人', '男', '12306@qq.com', '群众', '15656561234', '164586381525273.png', '', 'JAVA软件开发', '技术很好，人很帅', '2024-04-22 15:04:04', '2024-02-26 15:47:32');

-- ----------------------------
-- Table structure for job
-- ----------------------------
DROP TABLE IF EXISTS `job`;
CREATE TABLE `job`  (
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP,
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `PK_NAME`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of job
-- ----------------------------
INSERT INTO `job` VALUES ('技术', '2024-04-22 14:43:19', '2024-04-22 14:42:37', 5);
INSERT INTO `job` VALUES ('销售', '2024-04-22 14:43:30', '2024-04-22 14:42:48', 6);
INSERT INTO `job` VALUES ('管理', '2024-04-22 14:43:35', '2024-04-22 14:42:53', 7);

-- ----------------------------
-- Table structure for positions
-- ----------------------------
DROP TABLE IF EXISTS `positions`;
CREATE TABLE `positions`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `p_name` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '职位名称',
  `p_classify` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '职位分类',
  `p_describe` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '描述',
  `p_responsibility` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '职责',
  `p_request` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '要求',
  `p_workSite` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '工作地点',
  `p_department` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '部门',
  `p_flag` int(11) NULL DEFAULT NULL COMMENT '标志1表示社会招聘，2表示校园招聘',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `p_name`(`p_name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 26 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '职位表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of positions
-- ----------------------------
INSERT INTO `positions` VALUES (18, 'T图书书架管理员', '管理', '管理图书馆书籍', '负责图书馆书籍的整理以及摆放', '细心、认真、认字', '图书馆', '大河兼职', 2, '2020-04-22 14:57:44', '2020-04-22 14:57:44');
INSERT INTO `positions` VALUES (19, 'J教室信息员', '管理', '机房电脑的管理', '负责日常机房电脑的开机、关机以及清理', '熟悉电脑操作', '机房', '大河兼职', 2, '2020-04-22 14:59:06', '2020-04-22 14:59:06');
INSERT INTO `positions` VALUES (20, 'Y银行卡宣传员', '销售', '对公司产品宣传', '负责中国人民银行的银行卡宣传推销', '沟通能力好、具有团队精神', '北京', '中国人民银行', 1, '2020-04-22 15:00:23', '2020-04-22 15:00:23');
INSERT INTO `positions` VALUES (21, 'T图纸设计师', '技术', '对一些项目的工程图进行绘制', '使用CAD进行图像绘制', '会CAD', '上海', '中国铁路局第五局', 2, '2020-04-22 15:01:16', '2020-04-22 15:01:16');
INSERT INTO `positions` VALUES (22, 'D打字员', '管理', '按需求录入文本信息', '按需求录入文本信息', '按需求录入文本信息', '北京', '中国人民银行', 2, '2022-02-26 15:54:44', '2022-02-26 15:54:44');
INSERT INTO `positions` VALUES (23, 'Z建筑工', '管理', '按需求完成建筑任务', '按需求完成建筑任务', '按需求完成建筑任务', '北京', '中国铁路局第五局', 2, '2022-02-26 15:55:13', '2022-02-26 15:55:13');
INSERT INTO `positions` VALUES (24, 'S水泥工', '管理', '按需求完成水泥任务', '按需求完成水泥任务', '按需求完成水泥任务', '北京', '中国铁路局第五局', 2, '2022-02-26 15:55:37', '2022-02-26 15:55:37');
INSERT INTO `positions` VALUES (25, 'C程序员', '技术', '按需求完成开发任务', '按需求完成开发任务', '按需求完成开发任务', '北京', '中国人民银行', 1, '2022-02-26 15:56:00', '2022-02-26 15:56:00');

-- ----------------------------
-- Table structure for project
-- ----------------------------
DROP TABLE IF EXISTS `project`;
CREATE TABLE `project`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `project_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '项目名称',
  `from_time` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '从---时间',
  `to_time` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '到--',
  `describes` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '项目描述',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '项目经验' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of project
-- ----------------------------
INSERT INTO `project` VALUES (5, 9, '智能供电', '2020-04-01', '2020-04-30', '智能供电', '2024-04-22 15:05:45', '2024-04-22 15:09:11');

-- ----------------------------
-- Table structure for question
-- ----------------------------
DROP TABLE IF EXISTS `question`;
CREATE TABLE `question`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `q_name` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '问题的名称',
  `q_chose` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '选项',
  `q_answer` varchar(5) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '答案',
  `q_classify` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '分类',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 75 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '问答表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of question
-- ----------------------------
INSERT INTO `question` VALUES (1, '选出下面的不同', 'A:1/3;B:1/4;C:1/5;D:3/9', 'D', '逻辑', '2017-12-05 21:37:49', '2018-03-11 16:22:20');
INSERT INTO `question` VALUES (2, '小说离不开现实生活，没有深入体验生活的人是不可能写出优秀作品的。', 'A. 诗人、小说家不可能年轻;   B. 创作小说都是老人们的事  ;  C. 要创作小说必须有足够的生活经验 ; D. 作小说要靠运气 ', 'C', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (3, '如果张未在2000年后从大学毕业，他就必须修过世界历史导论。   则这一论点是从下列哪句话中推出？()', 'A. 在2000年前，大学学习中，世界历史导论不是必修课 ;   B. 每一个选修世界历史导论的学生都是2000年以后大学毕业的 ;  C. 没有一个2000年前毕业的大学生修过世界历史导论;  D. 所有2000年后毕业的大学生都必须修世界历史导论', 'D', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (4, '下面是甲、乙、丙、丁四城市某日的天气预报：已知四城市有三种天气情况，甲市和丙市的天气相同，乙市和丁市当天没有雨。   以下推断不正确的是( )。', 'A. 甲市小雨;  B. 乙市多云;   C. 丙市晴;  D. 丁市晴', 'C', '逻辑', '2017-12-05 21:37:49', '2018-01-21 15:44:09');
INSERT INTO `question` VALUES (5, '在下列四个选择中，与其他三项意见差别最大的一项是()。', ' A.没有事物是不运动变化的 ;   B.不运动变化的事物是不存在的  ; C.凡事皆变 ; D.不运动变化的事物不是不可能的', 'D', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (6, '小董并非既懂英文又懂法语。    如果上述断定为真，那么下列哪项断定必定为真？()', 'A.小董懂英文但不懂法语  ; B.小董并懂法语但不懂英文  ; C.小董既不懂英文又不懂法语;  D.如果小董懂英文，小董一定不懂法语', 'D', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (7, '2  6 16 44 () 328', 'A.120  ; B.110  ; C.108;  D.104', 'A', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (8, '4  8 20  60 210 ()', 'A.390  ; B.840  ; C.890;  D.1024', 'B', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (9, '12  14  17 22  29 ()', 'A.31 ; B.36 ; C.40;  D.56', 'C', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (10, '某市出租车收费标准是：起步价11元，可乘3公里，3公里到5公里，每一公里1.3元，超过5公里，每公里2.4元，小张一次乘车付了37.6元，那么他乘坐多少公里', 'A.15 ; B.16 ; C.17;  D.18', 'A', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (11, '轮船顺流航行的速度24公里每小时，逆流航行速度18公里每小时，问水流的速度是？', 'A.8公里/时 ; B.3公里/时 ; C.6公里/时;  D.2公里/时', 'A', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (12, '超速：交警：处罚（）', 'A.犯规：裁判员：禁赛; B.超载：路政：卸货 ; C.故障：工程师：维修;  D.作弊：学生：重修', 'C', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (13, '画家：作家（）', 'A.工人：农民; B.土豆：山芋 ; C.绿茶：红茶;  D.军人：诗人', 'D', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (14, '-1  3  1  7  9  23 （）', 'A.25  ;B:37 ;C.39;  D.41', 'D', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (15, '0 9  26  65  124()', 'A.186;B:217 ;C.216;  D.215', 'B', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (16, '馒头：面点：食物（）', 'A.钻石：珠宝：矿物; B.香樟：木材：森林 ; C.普洱：茶具：器皿;  D.冰箱：家电：电器', 'D', '逻辑', '2017-12-05 21:37:49', '2017-12-05 22:27:55');
INSERT INTO `question` VALUES (17, '灯泡：台灯（）', 'A.手机：电话;B.水：矿泉水;C.纸张：打印机;D.木门：房间', 'D', '逻辑', '2017-12-20 17:00:00', '2017-12-20 17:00:00');
INSERT INTO `question` VALUES (18, '1  1/3  3/5  15/7  105/9 ', 'A.18 1/13 ;B:19 1/2;C:34 4/11;D:85 10/11', 'D', '逻辑', '2017-12-20 17:03:43', '2017-12-20 17:03:43');
INSERT INTO `question` VALUES (19, '0  1  3  8  22  63 ()', 'A.121 ;B:125;C:169;D:185', 'D', '逻辑', '2017-12-20 17:03:43', '2017-12-20 17:03:43');
INSERT INTO `question` VALUES (20, '“按揭”是一种以银行行为销售者和购买者媒介的分期付款方式，下面属于“按揭的是”？', 'A.小李贷款开店;B:学校贷款该教学楼;C:小李贷款买别墅;D:小张贷款付学费', 'C', '逻辑', '2017-12-20 17:03:43', '2017-12-20 17:03:43');
INSERT INTO `question` VALUES (21, '长江上游的A港与下游的S港相距270千米，以轮船以恒定速度从A港到S港需要6.75小时，返回需要9小时，如果一只漂流瓶从A港顺水漂流到S港。需要的时间是', 'A.84小时;B.50小时;C.54小时;D.81小时', 'C', '逻辑', '2017-12-25 20:59:10', '2017-12-25 20:59:12');
INSERT INTO `question` VALUES (22, '2013年是中国农历的蛇年。本世纪余下的年分里，农历是蛇年的年份有', 'A.5个;B.6个;C.7个小时;D.8个', 'C', '逻辑', '2017-12-25 20:59:10', '2017-12-25 20:59:12');
INSERT INTO `question` VALUES (23, '12  14  17 22  29 ()', 'A.31 ; B.36 ; C.40;  D.56', 'C', '逻辑', '2017-12-25 21:02:12', '2017-12-25 21:02:12');
INSERT INTO `question` VALUES (25, '选出下面的不同', 'A:1/3;B:1/4;C:1/5;D:3/9', 'D', '逻辑', '2018-01-21 14:51:14', '2018-01-21 14:51:14');
INSERT INTO `question` VALUES (26, '在Java中，负责对字节代码解释执行的是', 'A.应用服务器;B. 虚拟机;C. 垃圾回收器;D. 编译器', 'B', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (27, ' 一个栈的输入序列为1 2 3 4 5，则下列序列中不可能是栈得输出序列的是', 'A. 5 4 1 3 2;B. 2 3 4 1 5;C. 1 5 4 3 2;D. 2 3 1 4 5', 'A', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (28, '要想在你的视图上成功的执行查询需要做什么', 'A. 只能在基础表中有select权限;B. 在视图中需要有select权限;C. 基础表中必须有数据;D. 基础表必须在同一个 用户模式中', 'B', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (29, 'Oracle中VARCHAR2类型的最大长度是', 'A. 4000;B. 3000;C. 1000;D. 2000', 'A', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (30, '当客户端关闭一个从连接池中获取的连接, 会发生下面哪一种情况?', 'A. 连接不会关闭，只是简单地还给连接池;B. 连接被关闭，但又被重新打开并还给连接池;C. 连接永久性关闭', 'A', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (31, '以下哪些不是javascript的全局函数', 'A. eval;B. escape;C. setTimeout;D. parseFloat', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (32, '在UML提供的图中，（  ）用于按时间顺序描述对象间的交互', 'A. 协作图;B. 网络图;C. 序列图;D. 状态图', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (33, '在实现DAO设计模式时，下面哪种模式经常被采用：', 'A. Proxy模式;B. Factory模式;C. Prototype模式;D. Observer模式', 'B', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (34, '如果配置一个Servlet需要使用的参数，最好在哪个方法中加载', 'A. init;B. doGet;C. doPost;D. service', 'A', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (35, '类的实例方法表示的是什么？', 'A. 父类对象的行为;B. 类的属性;C. 类对象的行为;D. 类的行为', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (36, '下面说法正确的是', 'A. JAVA中线程是非抢占式的;B. JAVA中的线程不可以共享数据;C. 每个JAVA程序都至少有一个线程，即主线程;D. JAVA中的线程不可以共享代码', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (37, 'TCP协议在每次建立或拆除连接时，都要在收发双方之间交换_________ 报文', 'A. 1个;B. 2个;C. 3个;D. 4个', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (38, '网络操作系统和分布式操作系统的主要区别是', 'A. 是否连接多台计算机;B. 计算机之间能否通信;C. 网上资源能否共享;D. 各台计算机有没有主次之分', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (39, '下列描述中正确的是', 'A. 软件工程只是解决软件项目的管理问题;B. 软件工程只是解决软件开发中的技术问题;C. 软件工程的主要思想是强调在软件开发过程中需要应用工程化的原则;D. 软件工程主要解决软件产品的生产率问题', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (40, '项目中的技术风险是通常是通过（）方法来缓解的', 'A. 技术文档;B. 架构原型验证;C. 代码复审;D. 单元测试', 'C', '技术', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (41, '对组织内部人力资源供给的预测，常用的方法有：马尔可夫分析法、档案资料分 析法和', 'A.趋势分析法;B.管理者继任模型;C.德尔菲法;D.回归预测法', 'B', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (42, '某公司今年离职人员数为30，而今年在职人员的平均数为150，那么，该公司的人员变动率是', 'A.20%;B.10%;C.15%;D.25%', 'A', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (43, '当职位空缺有许多种，而且在某一特定地区内又有足够的求职者的情况下，应该使用以下哪种招募形式', 'A.报纸;B.广播电视;C.杂志;D.招募现场的宣传资料', 'B', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (44, '在人员甄选活动中，对一个人所学知识和技能的基本检测称之为', 'A.能力测试;B.人格测试;C.成就测试;D.兴趣测试', 'C', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (45, '考核绩效中最简单也最常用的工具是', 'A.图表评定法;B.交替排序法;C.配对比较法;D.强制分布法', 'A', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (46, '失业保险所属的员工福利类型是', 'A.企业福利;B.法定福利;C.生活福利;D.有偿假期', 'B', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (47, '360度考核所面临的最大难题是', 'A.信度;B.效度;C.可接受度;D.完备性', 'A', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (48, '将人的资质作为确定等级结构主要依据的薪酬模式为', 'A.计件工资制;B.绩效工资制;C.技能工资制;D.职位工资制', 'C', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (49, '目前在激励员工方面应用最普遍的员工所有权形式是', 'A.员工持股计划;B.股票期权计划;C.收益分享计划;D.利润分享计划', 'A', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (50, '成人学习的最好方式是 ', 'A.老师传授;B.老师传授为主，自学为辅;C.被动学习;D.自我学习', 'D', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (51, '人与职业相匹配理论的提出者是', 'A.斯金纳;B.巴甫洛夫;C.霍兰德;D.帕森斯', 'D', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (52, '绩效反馈最主要的方式是', 'A.绩效面谈;B.绩效辅导;C.绩效沟通;D.绩效改进', 'A', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (53, '企业文化的中心内容是', 'A.控制行为;B.尊重人;C.提高绩效;D.品牌认同', 'B', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (54, '人力资源需求预测方法中的专家判断法又称', 'A.回归分析法;B．经验预测法;C．德尔菲法;D．马尔可夫分析法', 'C', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (55, '企业对新员工上岗前进行的培训称为', 'A．培训;B．岗前培训;C．脱产培训;D．在职培训', 'B', '人力资源', '2018-03-14 14:07:45', '2018-03-14 14:07:45');
INSERT INTO `question` VALUES (56, 'Java是从（ ）语言改进重新设计', 'A．Ada;B．C++;C．Pasacal;D．BASIC', 'B', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (57, '下列语句哪一个正确', 'A.Java程序经编译后会产生machine code;B.Java程序经编译后会产生byte code;C.Java程序经编译后会产生DLL;D.以上都不正确', 'B', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (58, '提供Java存取数据库能力的包是', 'A．java.sql;B．java.awt;C．java.lang;D．java.swing', 'A', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (59, '下列运算符合法的是', 'A．&&;B．<>;C．if;D．:=', 'A', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (60, '下列说法正确的有', 'A． class中的constructor不可省略;B． constructor必须与class同名，但方法不能与class同名;C． constructor在一个对象被new时执行;D． 一个class只能定义一个constructor', 'C', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (61, '下列哪一种叙述是正确的', 'A.abstract修饰符可修饰字段、方法和类;B.抽象方法的body部分必须用一对大括号{ }包住;C.声明抽象方法，大括号可有可无;D． 声明抽象方法不可写出大括号', 'D', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (62, '下列语句正确的是', 'A． 形式参数可被视为local variable;B． 形式参数可被字段修饰符修饰;C． 形式参数为方法被调用时，真正被传递的参数;D.形式参数不可以是对象', 'C', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (63, '下面的哪个赋值语句是不对的?', 'A．float f = 11.1;B．double d = 5.3E12;C．double d = 3.14159;D．double d = 3.14D', 'A', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (64, '下面哪个是不合法的标识符?', 'A．$persons;B．TwoUsers;C．*point;D．_endline;', 'C', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (65, '若在某一个类定义中定义有如下的方法： final void aFinalFunction( )则该方法属于（）', 'A、本地方法;B、静态方法;C、最终 方法 ;D、抽象方法 ', 'C;', '技术', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (66, '在职业活动中，“选择最佳手段以实现职责最优结果，努力规避风险”，这一做法体现的职业活动内在的道德准则是', 'A. 谨慎;B. 审慎;C. 慎微;D. 慎独', 'B', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (67, '敬业的特征是', 'A. 主动、务实、持久;B. 遵约、守纪、爱岗;C. 加班、奉献、忠诚;D. 细致、耐心、少言', 'A', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (68, ' 诚信的“智慧性”是指在坚持诚信宗旨前提下，还要', 'A. 深藏不露;B. 始终言语谨慎;C. 讲究方式策略;D. 注重运用先进科技手段', 'C', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (69, '劳动法律体系的(　)包括工作时间和休息休假制度、工资制度、劳动安全卫生制度以及女职工和未成年特殊保护制度等', 'A. 劳动标准制度;B. 促进就业法律制度;C. 职业培训制度;D. 社会保险和福利制度', 'A', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (70, '短期企业唯一可变的生产要素是', 'A.生产资料;B.劳动资料;C.资本投入;D.劳动投入', 'D', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (71, '以下不属于劳动保障法的是', 'A.促进就业法;B.社会保险法;C.工作时间法;D.劳动福利法', 'C', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (72, ' 社会知觉失真的表现不包括', 'A. 蝴蝶效应;B. 光环效应;C. 投射效应;D. 对比效应', 'A', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (73, '(　)是将人的智力、人格、兴趣、情绪等心理特征，按一定规则表示成数字。并赋予这些数字一定解释的过程', 'A. 心理测量;B. 素质测验;C. 生理测量;D. 人事测评', 'A', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');
INSERT INTO `question` VALUES (74, ' 劳动法的立法宗旨在于', 'A. 规范企业的行为;B. 规范劳动者行为;C. 保护劳动者的合法权益;D. 规范劳动力市场', 'C', '人力资源', '2018-03-15 13:59:39', '2018-03-15 13:59:39');

-- ----------------------------
-- Table structure for questtype
-- ----------------------------
DROP TABLE IF EXISTS `questtype`;
CREATE TABLE `questtype`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `create_time` datetime(0) NULL DEFAULT NULL,
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `PK_NAME`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of questtype
-- ----------------------------
INSERT INTO `questtype` VALUES (11, '综合技能测试', '2024-04-22 14:43:51', '2024-04-22 14:43:09');

-- ----------------------------
-- Table structure for resume
-- ----------------------------
DROP TABLE IF EXISTS `resume`;
CREATE TABLE `resume`  (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `position_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '投递职位',
  `flag` int(11) NULL DEFAULT NULL COMMENT '1表示在线简历2表示附件简历',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  `R` int(5) NULL DEFAULT 0 COMMENT '0表示未读1表示1读',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci ROW_FORMAT = Compact;

-- ----------------------------
-- Records of resume
-- ----------------------------
INSERT INTO `resume` VALUES (15, 9, '校园招-图书书架管理员', 1, '2024-04-22 15:14:45', '2024-04-22 15:14:45', 1);

-- ----------------------------
-- Table structure for role
-- ----------------------------
DROP TABLE IF EXISTS `role`;
CREATE TABLE `role`  (
  `role_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '角色Id',
  `role_name` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL,
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '角色表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of role
-- ----------------------------
INSERT INTO `role` VALUES (1, 'user');
INSERT INTO `role` VALUES (2, 'admin');

-- ----------------------------
-- Table structure for skill
-- ----------------------------
DROP TABLE IF EXISTS `skill`;
CREATE TABLE `skill`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `skill_1` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '技能一',
  `skill_2` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '技能二',
  `skill_3` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '技能三',
  `skill_4` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '技能四',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '技能' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of skill
-- ----------------------------
INSERT INTO `skill` VALUES (5, 9, 'JAVA', 'PYTHON', 'C', 'C[[+]][[+]]', '2024-04-22 15:06:25', '2024-04-22 15:09:15');

-- ----------------------------
-- Table structure for user
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户id',
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `password` varchar(60) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  `answer1` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '答案一',
  `answer2` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '答案二',
  `flag` int(11) NULL DEFAULT 1 COMMENT '标识符',
  `role_id` int(11) NULL DEFAULT NULL,
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 12 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of user
-- ----------------------------
INSERT INTO `user` VALUES (1, 'admin', 'e10adc3949ba59abbe56e057f20f883e', 'admin', 'admin', 1, 2, '2024-03-23 22:06:17', '2024-03-23 22:06:18');
INSERT INTO `user` VALUES (9, 'zhangsan', 'e10adc3949ba59abbe56e057f20f883e', '张三', '1111', 1, 1, '2024-04-22 15:01:19', '2024-04-22 15:01:19');
INSERT INTO `user` VALUES (10, 'lisi', 'e10adc3949ba59abbe56e057f20f883e', '李四', '13222223333', 1, 1, '2024-04-26 15:46:14', '2024-04-26 15:46:14');
INSERT INTO `user` VALUES (11, 'wbz', 'e10adc3949ba59abbe56e057f20f883e', '1111', '1111', 1, 1, '2024-06-09 14:46:54', '2024-06-09 14:46:54');

-- ----------------------------
-- Table structure for work
-- ----------------------------
DROP TABLE IF EXISTS `work`;
CREATE TABLE `work`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(11) NOT NULL COMMENT '用户ID',
  `company` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '公司名称',
  `duty` varchar(10) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '职务',
  `from_time` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '从---时间',
  `to_time` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '到--',
  `responsibility` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '职责',
  `create_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `update_time` datetime(0) NULL DEFAULT CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '工作经历' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of work
-- ----------------------------
INSERT INTO `work` VALUES (5, 9, '省电力公司', '软件开发', '2020-04-01', '2020-04-30', '开发软件', '2024-04-22 15:05:25', '2024-04-22 15:09:07');

SET FOREIGN_KEY_CHECKS = 1;
