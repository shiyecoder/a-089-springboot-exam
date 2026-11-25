/*
 Navicat Premium Dump SQL

 Source Server         : local
 Source Server Type    : MySQL
 Source Server Version : 80041 (8.0.41)
 Source Host           : localhost:3306
 Source Schema         : ry-vue

 Target Server Type    : MySQL
 Target Server Version : 80041 (8.0.41)
 File Encoding         : 65001

 Date: 13/01/2026 22:07:12
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for exam_answer
-- ----------------------------
DROP TABLE IF EXISTS `exam_answer`;
CREATE TABLE `exam_answer`  (
  `answer_id` bigint NOT NULL AUTO_INCREMENT COMMENT '答案ID',
  `record_id` bigint NOT NULL COMMENT '考试记录ID',
  `question_id` bigint NOT NULL COMMENT '试题ID',
  `answer_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '答案内容（理论题：选项ID或选项ID数组JSON，简答题：文本答案）',
  `is_correct` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否正确（理论题自动判分，简答题NULL）',
  `score` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '得分',
  `review_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '批阅人（简答题）',
  `review_time` datetime NULL DEFAULT NULL COMMENT '批阅时间',
  `review_remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '批阅备注',
  PRIMARY KEY (`answer_id`) USING BTREE,
  INDEX `idx_record_id`(`record_id` ASC) USING BTREE,
  INDEX `idx_question_id`(`question_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 90 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '考试答案表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_answer
-- ----------------------------
INSERT INTO `exam_answer` VALUES (60, 7, 1, '73', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (61, 7, 2, '[\"69\",\"70\"]', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (62, 7, 3, '1', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (63, 7, 4, '11', NULL, 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (64, 7, 5, '12', '1', 2.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (65, 7, 6, '1', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (66, 7, 7, '18', '1', 3.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (67, 7, 8, '[\"21\",\"22\"]', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (68, 7, 9, '25', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (69, 7, 10, '33', NULL, 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (70, 8, 1, '73', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (71, 8, 2, '[\"69\",\"70\"]', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (72, 8, 3, '1', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (73, 8, 4, '12', NULL, 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (74, 8, 5, '11', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (75, 8, 6, '1', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (76, 8, 7, '18', '1', 3.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (77, 8, 8, '[\"21\",\"22\"]', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (78, 8, 9, '26', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (79, 8, 10, '33', NULL, 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (80, 8, 11, '30', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (81, 8, 14, '[\"39\",\"40\"]', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (82, 8, 20, '[\"57\",\"58\"]', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (83, 8, 12, '1', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (84, 8, 13, '36', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (85, 8, 15, '44', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (86, 8, 16, '1', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (87, 8, 17, '49', '0', 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (88, 8, 18, '33', NULL, 0.00, NULL, NULL, NULL);
INSERT INTO `exam_answer` VALUES (89, 8, 19, '53', '1', 3.00, NULL, NULL, NULL);

-- ----------------------------
-- Table structure for exam_category
-- ----------------------------
DROP TABLE IF EXISTS `exam_category`;
CREATE TABLE `exam_category`  (
  `category_id` bigint NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `category_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类名称',
  `category_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '分类类型：1-岗位（物流/专卖/营销），2-等级（初级/中级/高级）',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父分类ID，0表示顶级',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`category_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '题库分类表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_category
-- ----------------------------
INSERT INTO `exam_category` VALUES (1, '物流', '1', 0, 1, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '物流岗位');
INSERT INTO `exam_category` VALUES (2, '专卖', '1', 0, 2, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '专卖岗位');
INSERT INTO `exam_category` VALUES (3, '营销', '1', 0, 3, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '营销岗位');
INSERT INTO `exam_category` VALUES (4, '初级', '2', 0, 1, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '初级等级');
INSERT INTO `exam_category` VALUES (5, '中级', '2', 0, 2, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '中级等级');
INSERT INTO `exam_category` VALUES (6, '高级', '2', 0, 3, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '高级等级');

-- ----------------------------
-- Table structure for exam_chapter
-- ----------------------------
DROP TABLE IF EXISTS `exam_chapter`;
CREATE TABLE `exam_chapter`  (
  `chapter_id` bigint NOT NULL AUTO_INCREMENT COMMENT '章节ID',
  `position_id` bigint NULL DEFAULT NULL COMMENT '岗位ID',
  `level_id` bigint NULL DEFAULT NULL COMMENT '等级ID',
  `chapter_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '章节名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`chapter_id`) USING BTREE,
  INDEX `idx_position_id`(`position_id` ASC) USING BTREE,
  INDEX `idx_level_id`(`level_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '章节表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_chapter
-- ----------------------------
INSERT INTO `exam_chapter` VALUES (1, 1, 1, '物流-初级 基础流程', 1, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '基础知识');
INSERT INTO `exam_chapter` VALUES (2, 1, 1, '物流-初级 安全规范', 2, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '安全与规范');
INSERT INTO `exam_chapter` VALUES (3, 1, 2, '物流-中级 仓储优化', 1, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '仓储与调度');
INSERT INTO `exam_chapter` VALUES (4, 1, 2, '物流-中级 运输计划', 2, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '运输与成本');
INSERT INTO `exam_chapter` VALUES (5, 1, 3, '物流-高级 网络规划', 1, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '网络与供应链');
INSERT INTO `exam_chapter` VALUES (6, 1, 3, '物流-高级 风险管理', 2, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '风控与应急');
INSERT INTO `exam_chapter` VALUES (7, 2, 4, '专卖-初级 产品认知', 3, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '基础产品知识');
INSERT INTO `exam_chapter` VALUES (8, 2, 4, '专卖-初级 服务礼仪', 4, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '服务与礼仪');
INSERT INTO `exam_chapter` VALUES (9, 2, 5, '专卖-中级 销售话术', 3, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '销售技巧');
INSERT INTO `exam_chapter` VALUES (10, 2, 5, '专卖-中级 客户维护', 4, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '维护与复购');
INSERT INTO `exam_chapter` VALUES (11, 2, 6, '专卖-高级 旗舰运营', 3, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '门店运营');
INSERT INTO `exam_chapter` VALUES (12, 2, 6, '专卖-高级 数据驱动', 4, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '数据分析与决策');
INSERT INTO `exam_chapter` VALUES (13, 3, 7, '营销-初级 市场入门', 5, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '市场基础');
INSERT INTO `exam_chapter` VALUES (14, 3, 7, '营销-初级 文案基础', 6, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '文案与素材');
INSERT INTO `exam_chapter` VALUES (15, 3, 8, '营销-中级 投放实战', 5, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '投放与优化');
INSERT INTO `exam_chapter` VALUES (16, 3, 8, '营销-中级 活动策划', 6, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '策划与执行');
INSERT INTO `exam_chapter` VALUES (17, 3, 9, '营销-高级 品牌战略', 5, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '品牌与长期主义');
INSERT INTO `exam_chapter` VALUES (18, 3, 9, '营销-高级 增长实验', 6, '0', 'admin', '2026-01-13 14:59:55', '', NULL, '增长与实验');

-- ----------------------------
-- Table structure for exam_level
-- ----------------------------
DROP TABLE IF EXISTS `exam_level`;
CREATE TABLE `exam_level`  (
  `level_id` bigint NOT NULL AUTO_INCREMENT COMMENT '等级ID',
  `level_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '等级名称',
  `position_id` bigint NOT NULL COMMENT '所属岗位ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`level_id`) USING BTREE,
  INDEX `idx_position_id`(`position_id` ASC) USING BTREE,
  CONSTRAINT `fk_level_position` FOREIGN KEY (`position_id`) REFERENCES `exam_position` (`position_id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '等级表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_level
-- ----------------------------
INSERT INTO `exam_level` VALUES (1, '初级', 1, 1, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '物流-初级');
INSERT INTO `exam_level` VALUES (2, '中级', 1, 2, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '物流-中级');
INSERT INTO `exam_level` VALUES (3, '高级', 1, 3, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '物流-高级');
INSERT INTO `exam_level` VALUES (4, '初级', 2, 1, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '专卖-初级');
INSERT INTO `exam_level` VALUES (5, '中级', 2, 2, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '专卖-中级');
INSERT INTO `exam_level` VALUES (6, '高级', 2, 3, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '专卖-高级');
INSERT INTO `exam_level` VALUES (7, '初级', 3, 1, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '营销-初级');
INSERT INTO `exam_level` VALUES (8, '中级', 3, 2, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '营销-中级');
INSERT INTO `exam_level` VALUES (9, '高级', 3, 3, '0', 'admin', '2026-01-13 16:18:21', '', NULL, '营销-高级');

-- ----------------------------
-- Table structure for exam_option
-- ----------------------------
DROP TABLE IF EXISTS `exam_option`;
CREATE TABLE `exam_option`  (
  `option_id` bigint NOT NULL AUTO_INCREMENT COMMENT '选项ID',
  `question_id` bigint NOT NULL COMMENT '试题ID',
  `option_label` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '选项标签（A/B/C/D等）',
  `option_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '选项内容',
  `option_image` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '选项配图（单图）',
  `is_correct` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否正确答案（0否 1是）',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  PRIMARY KEY (`option_id`) USING BTREE,
  INDEX `idx_question_id`(`question_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 77 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '选项表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_option
-- ----------------------------
INSERT INTO `exam_option` VALUES (9, 3, 'A', '正确', NULL, '0', 1);
INSERT INTO `exam_option` VALUES (10, 3, 'B', '错误', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (11, 5, 'A', '穿着防滑鞋', NULL, '0', 1);
INSERT INTO `exam_option` VALUES (12, 5, 'B', '使用明火照明', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (13, 5, 'C', '保持通道畅通', NULL, '0', 3);
INSERT INTO `exam_option` VALUES (14, 5, 'D', '佩戴安全帽', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (15, 6, 'A', '正确', NULL, '0', 1);
INSERT INTO `exam_option` VALUES (16, 6, 'B', '错误', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (17, 7, 'A', '按颜色分类', NULL, '0', 1);
INSERT INTO `exam_option` VALUES (18, 7, 'B', '按价值重要性分类', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (19, 7, 'C', '按体积大小分类', NULL, '0', 3);
INSERT INTO `exam_option` VALUES (20, 7, 'D', '按入库时间分类', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (21, 8, 'A', '合理规划仓库布局', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (22, 8, 'B', '优化库存管理', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (23, 8, 'C', '提高作业效率', NULL, '1', 3);
INSERT INTO `exam_option` VALUES (24, 8, 'D', '随意堆放货物', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (25, 9, 'A', '功能、特点、价格', NULL, '0', 1);
INSERT INTO `exam_option` VALUES (26, 9, 'B', '生产厂家地址', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (27, 9, 'C', '功能、特点、价格、适用人群', NULL, '1', 3);
INSERT INTO `exam_option` VALUES (28, 9, 'D', '仅了解价格', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (29, 11, 'A', '主动问候、微笑服务', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (30, 11, 'B', '等待客户主动询问', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (31, 11, 'C', '低头玩手机', NULL, '0', 3);
INSERT INTO `exam_option` VALUES (32, 11, 'D', '大声喧哗', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (33, 12, 'A', '正确', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (34, 12, 'B', '错误', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (35, 13, 'A', 'Features（特性）', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (36, 13, 'B', 'Functions（功能）', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (37, 13, 'C', 'Features（功能）', NULL, '0', 3);
INSERT INTO `exam_option` VALUES (38, 13, 'D', 'Future（未来）', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (39, 14, 'A', '产品特性', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (40, 14, 'B', '产品优势', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (41, 14, 'C', '客户利益', NULL, '1', 3);
INSERT INTO `exam_option` VALUES (42, 14, 'D', '竞争对手缺点', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (43, 15, 'A', '产品、价格、渠道、促销', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (44, 15, 'B', '产品、人员、价格、促销', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (45, 15, 'C', '价格、渠道、促销、服务', NULL, '0', 3);
INSERT INTO `exam_option` VALUES (46, 15, 'D', '产品、渠道、促销、广告', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (47, 16, 'A', '正确', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (48, 16, 'B', '错误', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (49, 17, 'A', '吸引注意', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (50, 17, 'B', '清晰传达', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (51, 17, 'C', '激发行动', NULL, '1', 3);
INSERT INTO `exam_option` VALUES (52, 17, 'D', '夸大其词', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (53, 19, 'A', '每次点击成本', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (54, 19, 'B', '每次转化成本', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (55, 19, 'C', '每千次展示成本', NULL, '0', 3);
INSERT INTO `exam_option` VALUES (56, 19, 'D', '每次注册成本', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (57, 20, 'A', '点击率（CTR）', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (58, 20, 'B', '转化率（CVR）', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (59, 20, 'C', '成本（CPA/CPC）', NULL, '1', 3);
INSERT INTO `exam_option` VALUES (60, 20, 'D', '竞争对手情况', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (69, 2, 'A', '订单接收', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (70, 2, 'B', '货物分拣', NULL, '1', 2);
INSERT INTO `exam_option` VALUES (71, 2, 'C', '打包发货', NULL, '1', 3);
INSERT INTO `exam_option` VALUES (72, 2, 'D', '客户签收', NULL, '0', 4);
INSERT INTO `exam_option` VALUES (73, 1, 'A', '接收订单', NULL, '1', 1);
INSERT INTO `exam_option` VALUES (74, 1, 'B', '货物分拣', NULL, '0', 2);
INSERT INTO `exam_option` VALUES (75, 1, 'C', '打包发货', NULL, '0', 3);
INSERT INTO `exam_option` VALUES (76, 1, 'D', '物流跟踪', NULL, '0', 4);

-- ----------------------------
-- Table structure for exam_paper
-- ----------------------------
DROP TABLE IF EXISTS `exam_paper`;
CREATE TABLE `exam_paper`  (
  `paper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '考试ID',
  `position_id` bigint NULL DEFAULT NULL COMMENT '岗位ID',
  `level_id` bigint NULL DEFAULT NULL COMMENT '等级ID',
  `paper_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '考试名称',
  `paper_desc` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '考试描述',
  `category_id` bigint NULL DEFAULT NULL COMMENT '所属分类ID（已废弃，请使用position_id和level_id）',
  `access_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '访问权限：1-公开，2-密码',
  `access_password` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '访问密码',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `duration` int NOT NULL COMMENT '考试时长（分钟）',
  `total_score` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '总分',
  `pass_score` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '及格分数',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态：0-未开始，1-进行中，2-已结束，3-已停用',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`paper_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE,
  INDEX `idx_position_id`(`position_id` ASC) USING BTREE,
  INDEX `idx_level_id`(`level_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '考试表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_paper
-- ----------------------------
INSERT INTO `exam_paper` VALUES (1, 1, 1, '测试', NULL, NULL, '1', NULL, '2026-01-13 00:00:00', '2026-01-15 00:00:00', 60, 29.00, 0.00, '1', 'kaoguan', '2026-01-13 20:14:34', 'kaoguan', '2026-01-13 20:55:06', NULL);
INSERT INTO `exam_paper` VALUES (2, 1, 2, '测试考试', NULL, NULL, '2', '123456', '2026-01-13 00:00:00', '2026-01-14 00:00:00', 60, 58.00, 0.00, '1', 'kaoguan', '2026-01-13 22:00:06', '', '2026-01-13 22:00:15', NULL);

-- ----------------------------
-- Table structure for exam_paper_question
-- ----------------------------
DROP TABLE IF EXISTS `exam_paper_question`;
CREATE TABLE `exam_paper_question`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `paper_id` bigint NOT NULL COMMENT '考试ID',
  `question_id` bigint NOT NULL COMMENT '试题ID',
  `score` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '该题分值',
  `order_num` int NULL DEFAULT 0 COMMENT '题目顺序',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_paper_id`(`paper_id` ASC) USING BTREE,
  INDEX `idx_question_id`(`question_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 41 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '考试题目关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_paper_question
-- ----------------------------
INSERT INTO `exam_paper_question` VALUES (11, 1, 1, 2.00, 1);
INSERT INTO `exam_paper_question` VALUES (12, 1, 2, 3.00, 2);
INSERT INTO `exam_paper_question` VALUES (13, 1, 3, 2.00, 3);
INSERT INTO `exam_paper_question` VALUES (14, 1, 4, 5.00, 4);
INSERT INTO `exam_paper_question` VALUES (15, 1, 5, 2.00, 5);
INSERT INTO `exam_paper_question` VALUES (16, 1, 6, 2.00, 6);
INSERT INTO `exam_paper_question` VALUES (17, 1, 7, 3.00, 7);
INSERT INTO `exam_paper_question` VALUES (18, 1, 8, 3.00, 8);
INSERT INTO `exam_paper_question` VALUES (19, 1, 9, 2.00, 9);
INSERT INTO `exam_paper_question` VALUES (20, 1, 10, 5.00, 10);
INSERT INTO `exam_paper_question` VALUES (21, 2, 1, 2.00, 1);
INSERT INTO `exam_paper_question` VALUES (22, 2, 2, 3.00, 2);
INSERT INTO `exam_paper_question` VALUES (23, 2, 3, 2.00, 3);
INSERT INTO `exam_paper_question` VALUES (24, 2, 4, 5.00, 4);
INSERT INTO `exam_paper_question` VALUES (25, 2, 5, 2.00, 5);
INSERT INTO `exam_paper_question` VALUES (26, 2, 6, 2.00, 6);
INSERT INTO `exam_paper_question` VALUES (27, 2, 7, 3.00, 7);
INSERT INTO `exam_paper_question` VALUES (28, 2, 8, 3.00, 8);
INSERT INTO `exam_paper_question` VALUES (29, 2, 9, 2.00, 9);
INSERT INTO `exam_paper_question` VALUES (30, 2, 10, 5.00, 10);
INSERT INTO `exam_paper_question` VALUES (31, 2, 11, 2.00, 11);
INSERT INTO `exam_paper_question` VALUES (32, 2, 12, 2.00, 12);
INSERT INTO `exam_paper_question` VALUES (33, 2, 13, 3.00, 13);
INSERT INTO `exam_paper_question` VALUES (34, 2, 14, 3.00, 14);
INSERT INTO `exam_paper_question` VALUES (35, 2, 15, 2.00, 15);
INSERT INTO `exam_paper_question` VALUES (36, 2, 16, 2.00, 16);
INSERT INTO `exam_paper_question` VALUES (37, 2, 17, 3.00, 17);
INSERT INTO `exam_paper_question` VALUES (38, 2, 18, 5.00, 18);
INSERT INTO `exam_paper_question` VALUES (39, 2, 19, 3.00, 19);
INSERT INTO `exam_paper_question` VALUES (40, 2, 20, 4.00, 20);

-- ----------------------------
-- Table structure for exam_position
-- ----------------------------
DROP TABLE IF EXISTS `exam_position`;
CREATE TABLE `exam_position`  (
  `position_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `position_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`position_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_position
-- ----------------------------
INSERT INTO `exam_position` VALUES (1, '物流', 1, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '物流岗位');
INSERT INTO `exam_position` VALUES (2, '专卖', 2, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '专卖岗位');
INSERT INTO `exam_position` VALUES (3, '营销', 3, '0', 'admin', '2026-01-13 08:36:53', '', NULL, '营销岗位');

-- ----------------------------
-- Table structure for exam_question
-- ----------------------------
DROP TABLE IF EXISTS `exam_question`;
CREATE TABLE `exam_question`  (
  `question_id` bigint NOT NULL AUTO_INCREMENT COMMENT '试题ID',
  `question_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题型：1-单选，2-多选，3-判断，4-简答题',
  `question_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '题目标题',
  `question_images` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '题目配图（JSON数组，支持多图）',
  `category_id` bigint NOT NULL COMMENT '所属分类ID',
  `chapter_id` bigint NULL DEFAULT NULL COMMENT '所属章节ID',
  `difficulty` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '难度：1-简单，2-中等，3-困难',
  `score` decimal(5, 2) NULL DEFAULT 0.00 COMMENT '分值',
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '正确答案（单选/判断：选项ID，多选：选项ID数组JSON，简答：参考答案）',
  `analysis` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '解析',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  `level_id` bigint NULL DEFAULT NULL,
  `position_id` bigint NULL DEFAULT NULL,
  PRIMARY KEY (`question_id`) USING BTREE,
  INDEX `idx_category_id`(`category_id` ASC) USING BTREE,
  INDEX `idx_chapter_id`(`chapter_id` ASC) USING BTREE,
  INDEX `idx_question_type`(`question_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 21 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '试题表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_question
-- ----------------------------
INSERT INTO `exam_question` VALUES (1, '1', '物流基础流程中，订单处理的第一步是什么？', '[\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\"]', 4, 1, '1', 2.00, '1', '订单处理的第一步是接收订单信息，确认订单的完整性和准确性。', '0', 'admin', '2026-01-13 15:57:57', 'kaoguan', '2026-01-13 20:06:12', NULL, 1, 1);
INSERT INTO `exam_question` VALUES (2, '2', '物流基础流程包括以下哪些环节？（多选）', NULL, 4, 1, '2', 3.00, '5,6,7', '物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。', '0', 'admin', '2026-01-13 15:57:57', 'kaoguan', '2026-01-13 20:05:49', NULL, 4, 2);
INSERT INTO `exam_question` VALUES (3, '3', '物流流程中，订单接收后可以直接发货，无需检查库存。', NULL, 4, 1, '1', 2.00, '10', '订单接收后需要先检查库存，确认货物是否充足，然后才能进行后续流程。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 1, 1);
INSERT INTO `exam_question` VALUES (4, '4', '简述物流基础流程的主要步骤。', NULL, 4, 1, '2', 5.00, '物流基础流程主要包括：1.订单接收和确认；2.库存检查；3.货物分拣；4.打包包装；5.发货配送；6.物流跟踪；7.客户签收。', '这是一个开放性问题，需要考生理解完整的物流流程。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 1, 1);
INSERT INTO `exam_question` VALUES (5, '1', '物流作业中，以下哪种做法不符合安全规范？', NULL, 4, 2, '2', 2.00, '12', '在仓库内使用明火是严重违反安全规范的行为，可能导致火灾。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 1, 1);
INSERT INTO `exam_question` VALUES (6, '3', '易燃易爆物品可以与普通货物混装运输。', NULL, 4, 2, '1', 2.00, '16', '易燃易爆物品必须单独运输，严禁与普通货物混装，以确保运输安全。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 1, 1);
INSERT INTO `exam_question` VALUES (7, '1', '仓储优化中，ABC分类法的核心思想是什么？', NULL, 5, 3, '2', 3.00, '18', 'ABC分类法是根据物品的价值和重要性进行分类，重点管理高价值的A类物品。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 2, 1);
INSERT INTO `exam_question` VALUES (8, '2', '仓储优化策略包括哪些方法？（多选）', NULL, 5, 3, '2', 3.00, '21,22,23', '仓储优化包括合理布局、库存管理、作业流程优化等多个方面。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 2, 1);
INSERT INTO `exam_question` VALUES (9, '1', '专卖店员工需要了解产品的哪些方面？', NULL, 4, 7, '1', 2.00, '27', '专卖店员工需要全面了解产品的功能、特点、价格和适用人群等各个方面。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 4, 2);
INSERT INTO `exam_question` VALUES (10, '4', '请简要说明专卖店员工应如何向客户介绍产品。', NULL, 4, 7, '2', 5.00, '应了解客户需求，突出产品核心卖点，结合实际使用场景，耐心解答客户疑问，提供专业的购买建议。', '考查员工的产品介绍能力和客户服务意识。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 4, 2);
INSERT INTO `exam_question` VALUES (11, '1', '专卖店服务礼仪中，接待客户时的正确做法是？', NULL, 4, 8, '1', 2.00, '29', '主动问候、微笑服务是基本的服务礼仪，能够给客户留下良好印象。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 4, 2);
INSERT INTO `exam_question` VALUES (12, '3', '客户离店时，员工应该主动道别。', NULL, 4, 8, '1', 2.00, '33', '客户离店时应礼貌道别，展现良好的服务形象。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 4, 2);
INSERT INTO `exam_question` VALUES (13, '1', '销售话术中，FAB法则中的F指的是？', NULL, 5, 9, '2', 3.00, '35', 'FAB法则中，F代表Features（特性），A代表Advantages（优势），B代表Benefits（利益）。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 5, 2);
INSERT INTO `exam_question` VALUES (14, '2', '有效的销售话术应包含哪些要素？（多选）', NULL, 5, 9, '2', 3.00, '39,40,41', '有效销售话术需要突出产品特性、优势，以及给客户带来的实际利益。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 5, 2);
INSERT INTO `exam_question` VALUES (15, '1', '市场营销的4P理论包括哪些要素？', NULL, 4, 13, '1', 2.00, '43', '4P理论包括Product（产品）、Price（价格）、Place（渠道）、Promotion（促销）。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 7, 3);
INSERT INTO `exam_question` VALUES (16, '3', '目标市场是指企业决定进入的细分市场。', NULL, 4, 13, '1', 2.00, '47', '目标市场是企业通过市场细分后，选择进入的特定细分市场。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 7, 3);
INSERT INTO `exam_question` VALUES (17, '1', '好的营销文案应具备哪些特点？', NULL, 4, 14, '2', 3.00, '49,50,51', '好的营销文案需要吸引注意、清晰传达信息、激发行动，并且真实可信。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 7, 3);
INSERT INTO `exam_question` VALUES (18, '4', '请简述撰写营销文案的基本流程。', NULL, 4, 14, '2', 5.00, '基本流程包括：1.明确目标受众；2.分析产品卖点；3.确定核心信息；4.选择表达方式；5.撰写初稿；6.修改优化；7.测试反馈。', '考查文案撰写的基本方法和流程。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 7, 3);
INSERT INTO `exam_question` VALUES (19, '1', '广告投放中，CPC指的是？', NULL, 5, 15, '2', 3.00, '53', 'CPC（Cost Per Click）指每次点击成本，是广告投放中常用的计费方式。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 8, 3);
INSERT INTO `exam_question` VALUES (20, '2', '广告投放优化需要关注哪些指标？（多选）', NULL, 5, 15, '3', 4.00, '57,58,59', '广告投放优化需要全面关注展示量、点击率、转化率、成本等多个核心指标。', '0', 'admin', '2026-01-13 15:57:57', '', NULL, NULL, 8, 3);

-- ----------------------------
-- Table structure for exam_record
-- ----------------------------
DROP TABLE IF EXISTS `exam_record`;
CREATE TABLE `exam_record`  (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `paper_id` bigint NOT NULL COMMENT '考试ID',
  `user_id` bigint NOT NULL COMMENT '考生ID',
  `start_time` datetime NULL DEFAULT NULL COMMENT '开始答题时间',
  `submit_time` datetime NULL DEFAULT NULL COMMENT '提交时间',
  `duration` int NULL DEFAULT 0 COMMENT '实际用时（分钟）',
  `total_score` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '总分',
  `theory_score` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '理论题得分（自动判分）',
  `skill_score` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '技能题得分（管理员批阅）',
  `final_score` decimal(10, 2) NULL DEFAULT 0.00 COMMENT '最终得分',
  `is_passed` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否及格（0否 1是）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态：0-未开始，1-答题中，2-已提交，3-已批阅',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`) USING BTREE,
  INDEX `idx_paper_id`(`paper_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_status`(`status` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '考试记录表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_record
-- ----------------------------
INSERT INTO `exam_record` VALUES (7, 1, 100, '2026-01-13 21:54:44', '2026-01-13 21:55:07', 0, 29.00, 5.00, 0.00, 0.00, '0', '2', '2026-01-13 21:54:44', '2026-01-13 21:55:07');
INSERT INTO `exam_record` VALUES (8, 2, 100, '2026-01-13 22:00:50', '2026-01-13 22:01:43', 0, 58.00, 6.00, 0.00, 0.00, '0', '2', '2026-01-13 22:00:49', '2026-01-13 22:01:43');

-- ----------------------------
-- Table structure for exam_wrong_question
-- ----------------------------
DROP TABLE IF EXISTS `exam_wrong_question`;
CREATE TABLE `exam_wrong_question`  (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `question_id` bigint NOT NULL COMMENT '试题ID',
  `wrong_answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL COMMENT '错误答案',
  `wrong_count` int NULL DEFAULT 1 COMMENT '错误次数',
  `last_wrong_time` datetime NULL DEFAULT NULL COMMENT '最后错误时间',
  `is_mastered` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '是否已掌握（0否 1是）',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_user_question`(`user_id` ASC, `question_id` ASC) USING BTREE,
  INDEX `idx_user_id`(`user_id` ASC) USING BTREE,
  INDEX `idx_question_id`(`question_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 16 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '错题集表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of exam_wrong_question
-- ----------------------------
INSERT INTO `exam_wrong_question` VALUES (1, 100, 1, '73', 5, '2026-01-13 22:01:43', '0', '2026-01-13 21:40:09', '2026-01-13 22:01:43');
INSERT INTO `exam_wrong_question` VALUES (2, 100, 2, '[\"69\",\"70\"]', 4, '2026-01-13 22:01:43', '0', '2026-01-13 21:50:49', '2026-01-13 22:01:43');
INSERT INTO `exam_wrong_question` VALUES (3, 100, 3, '1', 4, '2026-01-13 22:01:43', '0', '2026-01-13 21:50:49', '2026-01-13 22:01:43');
INSERT INTO `exam_wrong_question` VALUES (4, 100, 6, '1', 4, '2026-01-13 22:01:43', '0', '2026-01-13 21:50:49', '2026-01-13 22:01:43');
INSERT INTO `exam_wrong_question` VALUES (5, 100, 8, '[\"21\",\"22\"]', 4, '2026-01-13 22:01:43', '0', '2026-01-13 21:50:49', '2026-01-13 22:01:43');
INSERT INTO `exam_wrong_question` VALUES (6, 100, 9, '26', 4, '2026-01-13 22:01:43', '0', '2026-01-13 21:50:49', '2026-01-13 22:01:43');
INSERT INTO `exam_wrong_question` VALUES (7, 100, 5, '11', 2, '2026-01-13 22:01:43', '0', '2026-01-13 21:52:43', '2026-01-13 22:01:43');
INSERT INTO `exam_wrong_question` VALUES (8, 100, 11, '30', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);
INSERT INTO `exam_wrong_question` VALUES (9, 100, 14, '[\"39\",\"40\"]', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);
INSERT INTO `exam_wrong_question` VALUES (10, 100, 20, '[\"57\",\"58\"]', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);
INSERT INTO `exam_wrong_question` VALUES (11, 100, 12, '1', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);
INSERT INTO `exam_wrong_question` VALUES (12, 100, 13, '36', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);
INSERT INTO `exam_wrong_question` VALUES (13, 100, 15, '44', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);
INSERT INTO `exam_wrong_question` VALUES (14, 100, 16, '1', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);
INSERT INTO `exam_wrong_question` VALUES (15, 100, 17, '49', 1, '2026-01-13 22:01:43', '0', '2026-01-13 22:01:43', NULL);

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table`  (
  `table_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table
-- ----------------------------

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column`  (
  `column_id` bigint NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint NULL DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `sort` int NULL DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '代码生成业务表字段' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config`  (
  `config_id` int NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '参数配置表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_config
-- ----------------------------
INSERT INTO `sys_config` VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'false', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2026-01-12 21:43:16', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept`  (
  `dept_id` bigint NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 200 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '部门表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
INSERT INTO `sys_dept` VALUES (100, 0, '0', '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);
INSERT INTO `sys_dept` VALUES (109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', '2026-01-12 21:43:15', '', NULL);

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data`  (
  `dict_code` bigint NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int NULL DEFAULT 0 COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典数据表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
INSERT INTO `sys_dict_data` VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '性别男');
INSERT INTO `sys_dict_data` VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '性别女');
INSERT INTO `sys_dict_data` VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '通知');
INSERT INTO `sys_dict_data` VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '公告');
INSERT INTO `sys_dict_data` VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '停用状态');

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type`  (
  `dict_id` bigint NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`) USING BTREE,
  UNIQUE INDEX `dict_type`(`dict_type` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '字典类型表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
INSERT INTO `sys_dict_type` VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '登录状态列表');

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job`  (
  `job_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`, `job_name`, `job_group`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job
-- ----------------------------
INSERT INTO `sys_job` VALUES (1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams', '0/10 * * * * ?', '3', '1', '1', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_job` VALUES (2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')', '0/15 * * * * ?', '3', '1', '1', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_job` VALUES (3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', '2026-01-12 21:43:16', '', NULL, '');

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log`  (
  `job_log_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '异常信息',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '定时任务调度日志表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor`  (
  `info_id` bigint NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '提示消息',
  `login_time` datetime NULL DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  INDEX `idx_sys_logininfor_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_logininfor_lt`(`login_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 137 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '系统访问记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------
INSERT INTO `sys_logininfor` VALUES (100, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2026-01-12 21:57:20');
INSERT INTO `sys_logininfor` VALUES (101, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-12 21:57:28');
INSERT INTO `sys_logininfor` VALUES (102, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 08:42:46');
INSERT INTO `sys_logininfor` VALUES (103, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 08:55:13');
INSERT INTO `sys_logininfor` VALUES (104, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2026-01-13 08:55:21');
INSERT INTO `sys_logininfor` VALUES (105, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2026-01-13 08:55:51');
INSERT INTO `sys_logininfor` VALUES (106, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 08:56:05');
INSERT INTO `sys_logininfor` VALUES (107, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 09:03:07');
INSERT INTO `sys_logininfor` VALUES (108, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 09:03:16');
INSERT INTO `sys_logininfor` VALUES (109, 'admin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 09:04:51');
INSERT INTO `sys_logininfor` VALUES (110, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 09:04:59');
INSERT INTO `sys_logininfor` VALUES (111, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 09:07:44');
INSERT INTO `sys_logininfor` VALUES (112, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 09:07:50');
INSERT INTO `sys_logininfor` VALUES (113, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 09:09:51');
INSERT INTO `sys_logininfor` VALUES (114, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 09:09:53');
INSERT INTO `sys_logininfor` VALUES (115, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 09:16:23');
INSERT INTO `sys_logininfor` VALUES (116, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 09:16:29');
INSERT INTO `sys_logininfor` VALUES (117, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '1', '用户不存在/密码错误', '2026-01-13 14:53:43');
INSERT INTO `sys_logininfor` VALUES (118, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 14:53:52');
INSERT INTO `sys_logininfor` VALUES (119, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 16:38:51');
INSERT INTO `sys_logininfor` VALUES (120, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 20:02:32');
INSERT INTO `sys_logininfor` VALUES (121, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 20:19:55');
INSERT INTO `sys_logininfor` VALUES (122, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 20:20:04');
INSERT INTO `sys_logininfor` VALUES (123, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 20:53:56');
INSERT INTO `sys_logininfor` VALUES (124, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 20:54:06');
INSERT INTO `sys_logininfor` VALUES (125, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 20:55:13');
INSERT INTO `sys_logininfor` VALUES (126, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 20:55:22');
INSERT INTO `sys_logininfor` VALUES (127, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 21:19:41');
INSERT INTO `sys_logininfor` VALUES (128, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 21:19:50');
INSERT INTO `sys_logininfor` VALUES (129, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 21:20:01');
INSERT INTO `sys_logininfor` VALUES (130, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 21:20:08');
INSERT INTO `sys_logininfor` VALUES (131, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 21:56:00');
INSERT INTO `sys_logininfor` VALUES (132, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 21:56:09');
INSERT INTO `sys_logininfor` VALUES (133, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 22:00:26');
INSERT INTO `sys_logininfor` VALUES (134, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 22:00:34');
INSERT INTO `sys_logininfor` VALUES (135, 'xiaoxin', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '退出成功', '2026-01-13 22:05:07');
INSERT INTO `sys_logininfor` VALUES (136, 'kaoguan', '127.0.0.1', '内网IP', 'Chrome 14', 'Windows 10', '0', '登录成功', '2026-01-13 22:05:16');

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu`  (
  `menu_id` bigint NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint NULL DEFAULT 0 COMMENT '父菜单ID',
  `order_num` int NULL DEFAULT 0 COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '路由名称',
  `is_frame` int NULL DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` int NULL DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2133 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '菜单权限表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
INSERT INTO `sys_menu` VALUES (1, '系统管理', 0, 1, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2026-01-12 21:43:16', '', NULL, '系统管理目录');
INSERT INTO `sys_menu` VALUES (2, '系统监控', 0, 2, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2026-01-12 21:43:16', '', NULL, '系统监控目录');
INSERT INTO `sys_menu` VALUES (3, '系统工具', 0, 3, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2026-01-12 21:43:16', '', NULL, '系统工具目录');
INSERT INTO `sys_menu` VALUES (4, '若依官网', 0, 4, 'http://ruoyi.vip', NULL, '', '', 0, 0, 'M', '0', '0', '', 'guide', 'admin', '2026-01-12 21:43:16', '', NULL, '若依官网地址');
INSERT INTO `sys_menu` VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2026-01-12 21:43:16', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2026-01-12 21:43:16', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2026-01-12 21:43:16', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2026-01-12 21:43:16', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2026-01-12 21:43:16', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2026-01-12 21:43:16', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2026-01-12 21:43:16', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2026-01-12 21:43:16', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2026-01-12 21:43:16', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2026-01-12 21:43:16', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2026-01-12 21:43:16', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2026-01-12 21:43:16', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2026-01-12 21:43:16', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2026-01-12 21:43:16', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2026-01-12 21:43:16', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2026-01-12 21:43:16', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2026-01-12 21:43:16', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2026-01-12 21:43:16', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2026-01-12 21:43:16', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2026-01-12 21:43:16', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2000, '考试管理', 0, 5, 'exam', NULL, '', '', 1, 0, 'M', '0', '0', '', 'education', 'admin', '2026-01-13 08:37:00', '', NULL, '考试管理目录');
INSERT INTO `sys_menu` VALUES (2001, '题库分类', 2000, 1, 'category', 'exam/category/index', '', '', 1, 0, 'C', '0', '0', 'exam:category:list', 'tree', 'admin', '2026-01-13 08:37:00', '', NULL, '题库分类菜单');
INSERT INTO `sys_menu` VALUES (2002, '题库分类查询', 2001, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:query', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2003, '题库分类新增', 2001, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:add', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2004, '题库分类修改', 2001, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:edit', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2005, '题库分类删除', 2001, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:remove', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2006, '题库分类导出', 2001, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:export', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2010, '章节管理', 2000, 2, 'chapter', 'exam/chapter/index', '', '', 1, 0, 'C', '0', '0', 'exam:chapter:list', 'list', 'admin', '2026-01-13 08:37:00', '', NULL, '章节管理菜单');
INSERT INTO `sys_menu` VALUES (2011, '章节查询', 2010, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:query', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2012, '章节新增', 2010, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:add', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2013, '章节修改', 2010, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:edit', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2014, '章节删除', 2010, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:remove', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2020, '试题管理', 2000, 3, 'question', 'exam/question/index', '', '', 1, 0, 'C', '0', '0', 'exam:question:list', 'edit', 'admin', '2026-01-13 08:37:00', '', NULL, '试题管理菜单');
INSERT INTO `sys_menu` VALUES (2021, '试题查询', 2020, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:query', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2022, '试题新增', 2020, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:add', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2023, '试题修改', 2020, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:edit', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2024, '试题删除', 2020, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:remove', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2025, '试题导出', 2020, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:export', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2026, '试题导入', 2020, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:import', '#', 'admin', '2026-01-13 09:27:22', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2030, '考试管理', 2000, 4, 'paper', 'exam/paper/index', '', '', 1, 0, 'C', '0', '0', 'exam:paper:list', 'documentation', 'admin', '2026-01-13 08:37:00', '', NULL, '考试管理菜单');
INSERT INTO `sys_menu` VALUES (2031, '考试查询', 2030, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:query', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2032, '考试新增', 2030, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:add', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2033, '考试修改', 2030, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:edit', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2034, '考试删除', 2030, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:remove', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2040, '考卷批阅', 2000, 5, 'review', 'exam/review/index', '', '', 1, 0, 'C', '0', '0', 'exam:review:list', 'form', 'admin', '2026-01-13 08:37:00', '', NULL, '考卷批阅菜单');
INSERT INTO `sys_menu` VALUES (2041, '批阅查询', 2040, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:review:query', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2042, '批阅', 2040, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:review:review', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2050, '考试统计', 2000, 6, 'statistics', 'exam/statistics/index', '', '', 1, 0, 'C', '0', '0', 'exam:statistics:list', 'chart', 'admin', '2026-01-13 08:37:00', '', NULL, '考试统计菜单');
INSERT INTO `sys_menu` VALUES (2051, '统计查询', 2050, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:statistics:query', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2100, '在线考试', 0, 6, 'online', NULL, '', '', 1, 0, 'M', '0', '0', '', 'exam', 'admin', '2026-01-13 08:37:00', '', NULL, '在线考试目录');
INSERT INTO `sys_menu` VALUES (2101, '可参加考试', 2100, 1, 'available', 'exam/available/index', '', '', 1, 0, 'C', '0', '0', 'exam:available:list', 'list', 'admin', '2026-01-13 08:37:00', '', NULL, '可参加考试菜单');
INSERT INTO `sys_menu` VALUES (2110, '我的考试记录', 2100, 2, 'record', 'exam/record/index', '', '', 1, 0, 'C', '0', '0', 'exam:record:list', 'documentation', 'admin', '2026-01-13 08:37:00', '', NULL, '我的考试记录菜单');
INSERT INTO `sys_menu` VALUES (2120, '练习模式', 2100, 3, 'practice', 'exam/practice/index', '', '', 1, 0, 'C', '0', '0', 'exam:practice:list', 'edit', 'admin', '2026-01-13 08:37:00', '', NULL, '练习模式菜单');
INSERT INTO `sys_menu` VALUES (2130, '错题集', 2100, 4, 'wrongQuestion', 'exam/wrongQuestion/index', '', '', 1, 0, 'C', '0', '0', 'exam:wrongQuestion:list', 'bug', 'admin', '2026-01-13 08:37:00', '', NULL, '错题集菜单');
INSERT INTO `sys_menu` VALUES (2131, '错题查询', 2130, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:wrongQuestion:query', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');
INSERT INTO `sys_menu` VALUES (2132, '错题删除', 2130, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:wrongQuestion:remove', '#', 'admin', '2026-01-13 08:37:00', '', NULL, '');

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice`  (
  `notice_id` int NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` longblob NULL COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 10 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '通知公告表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
INSERT INTO `sys_notice` VALUES (1, '温馨提醒：2018-07-01 若依新版本发布啦', '2', 0xE696B0E78988E69CACE58685E5AEB9, '0', 'admin', '2026-01-12 21:43:16', '', NULL, '管理员');
INSERT INTO `sys_notice` VALUES (2, '维护通知：2018-07-01 若依系统凌晨维护', '1', 0xE7BBB4E68AA4E58685E5AEB9, '0', 'admin', '2026-01-12 21:43:16', '', NULL, '管理员');

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log`  (
  `oper_id` bigint NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '模块标题',
  `business_type` int NULL DEFAULT 0 COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求方式',
  `operator_type` int NULL DEFAULT 0 COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '返回参数',
  `status` int NULL DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime NULL DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint NULL DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  INDEX `idx_sys_oper_log_bt`(`business_type` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_s`(`status` ASC) USING BTREE,
  INDEX `idx_sys_oper_log_ot`(`oper_time` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 130 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '操作日志记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------
INSERT INTO `sys_oper_log` VALUES (100, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', NULL, 1, 'rawPassword cannot be null', '2026-01-13 08:43:13', 11);
INSERT INTO `sys_oper_log` VALUES (101, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', NULL, 1, 'rawPassword cannot be null', '2026-01-13 08:43:16', 3);
INSERT INTO `sys_oper_log` VALUES (102, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', NULL, 1, 'rawPassword cannot be null', '2026-01-13 08:43:23', 3);
INSERT INTO `sys_oper_log` VALUES (103, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', NULL, 1, 'rawPassword cannot be null', '2026-01-13 08:48:04', 6);
INSERT INTO `sys_oper_log` VALUES (104, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', NULL, 1, 'rawPassword cannot be null', '2026-01-13 08:48:14', 4);
INSERT INTO `sys_oper_log` VALUES (105, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', '{\"msg\":\"用户密码不能为空\",\"code\":500}', 0, NULL, '2026-01-13 08:50:30', 19);
INSERT INTO `sys_oper_log` VALUES (106, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', '{\"msg\":\"用户密码不能为空\",\"code\":500}', 0, NULL, '2026-01-13 08:50:34', 4);
INSERT INTO `sys_oper_log` VALUES (107, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userName\":\"小新\"} ', '{\"msg\":\"用户密码不能为空\",\"code\":500}', 0, NULL, '2026-01-13 08:51:28', 10561);
INSERT INTO `sys_oper_log` VALUES (108, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"xiaoxin\",\"params\":{},\"postIds\":[],\"roleIds\":[4],\"status\":\"0\",\"userId\":100,\"userName\":\"小新\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 08:55:07', 156);
INSERT INTO `sys_oper_log` VALUES (109, '个人信息', 2, 'com.ruoyi.web.controller.system.SysProfileController.updatePwd()', 'PUT', 1, 'xiaoxin', NULL, '/system/user/profile/updatePwd', '127.0.0.1', '内网IP', '{} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 08:56:16', 257);
INSERT INTO `sys_oper_log` VALUES (110, '用户管理', 1, 'com.ruoyi.web.controller.system.SysUserController.add()', 'POST', 1, 'admin', '研发部门', '/system/user', '127.0.0.1', '内网IP', '{\"admin\":false,\"createBy\":\"admin\",\"nickName\":\"kaoguan\",\"params\":{},\"postIds\":[],\"roleIds\":[3],\"status\":\"0\",\"userId\":101,\"userName\":\"kaoguan\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 09:04:47', 115);
INSERT INTO `sys_oper_log` VALUES (111, '个人信息', 2, 'com.ruoyi.web.controller.system.SysProfileController.updatePwd()', 'PUT', 1, 'kaoguan', NULL, '/system/user/profile/updatePwd', '127.0.0.1', '内网IP', '{} ', '{\"msg\":\"新密码不能与旧密码相同\",\"code\":500}', 0, NULL, '2026-01-13 09:24:30', 175);
INSERT INTO `sys_oper_log` VALUES (112, '个人信息', 2, 'com.ruoyi.web.controller.system.SysProfileController.updatePwd()', 'PUT', 1, 'kaoguan', NULL, '/system/user/profile/updatePwd', '127.0.0.1', '内网IP', '{} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 09:24:38', 285);
INSERT INTO `sys_oper_log` VALUES (113, '试题', 5, 'com.ruoyi.web.controller.exam.ExamQuestionController.export()', 'POST', 1, 'kaoguan', NULL, '/exam/question/export', '127.0.0.1', '内网IP', '{\"pageSize\":\"10\",\"pageNum\":\"1\"}', NULL, 0, NULL, '2026-01-13 15:07:05', 384);
INSERT INTO `sys_oper_log` VALUES (114, '试题', 2, 'com.ruoyi.web.controller.exam.ExamQuestionController.edit()', 'PUT', 1, 'kaoguan', NULL, '/exam/question', '127.0.0.1', '内网IP', '{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"categoryId\":4,\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"level\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":1,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":2,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":3,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":4,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"position\":\"物流\",\"questionId\":1,\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 16:04:15', 178);
INSERT INTO `sys_oper_log` VALUES (115, '试题', 2, 'com.ruoyi.web.controller.exam.ExamQuestionController.edit()', 'PUT', 1, 'kaoguan', NULL, '/exam/question', '127.0.0.1', '内网IP', '{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"level\":\"初级\",\"levelId\":1,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":61,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":62,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":63,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":64,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"position\":\"物流\",\"positionId\":1,\"positionName\":\"物流\",\"questionId\":1,\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 16:04:15\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 16:45:00', 49);
INSERT INTO `sys_oper_log` VALUES (116, '试题', 2, 'com.ruoyi.web.controller.exam.ExamQuestionController.edit()', 'PUT', 1, 'kaoguan', NULL, '/exam/question', '127.0.0.1', '内网IP', '{\"analysis\":\"物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。\",\"answer\":\"5,6,7\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"2\",\"level\":\"初级\",\"levelId\":4,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"订单接收\",\"optionId\":5,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"货物分拣\",\"optionId\":6,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"打包发货\",\"optionId\":7,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":2},{\"isCorrect\":\"0\",\"optionContent\":\"客户签收\",\"optionId\":8,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":2}],\"params\":{},\"position\":\"物流\",\"positionId\":2,\"positionName\":\"物流\",\"questionId\":2,\"questionTitle\":\"物流基础流程包括以下哪些环节？（多选）\",\"questionType\":\"2\",\"score\":3,\"status\":\"0\",\"updateBy\":\"kaoguan\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:05:49', 198);
INSERT INTO `sys_oper_log` VALUES (117, '试题', 2, 'com.ruoyi.web.controller.exam.ExamQuestionController.edit()', 'PUT', 1, 'kaoguan', NULL, '/exam/question', '127.0.0.1', '内网IP', '{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"level\":\"初级\",\"levelId\":1,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":65,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":66,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":67,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":68,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"position\":\"物流\",\"positionId\":1,\"positionName\":\"物流\",\"questionId\":1,\"questionImages\":\"[\\\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\\\"]\",\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 16:45:00\"} ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:06:12', 23);
INSERT INTO `sys_oper_log` VALUES (118, '考试', 1, 'com.ruoyi.web.controller.exam.ExamPaperController.add()', 'POST', 1, 'kaoguan', NULL, '/exam/paper', '127.0.0.1', '内网IP', '{\"accessType\":\"1\",\"createBy\":\"kaoguan\",\"duration\":60,\"level\":\"初级\",\"paperName\":\"测试\",\"params\":{},\"position\":\"物流\",\"questionList\":[{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"levelId\":1,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":73,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":74,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":75,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":76,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"positionId\":1,\"positionName\":\"物流\",\"questionId\":1,\"questionImages\":\"[\\\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\\\"]\",\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:06:12\"},{\"analysis\":\"物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。\",\"answer\":\"5,6,7\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"2\",\"levelId\":4,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"订单接收\",\"optionId\":69,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"货物分拣\",\"optionId\":70,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"打包发货\",\"optionId\":71,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":2},{\"isCorrect\":\"0\",\"optionContent\":\"客户签收\",\"optionId\":72,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":2}],\"params\":{},\"positionId\":2,\"positionName\":\"专卖\",\"questionId\":2,\"questionTitle\":\"物流基础流程包括以下哪些环节？（多选）\",\"questionType\":\"2\",\"score\":3,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:05:49\"},{\"analysis\":\"订单接收后需要先检查库存，确认货物是否充足，然后才能进行后续流程。\",\"answer\":\"10\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"levelId\":1', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'category_id\' doesn\'t have a default value\r\n### The error may exist in file [D:\\desk\\在线考试\\RuoYi-Vue-master\\ruoyi-system\\target\\classes\\mapper\\system\\ExamPaperMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.ExamPaperMapper.insertExamPaper-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into exam_paper          ( paper_name,                                                    access_type,                                                    duration,             total_score,                          status,             create_by,                          create_time )           values ( ?,                                                    ?,                                                    ?,             ?,                          ?,             ?,                          sysdate() )\r\n### Cause: java.sql.SQLException: Field \'category_id\' doesn\'t have a default value\n; Field \'category_id\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'category_id\' doesn\'t have a default value', '2026-01-13 20:12:12', 101);
INSERT INTO `sys_oper_log` VALUES (119, '考试', 1, 'com.ruoyi.web.controller.exam.ExamPaperController.add()', 'POST', 1, 'kaoguan', NULL, '/exam/paper', '127.0.0.1', '内网IP', '{\"accessType\":\"1\",\"createBy\":\"kaoguan\",\"duration\":60,\"level\":\"初级\",\"paperName\":\"测试\",\"params\":{},\"position\":\"物流\",\"questionList\":[{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"levelId\":1,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":73,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":74,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":75,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":76,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"positionId\":1,\"positionName\":\"物流\",\"questionId\":1,\"questionImages\":\"[\\\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\\\"]\",\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:06:12\"},{\"analysis\":\"物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。\",\"answer\":\"5,6,7\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"2\",\"levelId\":4,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"订单接收\",\"optionId\":69,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"货物分拣\",\"optionId\":70,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"打包发货\",\"optionId\":71,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":2},{\"isCorrect\":\"0\",\"optionContent\":\"客户签收\",\"optionId\":72,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":2}],\"params\":{},\"positionId\":2,\"positionName\":\"专卖\",\"questionId\":2,\"questionTitle\":\"物流基础流程包括以下哪些环节？（多选）\",\"questionType\":\"2\",\"score\":3,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:05:49\"},{\"analysis\":\"订单接收后需要先检查库存，确认货物是否充足，然后才能进行后续流程。\",\"answer\":\"10\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"levelId\":1', NULL, 1, '\r\n### Error updating database.  Cause: java.sql.SQLException: Field \'start_time\' doesn\'t have a default value\r\n### The error may exist in file [D:\\desk\\在线考试\\RuoYi-Vue-master\\ruoyi-system\\target\\classes\\mapper\\system\\ExamPaperMapper.xml]\r\n### The error may involve com.ruoyi.system.mapper.ExamPaperMapper.insertExamPaper-Inline\r\n### The error occurred while setting parameters\r\n### SQL: insert into exam_paper          ( paper_name,                                                    access_type,                                                    duration,             total_score,                          status,             create_by,                          create_time )           values ( ?,                                                    ?,                                                    ?,             ?,                          ?,             ?,                          sysdate() )\r\n### Cause: java.sql.SQLException: Field \'start_time\' doesn\'t have a default value\n; Field \'start_time\' doesn\'t have a default value; nested exception is java.sql.SQLException: Field \'start_time\' doesn\'t have a default value', '2026-01-13 20:14:14', 10);
INSERT INTO `sys_oper_log` VALUES (120, '考试', 1, 'com.ruoyi.web.controller.exam.ExamPaperController.add()', 'POST', 1, 'kaoguan', NULL, '/exam/paper', '127.0.0.1', '内网IP', '{\"accessType\":\"1\",\"createBy\":\"kaoguan\",\"duration\":60,\"endTime\":\"2026-01-15 00:00:00\",\"level\":\"初级\",\"paperId\":1,\"paperName\":\"测试\",\"params\":{},\"position\":\"物流\",\"questionList\":[{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"levelId\":1,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":73,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":74,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":75,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":76,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"positionId\":1,\"positionName\":\"物流\",\"questionId\":1,\"questionImages\":\"[\\\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\\\"]\",\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:06:12\"},{\"analysis\":\"物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。\",\"answer\":\"5,6,7\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"2\",\"levelId\":4,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"订单接收\",\"optionId\":69,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"货物分拣\",\"optionId\":70,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"打包发货\",\"optionId\":71,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":2},{\"isCorrect\":\"0\",\"optionContent\":\"客户签收\",\"optionId\":72,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":2}],\"params\":{},\"positionId\":2,\"positionName\":\"专卖\",\"questionId\":2,\"questionTitle\":\"物流基础流程包括以下哪些环节？（多选）\",\"questionType\":\"2\",\"score\":3,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:05:49\"},{\"analysis\":\"订单接收后需要先检查库存，确认货物是否充足，然后才能进行后续流程。\",\"answer\":\"10\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:14:34', 51);
INSERT INTO `sys_oper_log` VALUES (121, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.publish()', 'POST', 1, 'kaoguan', NULL, '/exam/paper/publish/1', '127.0.0.1', '内网IP', '1 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:17:13', 33);
INSERT INTO `sys_oper_log` VALUES (122, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.publish()', 'POST', 1, 'kaoguan', NULL, '/exam/paper/publish/1', '127.0.0.1', '内网IP', '1 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:17:36', 27);
INSERT INTO `sys_oper_log` VALUES (123, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.unpublish()', 'POST', 1, 'kaoguan', NULL, '/exam/paper/unpublish/1', '127.0.0.1', '内网IP', '1 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:19:50', 36);
INSERT INTO `sys_oper_log` VALUES (124, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.publish()', 'POST', 1, 'kaoguan', NULL, '/exam/paper/publish/1', '127.0.0.1', '内网IP', '1 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:19:52', 29);
INSERT INTO `sys_oper_log` VALUES (125, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.unpublish()', 'POST', 1, 'kaoguan', NULL, '/exam/paper/unpublish/1', '127.0.0.1', '内网IP', '1 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:54:13', 17);
INSERT INTO `sys_oper_log` VALUES (126, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.edit()', 'PUT', 1, 'kaoguan', NULL, '/exam/paper', '127.0.0.1', '内网IP', '{\"accessType\":\"1\",\"createBy\":\"kaoguan\",\"createTime\":\"2026-01-13 20:14:34\",\"duration\":60,\"endTime\":\"2026-01-15 00:00:00\",\"levelId\":1,\"paperId\":1,\"paperName\":\"测试\",\"params\":{},\"passScore\":0,\"positionId\":1,\"questionList\":[{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"level\":\"初级\",\"levelId\":1,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":73,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":74,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":75,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":76,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"position\":\"物流\",\"positionId\":1,\"positionName\":\"物流\",\"questionId\":1,\"questionImageList\":[\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\"],\"questionImages\":\"[\\\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\\\"]\",\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:06:12\"},{\"analysis\":\"物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。\",\"answer\":\"5,6,7\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"2\",\"level\":\"初级\",\"levelId\":4,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"订单接收\",\"optionId\":69,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"货物分拣\",\"optionId\":70,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"打包发货\",\"optionId\":71,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":2},{\"isCorrect\":\"0\",\"optionContent\":\"客户签收\",\"optionId\":72,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":2}],\"params\":{},\"position\":\"专卖\",\"positionId\":2,\"positionName\":\"专卖\",\"questionId\":2,\"questionTitle\":\"物流', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:54:42', 71);
INSERT INTO `sys_oper_log` VALUES (127, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.publish()', 'POST', 1, 'kaoguan', NULL, '/exam/paper/publish/1', '127.0.0.1', '内网IP', '1 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 20:55:06', 13);
INSERT INTO `sys_oper_log` VALUES (128, '考试', 1, 'com.ruoyi.web.controller.exam.ExamPaperController.add()', 'POST', 1, 'kaoguan', NULL, '/exam/paper', '127.0.0.1', '内网IP', '{\"accessPassword\":\"123456\",\"accessType\":\"2\",\"createBy\":\"kaoguan\",\"duration\":60,\"endTime\":\"2026-01-14 00:00:00\",\"levelId\":2,\"paperId\":2,\"paperName\":\"测试考试\",\"params\":{},\"positionId\":1,\"questionList\":[{\"analysis\":\"订单处理的第一步是接收订单信息，确认订单的完整性和准确性。\",\"answer\":\"1\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"1\",\"levelId\":1,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"接收订单\",\"optionId\":73,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"货物分拣\",\"optionId\":74,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"打包发货\",\"optionId\":75,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":1},{\"isCorrect\":\"0\",\"optionContent\":\"物流跟踪\",\"optionId\":76,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":1}],\"params\":{},\"positionId\":1,\"positionName\":\"物流\",\"questionId\":1,\"questionImages\":\"[\\\"http://localhost:8080/profile/upload/2026/01/13/83490275168a4061ef0d171f73c8327_20260113200606A001.jpg\\\"]\",\"questionTitle\":\"物流基础流程中，订单处理的第一步是什么？\",\"questionType\":\"1\",\"score\":2,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:06:12\"},{\"analysis\":\"物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。\",\"answer\":\"5,6,7\",\"chapterId\":1,\"createBy\":\"admin\",\"createTime\":\"2026-01-13 15:57:57\",\"difficulty\":\"2\",\"levelId\":4,\"levelName\":\"初级\",\"optionList\":[{\"isCorrect\":\"1\",\"optionContent\":\"订单接收\",\"optionId\":69,\"optionLabel\":\"A\",\"orderNum\":1,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"货物分拣\",\"optionId\":70,\"optionLabel\":\"B\",\"orderNum\":2,\"questionId\":2},{\"isCorrect\":\"1\",\"optionContent\":\"打包发货\",\"optionId\":71,\"optionLabel\":\"C\",\"orderNum\":3,\"questionId\":2},{\"isCorrect\":\"0\",\"optionContent\":\"客户签收\",\"optionId\":72,\"optionLabel\":\"D\",\"orderNum\":4,\"questionId\":2}],\"params\":{},\"positionId\":2,\"positionName\":\"专卖\",\"questionId\":2,\"questionTitle\":\"物流基础流程包括以下哪些环节？（多选）\",\"questionType\":\"2\",\"score\":3,\"status\":\"0\",\"updateBy\":\"kaoguan\",\"updateTime\":\"2026-01-13 20:05:49\"},{\"analysis\":\"订单接收后需要先检查库存，确认货物是否充足，然后才能进行后续流程。\",\"answer\":\"10\",\"chapterId\":1,\"createBy\":\"', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 22:00:06', 51);
INSERT INTO `sys_oper_log` VALUES (129, '考试', 2, 'com.ruoyi.web.controller.exam.ExamPaperController.publish()', 'POST', 1, 'kaoguan', NULL, '/exam/paper/publish/2', '127.0.0.1', '内网IP', '2 ', '{\"msg\":\"操作成功\",\"code\":200}', 0, NULL, '2026-01-13 22:00:15', 21);

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post`  (
  `post_id` bigint NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '岗位信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_post
-- ----------------------------
INSERT INTO `sys_post` VALUES (1, 'ceo', '董事长', 1, '0', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_post` VALUES (2, 'se', '项目经理', 2, '0', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_post` VALUES (3, 'hr', '人力资源', 3, '0', 'admin', '2026-01-12 21:43:16', '', NULL, '');
INSERT INTO `sys_post` VALUES (4, 'user', '普通员工', 4, '0', 'admin', '2026-01-12 21:43:16', '', NULL, '');

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role`  (
  `role_id` bigint NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) NULL DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 100 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role
-- ----------------------------
INSERT INTO `sys_role` VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '超级管理员');
INSERT INTO `sys_role` VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2026-01-12 21:43:16', '', NULL, '普通角色');
INSERT INTO `sys_role` VALUES (3, '考试管理员', 'exam_admin', 3, '1', 1, 1, '0', '0', 'admin', '2026-01-13 08:40:01', '', NULL, '考试管理员，负责题库、试题、考试的管理和批阅');
INSERT INTO `sys_role` VALUES (4, '考生', 'student', 4, '2', 1, 1, '0', '0', 'admin', '2026-01-13 08:40:01', '', NULL, '考生角色，可以参加考试和练习');

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `dept_id` bigint NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`, `dept_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和部门关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
INSERT INTO `sys_role_dept` VALUES (2, 100);
INSERT INTO `sys_role_dept` VALUES (2, 101);
INSERT INTO `sys_role_dept` VALUES (2, 105);

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu`  (
  `role_id` bigint NOT NULL COMMENT '角色ID',
  `menu_id` bigint NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`, `menu_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '角色和菜单关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
INSERT INTO `sys_role_menu` VALUES (1, 2000);
INSERT INTO `sys_role_menu` VALUES (1, 2001);
INSERT INTO `sys_role_menu` VALUES (1, 2002);
INSERT INTO `sys_role_menu` VALUES (1, 2003);
INSERT INTO `sys_role_menu` VALUES (1, 2004);
INSERT INTO `sys_role_menu` VALUES (1, 2005);
INSERT INTO `sys_role_menu` VALUES (1, 2006);
INSERT INTO `sys_role_menu` VALUES (1, 2010);
INSERT INTO `sys_role_menu` VALUES (1, 2011);
INSERT INTO `sys_role_menu` VALUES (1, 2012);
INSERT INTO `sys_role_menu` VALUES (1, 2013);
INSERT INTO `sys_role_menu` VALUES (1, 2014);
INSERT INTO `sys_role_menu` VALUES (1, 2020);
INSERT INTO `sys_role_menu` VALUES (1, 2021);
INSERT INTO `sys_role_menu` VALUES (1, 2022);
INSERT INTO `sys_role_menu` VALUES (1, 2023);
INSERT INTO `sys_role_menu` VALUES (1, 2024);
INSERT INTO `sys_role_menu` VALUES (1, 2025);
INSERT INTO `sys_role_menu` VALUES (1, 2026);
INSERT INTO `sys_role_menu` VALUES (1, 2030);
INSERT INTO `sys_role_menu` VALUES (1, 2031);
INSERT INTO `sys_role_menu` VALUES (1, 2032);
INSERT INTO `sys_role_menu` VALUES (1, 2033);
INSERT INTO `sys_role_menu` VALUES (1, 2034);
INSERT INTO `sys_role_menu` VALUES (1, 2040);
INSERT INTO `sys_role_menu` VALUES (1, 2041);
INSERT INTO `sys_role_menu` VALUES (1, 2042);
INSERT INTO `sys_role_menu` VALUES (1, 2050);
INSERT INTO `sys_role_menu` VALUES (1, 2051);
INSERT INTO `sys_role_menu` VALUES (1, 2100);
INSERT INTO `sys_role_menu` VALUES (1, 2101);
INSERT INTO `sys_role_menu` VALUES (1, 2110);
INSERT INTO `sys_role_menu` VALUES (1, 2120);
INSERT INTO `sys_role_menu` VALUES (1, 2130);
INSERT INTO `sys_role_menu` VALUES (1, 2131);
INSERT INTO `sys_role_menu` VALUES (1, 2132);
INSERT INTO `sys_role_menu` VALUES (2, 1);
INSERT INTO `sys_role_menu` VALUES (2, 2);
INSERT INTO `sys_role_menu` VALUES (2, 3);
INSERT INTO `sys_role_menu` VALUES (2, 4);
INSERT INTO `sys_role_menu` VALUES (2, 100);
INSERT INTO `sys_role_menu` VALUES (2, 101);
INSERT INTO `sys_role_menu` VALUES (2, 102);
INSERT INTO `sys_role_menu` VALUES (2, 103);
INSERT INTO `sys_role_menu` VALUES (2, 104);
INSERT INTO `sys_role_menu` VALUES (2, 105);
INSERT INTO `sys_role_menu` VALUES (2, 106);
INSERT INTO `sys_role_menu` VALUES (2, 107);
INSERT INTO `sys_role_menu` VALUES (2, 108);
INSERT INTO `sys_role_menu` VALUES (2, 109);
INSERT INTO `sys_role_menu` VALUES (2, 110);
INSERT INTO `sys_role_menu` VALUES (2, 111);
INSERT INTO `sys_role_menu` VALUES (2, 112);
INSERT INTO `sys_role_menu` VALUES (2, 113);
INSERT INTO `sys_role_menu` VALUES (2, 114);
INSERT INTO `sys_role_menu` VALUES (2, 115);
INSERT INTO `sys_role_menu` VALUES (2, 116);
INSERT INTO `sys_role_menu` VALUES (2, 117);
INSERT INTO `sys_role_menu` VALUES (2, 500);
INSERT INTO `sys_role_menu` VALUES (2, 501);
INSERT INTO `sys_role_menu` VALUES (2, 1000);
INSERT INTO `sys_role_menu` VALUES (2, 1001);
INSERT INTO `sys_role_menu` VALUES (2, 1002);
INSERT INTO `sys_role_menu` VALUES (2, 1003);
INSERT INTO `sys_role_menu` VALUES (2, 1004);
INSERT INTO `sys_role_menu` VALUES (2, 1005);
INSERT INTO `sys_role_menu` VALUES (2, 1006);
INSERT INTO `sys_role_menu` VALUES (2, 1007);
INSERT INTO `sys_role_menu` VALUES (2, 1008);
INSERT INTO `sys_role_menu` VALUES (2, 1009);
INSERT INTO `sys_role_menu` VALUES (2, 1010);
INSERT INTO `sys_role_menu` VALUES (2, 1011);
INSERT INTO `sys_role_menu` VALUES (2, 1012);
INSERT INTO `sys_role_menu` VALUES (2, 1013);
INSERT INTO `sys_role_menu` VALUES (2, 1014);
INSERT INTO `sys_role_menu` VALUES (2, 1015);
INSERT INTO `sys_role_menu` VALUES (2, 1016);
INSERT INTO `sys_role_menu` VALUES (2, 1017);
INSERT INTO `sys_role_menu` VALUES (2, 1018);
INSERT INTO `sys_role_menu` VALUES (2, 1019);
INSERT INTO `sys_role_menu` VALUES (2, 1020);
INSERT INTO `sys_role_menu` VALUES (2, 1021);
INSERT INTO `sys_role_menu` VALUES (2, 1022);
INSERT INTO `sys_role_menu` VALUES (2, 1023);
INSERT INTO `sys_role_menu` VALUES (2, 1024);
INSERT INTO `sys_role_menu` VALUES (2, 1025);
INSERT INTO `sys_role_menu` VALUES (2, 1026);
INSERT INTO `sys_role_menu` VALUES (2, 1027);
INSERT INTO `sys_role_menu` VALUES (2, 1028);
INSERT INTO `sys_role_menu` VALUES (2, 1029);
INSERT INTO `sys_role_menu` VALUES (2, 1030);
INSERT INTO `sys_role_menu` VALUES (2, 1031);
INSERT INTO `sys_role_menu` VALUES (2, 1032);
INSERT INTO `sys_role_menu` VALUES (2, 1033);
INSERT INTO `sys_role_menu` VALUES (2, 1034);
INSERT INTO `sys_role_menu` VALUES (2, 1035);
INSERT INTO `sys_role_menu` VALUES (2, 1036);
INSERT INTO `sys_role_menu` VALUES (2, 1037);
INSERT INTO `sys_role_menu` VALUES (2, 1038);
INSERT INTO `sys_role_menu` VALUES (2, 1039);
INSERT INTO `sys_role_menu` VALUES (2, 1040);
INSERT INTO `sys_role_menu` VALUES (2, 1041);
INSERT INTO `sys_role_menu` VALUES (2, 1042);
INSERT INTO `sys_role_menu` VALUES (2, 1043);
INSERT INTO `sys_role_menu` VALUES (2, 1044);
INSERT INTO `sys_role_menu` VALUES (2, 1045);
INSERT INTO `sys_role_menu` VALUES (2, 1046);
INSERT INTO `sys_role_menu` VALUES (2, 1047);
INSERT INTO `sys_role_menu` VALUES (2, 1048);
INSERT INTO `sys_role_menu` VALUES (2, 1049);
INSERT INTO `sys_role_menu` VALUES (2, 1050);
INSERT INTO `sys_role_menu` VALUES (2, 1051);
INSERT INTO `sys_role_menu` VALUES (2, 1052);
INSERT INTO `sys_role_menu` VALUES (2, 1053);
INSERT INTO `sys_role_menu` VALUES (2, 1054);
INSERT INTO `sys_role_menu` VALUES (2, 1055);
INSERT INTO `sys_role_menu` VALUES (2, 1056);
INSERT INTO `sys_role_menu` VALUES (2, 1057);
INSERT INTO `sys_role_menu` VALUES (2, 1058);
INSERT INTO `sys_role_menu` VALUES (2, 1059);
INSERT INTO `sys_role_menu` VALUES (2, 1060);
INSERT INTO `sys_role_menu` VALUES (3, 100);
INSERT INTO `sys_role_menu` VALUES (3, 2000);
INSERT INTO `sys_role_menu` VALUES (3, 2001);
INSERT INTO `sys_role_menu` VALUES (3, 2002);
INSERT INTO `sys_role_menu` VALUES (3, 2003);
INSERT INTO `sys_role_menu` VALUES (3, 2004);
INSERT INTO `sys_role_menu` VALUES (3, 2005);
INSERT INTO `sys_role_menu` VALUES (3, 2006);
INSERT INTO `sys_role_menu` VALUES (3, 2010);
INSERT INTO `sys_role_menu` VALUES (3, 2011);
INSERT INTO `sys_role_menu` VALUES (3, 2012);
INSERT INTO `sys_role_menu` VALUES (3, 2013);
INSERT INTO `sys_role_menu` VALUES (3, 2014);
INSERT INTO `sys_role_menu` VALUES (3, 2020);
INSERT INTO `sys_role_menu` VALUES (3, 2021);
INSERT INTO `sys_role_menu` VALUES (3, 2022);
INSERT INTO `sys_role_menu` VALUES (3, 2023);
INSERT INTO `sys_role_menu` VALUES (3, 2024);
INSERT INTO `sys_role_menu` VALUES (3, 2025);
INSERT INTO `sys_role_menu` VALUES (3, 2026);
INSERT INTO `sys_role_menu` VALUES (3, 2030);
INSERT INTO `sys_role_menu` VALUES (3, 2031);
INSERT INTO `sys_role_menu` VALUES (3, 2032);
INSERT INTO `sys_role_menu` VALUES (3, 2033);
INSERT INTO `sys_role_menu` VALUES (3, 2034);
INSERT INTO `sys_role_menu` VALUES (3, 2040);
INSERT INTO `sys_role_menu` VALUES (3, 2041);
INSERT INTO `sys_role_menu` VALUES (3, 2042);
INSERT INTO `sys_role_menu` VALUES (3, 2050);
INSERT INTO `sys_role_menu` VALUES (3, 2051);
INSERT INTO `sys_role_menu` VALUES (4, 2100);
INSERT INTO `sys_role_menu` VALUES (4, 2101);
INSERT INTO `sys_role_menu` VALUES (4, 2110);
INSERT INTO `sys_role_menu` VALUES (4, 2120);
INSERT INTO `sys_role_menu` VALUES (4, 2130);
INSERT INTO `sys_role_menu` VALUES (4, 2131);
INSERT INTO `sys_role_menu` VALUES (4, 2132);

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user`  (
  `user_id` bigint NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint NULL DEFAULT NULL COMMENT '部门ID',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime NULL DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime NULL DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '创建者',
  `create_time` datetime NULL DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT '' COMMENT '更新者',
  `update_time` datetime NULL DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 102 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户信息表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user
-- ----------------------------
INSERT INTO `sys_user` VALUES (1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-01-13 09:03:16', '2026-01-12 21:43:15', 'admin', '2026-01-12 21:43:15', '', NULL, '管理员');
INSERT INTO `sys_user` VALUES (2, 105, 'ry', '若依', '00', 'ry@qq.com', '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-01-12 21:43:15', '2026-01-12 21:43:15', 'admin', '2026-01-12 21:43:15', '', NULL, '测试员');
INSERT INTO `sys_user` VALUES (100, NULL, 'xiaoxin', 'xiaoxin', '00', '', '', '0', '', '$2a$10$xRCRX78Z6f5uEhU1fXjyIeyKX.kjNh4FeVVYyfE4C4/Y/vWPXR0YO', '0', '0', '127.0.0.1', '2026-01-13 22:00:34', '2026-01-13 08:56:16', 'admin', '2026-01-13 08:55:07', '', '2026-01-13 08:56:16', NULL);
INSERT INTO `sys_user` VALUES (101, NULL, 'kaoguan', 'kaoguan', '00', '', '', '0', '', '$2a$10$8WU4zwZ52eiGjbYrmxJPr.t48F43Onmtew6k/Tw0VpgWeMyhblJfi', '0', '0', '127.0.0.1', '2026-01-13 22:05:16', '2026-01-13 09:24:38', 'admin', '2026-01-13 09:04:47', '', '2026-01-13 09:24:38', NULL);

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `post_id` bigint NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`, `post_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户与岗位关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
INSERT INTO `sys_user_post` VALUES (1, 1);
INSERT INTO `sys_user_post` VALUES (2, 2);

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role`  (
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `role_id` bigint NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`, `role_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci COMMENT = '用户和角色关联表' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
INSERT INTO `sys_user_role` VALUES (1, 1);
INSERT INTO `sys_user_role` VALUES (2, 2);
INSERT INTO `sys_user_role` VALUES (100, 4);
INSERT INTO `sys_user_role` VALUES (101, 3);

SET FOREIGN_KEY_CHECKS = 1;
