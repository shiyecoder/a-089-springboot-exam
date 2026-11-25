-- ----------------------------
-- 技能鉴定在线考试管理系统数据库表结构
-- ----------------------------

-- ----------------------------
-- 1. 题库分类表（岗位、等级）
-- ----------------------------
DROP TABLE IF EXISTS `exam_category`;
CREATE TABLE `exam_category` (
  `category_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `category_name` varchar(50) NOT NULL COMMENT '分类名称',
  `category_type` char(1) NOT NULL COMMENT '分类类型：1-岗位（物流/专卖/营销），2-等级（初级/中级/高级）',
  `parent_id` bigint(20) DEFAULT 0 COMMENT '父分类ID，0表示顶级',
  `order_num` int(4) DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='题库分类表';

-- ----------------------------
-- 2. 章节表（用于章节练习）
-- ----------------------------
DROP TABLE IF EXISTS `exam_chapter`;
CREATE TABLE `exam_chapter` (
  `chapter_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '章节ID',
  `chapter_name` varchar(100) NOT NULL COMMENT '章节名称',
  `category_id` bigint(20) NOT NULL COMMENT '所属分类ID',
  `order_num` int(4) DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`chapter_id`),
  KEY `idx_category_id` (`category_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='章节表';

-- ----------------------------
-- 3. 试题表
-- ----------------------------
DROP TABLE IF EXISTS `exam_question`;
CREATE TABLE `exam_question` (
  `question_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '试题ID',
  `question_type` char(1) NOT NULL COMMENT '题型：1-单选，2-多选，3-判断，4-简答题',
  `question_title` text NOT NULL COMMENT '题目标题',
  `question_images` text COMMENT '题目配图（JSON数组，支持多图）',
  `category_id` bigint(20) NOT NULL COMMENT '所属分类ID',
  `chapter_id` bigint(20) DEFAULT NULL COMMENT '所属章节ID',
  `difficulty` char(1) DEFAULT '1' COMMENT '难度：1-简单，2-中等，3-困难',
  `score` decimal(5,2) DEFAULT 0.00 COMMENT '分值',
  `answer` text COMMENT '正确答案（单选/判断：选项ID，多选：选项ID数组JSON，简答：参考答案）',
  `analysis` text COMMENT '解析',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`question_id`),
  KEY `idx_category_id` (`category_id`),
  KEY `idx_chapter_id` (`chapter_id`),
  KEY `idx_question_type` (`question_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='试题表';

-- ----------------------------
-- 4. 选项表（单选、多选、判断题的选项）
-- ----------------------------
DROP TABLE IF EXISTS `exam_option`;
CREATE TABLE `exam_option` (
  `option_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '选项ID',
  `question_id` bigint(20) NOT NULL COMMENT '试题ID',
  `option_label` varchar(10) NOT NULL COMMENT '选项标签（A/B/C/D等）',
  `option_content` text NOT NULL COMMENT '选项内容',
  `option_image` varchar(500) DEFAULT NULL COMMENT '选项配图（单图）',
  `is_correct` char(1) DEFAULT '0' COMMENT '是否正确答案（0否 1是）',
  `order_num` int(4) DEFAULT 0 COMMENT '显示顺序',
  PRIMARY KEY (`option_id`),
  KEY `idx_question_id` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='选项表';

-- ----------------------------
-- 5. 考试表
-- ----------------------------
DROP TABLE IF EXISTS `exam_paper`;
CREATE TABLE `exam_paper` (
  `paper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '考试ID',
  `paper_name` varchar(100) NOT NULL COMMENT '考试名称',
  `paper_desc` varchar(500) DEFAULT NULL COMMENT '考试描述',
  `category_id` bigint(20) NOT NULL COMMENT '所属分类ID',
  `access_type` char(1) DEFAULT '1' COMMENT '访问权限：1-公开，2-密码',
  `access_password` varchar(50) DEFAULT NULL COMMENT '访问密码',
  `start_time` datetime NOT NULL COMMENT '开始时间',
  `end_time` datetime NOT NULL COMMENT '结束时间',
  `duration` int(11) NOT NULL COMMENT '考试时长（分钟）',
  `total_score` decimal(10,2) DEFAULT 0.00 COMMENT '总分',
  `pass_score` decimal(10,2) DEFAULT 0.00 COMMENT '及格分数',
  `status` char(1) DEFAULT '0' COMMENT '状态：0-未开始，1-进行中，2-已结束，3-已停用',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`paper_id`),
  KEY `idx_category_id` (`category_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试表';

-- ----------------------------
-- 6. 考试题目关联表
-- ----------------------------
DROP TABLE IF EXISTS `exam_paper_question`;
CREATE TABLE `exam_paper_question` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `paper_id` bigint(20) NOT NULL COMMENT '考试ID',
  `question_id` bigint(20) NOT NULL COMMENT '试题ID',
  `score` decimal(5,2) DEFAULT 0.00 COMMENT '该题分值',
  `order_num` int(4) DEFAULT 0 COMMENT '题目顺序',
  PRIMARY KEY (`id`),
  KEY `idx_paper_id` (`paper_id`),
  KEY `idx_question_id` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试题目关联表';

-- ----------------------------
-- 7. 考试记录表（考生参加考试）
-- ----------------------------
DROP TABLE IF EXISTS `exam_record`;
CREATE TABLE `exam_record` (
  `record_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `paper_id` bigint(20) NOT NULL COMMENT '考试ID',
  `user_id` bigint(20) NOT NULL COMMENT '考生ID',
  `start_time` datetime DEFAULT NULL COMMENT '开始答题时间',
  `submit_time` datetime DEFAULT NULL COMMENT '提交时间',
  `duration` int(11) DEFAULT 0 COMMENT '实际用时（分钟）',
  `total_score` decimal(10,2) DEFAULT 0.00 COMMENT '总分',
  `theory_score` decimal(10,2) DEFAULT 0.00 COMMENT '理论题得分（自动判分）',
  `skill_score` decimal(10,2) DEFAULT 0.00 COMMENT '技能题得分（管理员批阅）',
  `final_score` decimal(10,2) DEFAULT 0.00 COMMENT '最终得分',
  `is_passed` char(1) DEFAULT '0' COMMENT '是否及格（0否 1是）',
  `status` char(1) DEFAULT '0' COMMENT '状态：0-未开始，1-答题中，2-已提交，3-已批阅',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`),
  KEY `idx_paper_id` (`paper_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试记录表';

-- ----------------------------
-- 8. 考试答案表（考生答案）
-- ----------------------------
DROP TABLE IF EXISTS `exam_answer`;
CREATE TABLE `exam_answer` (
  `answer_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '答案ID',
  `record_id` bigint(20) NOT NULL COMMENT '考试记录ID',
  `question_id` bigint(20) NOT NULL COMMENT '试题ID',
  `answer_content` text COMMENT '答案内容（理论题：选项ID或选项ID数组JSON，简答题：文本答案）',
  `is_correct` char(1) DEFAULT NULL COMMENT '是否正确（理论题自动判分，简答题NULL）',
  `score` decimal(5,2) DEFAULT 0.00 COMMENT '得分',
  `review_by` varchar(64) DEFAULT NULL COMMENT '批阅人（简答题）',
  `review_time` datetime DEFAULT NULL COMMENT '批阅时间',
  `review_remark` varchar(500) DEFAULT NULL COMMENT '批阅备注',
  PRIMARY KEY (`answer_id`),
  KEY `idx_record_id` (`record_id`),
  KEY `idx_question_id` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='考试答案表';

-- ----------------------------
-- 9. 错题集表
-- ----------------------------
DROP TABLE IF EXISTS `exam_wrong_question`;
CREATE TABLE `exam_wrong_question` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `question_id` bigint(20) NOT NULL COMMENT '试题ID',
  `wrong_answer` text COMMENT '错误答案',
  `wrong_count` int(11) DEFAULT 1 COMMENT '错误次数',
  `last_wrong_time` datetime DEFAULT NULL COMMENT '最后错误时间',
  `is_mastered` char(1) DEFAULT '0' COMMENT '是否已掌握（0否 1是）',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_question` (`user_id`, `question_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_question_id` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='错题集表';

-- ----------------------------
-- 初始化数据：岗位分类
-- ----------------------------
INSERT INTO `exam_category` VALUES (1, '物流', '1', 0, 1, '0', 'admin', NOW(), '', NULL, '物流岗位');
INSERT INTO `exam_category` VALUES (2, '专卖', '1', 0, 2, '0', 'admin', NOW(), '', NULL, '专卖岗位');
INSERT INTO `exam_category` VALUES (3, '营销', '1', 0, 3, '0', 'admin', NOW(), '', NULL, '营销岗位');

-- ----------------------------
-- 初始化数据：等级分类
-- ----------------------------
INSERT INTO `exam_category` VALUES (4, '初级', '2', 0, 1, '0', 'admin', NOW(), '', NULL, '初级等级');
INSERT INTO `exam_category` VALUES (5, '中级', '2', 0, 2, '0', 'admin', NOW(), '', NULL, '中级等级');
INSERT INTO `exam_category` VALUES (6, '高级', '2', 0, 3, '0', 'admin', NOW(), '', NULL, '高级等级');









