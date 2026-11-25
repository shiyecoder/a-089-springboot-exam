-- ============================================
-- 将岗位和等级拆分为主从表结构
-- 岗位（exam_position）为主表
-- 等级（exam_level）为子表，关联岗位ID
-- ============================================

-- ----------------------------
-- 1. 创建岗位表（主表）
-- ----------------------------
DROP TABLE IF EXISTS `exam_position`;
CREATE TABLE `exam_position` (
  `position_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `position_name` varchar(50) NOT NULL COMMENT '岗位名称',
  `order_num` int(4) DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`position_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='岗位表';

-- ----------------------------
-- 2. 创建等级表（子表）
-- ----------------------------
DROP TABLE IF EXISTS `exam_level`;
CREATE TABLE `exam_level` (
  `level_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '等级ID',
  `level_name` varchar(50) NOT NULL COMMENT '等级名称',
  `position_id` bigint(20) NOT NULL COMMENT '所属岗位ID',
  `order_num` int(4) DEFAULT 0 COMMENT '显示顺序',
  `status` char(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`level_id`),
  KEY `idx_position_id` (`position_id`),
  CONSTRAINT `fk_level_position` FOREIGN KEY (`position_id`) REFERENCES `exam_position` (`position_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='等级表';

-- ----------------------------
-- 3. 迁移岗位数据（从exam_category表，category_type='1'）
-- ----------------------------
INSERT INTO `exam_position` (`position_id`, `position_name`, `order_num`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`)
SELECT `category_id`, `category_name`, `order_num`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`
FROM `exam_category`
WHERE `category_type` = '1'
ORDER BY `order_num`;

-- ----------------------------
-- 4. 迁移等级数据：为每个岗位创建对应的等级记录
-- 根据原有数据，每个岗位都有初级、中级、高级三个等级
-- ----------------------------
-- 物流岗位的等级（position_id=1）
INSERT INTO `exam_level` (`level_name`, `position_id`, `order_num`, `status`, `create_by`, `create_time`, `remark`)
VALUES ('初级', 1, 1, '0', 'admin', NOW(), '物流-初级'),
       ('中级', 1, 2, '0', 'admin', NOW(), '物流-中级'),
       ('高级', 1, 3, '0', 'admin', NOW(), '物流-高级');

-- 专卖岗位的等级（position_id=2）
INSERT INTO `exam_level` (`level_name`, `position_id`, `order_num`, `status`, `create_by`, `create_time`, `remark`)
VALUES ('初级', 2, 1, '0', 'admin', NOW(), '专卖-初级'),
       ('中级', 2, 2, '0', 'admin', NOW(), '专卖-中级'),
       ('高级', 2, 3, '0', 'admin', NOW(), '专卖-高级');

-- 营销岗位的等级（position_id=3）
INSERT INTO `exam_level` (`level_name`, `position_id`, `order_num`, `status`, `create_by`, `create_time`, `remark`)
VALUES ('初级', 3, 1, '0', 'admin', NOW(), '营销-初级'),
       ('中级', 3, 2, '0', 'admin', NOW(), '营销-中级'),
       ('高级', 3, 3, '0', 'admin', NOW(), '营销-高级');

-- ----------------------------
-- 5. 修改章节表，添加position_id字段，category_id改为level_id
-- ----------------------------
ALTER TABLE `exam_chapter` 
  ADD COLUMN `position_id` bigint(20) DEFAULT NULL COMMENT '岗位ID' AFTER `chapter_id`,
  ADD COLUMN `level_id` bigint(20) DEFAULT NULL COMMENT '等级ID' AFTER `position_id`,
  ADD KEY `idx_position_id` (`position_id`),
  ADD KEY `idx_level_id` (`level_id`);

-- 迁移章节数据：根据章节名称和category_id（原等级ID）确定岗位和等级
UPDATE `exam_chapter` c
SET c.`position_id` = CASE 
    WHEN c.`chapter_name` LIKE '物流%' THEN 1
    WHEN c.`chapter_name` LIKE '专卖%' THEN 2
    WHEN c.`chapter_name` LIKE '营销%' THEN 3
    ELSE 1
END,
c.`level_id` = (
    SELECT l.`level_id` 
    FROM `exam_level` l 
    WHERE l.`position_id` = CASE 
        WHEN c.`chapter_name` LIKE '物流%' THEN 1
        WHEN c.`chapter_name` LIKE '专卖%' THEN 2
        WHEN c.`chapter_name` LIKE '营销%' THEN 3
        ELSE 1
    END
    AND l.`level_name` = CASE 
        WHEN c.`category_id` = 4 THEN '初级'
        WHEN c.`category_id` = 5 THEN '中级'
        WHEN c.`category_id` = 6 THEN '高级'
        ELSE '初级'
    END
    LIMIT 1
);

-- 删除旧的category_id字段（删除列时索引会自动删除）
ALTER TABLE `exam_chapter` DROP COLUMN `category_id`;

-- 设置level_id为NOT NULL
ALTER TABLE `exam_chapter` MODIFY COLUMN `level_id` bigint(20) NOT NULL COMMENT '等级ID';

-- ----------------------------
-- 6. 修改试题表，添加position_id字段，category_id改为level_id
-- ----------------------------
ALTER TABLE `exam_question` 
  ADD COLUMN `position_id` bigint(20) DEFAULT NULL COMMENT '岗位ID' AFTER `question_id`,
  ADD COLUMN `level_id` bigint(20) DEFAULT NULL COMMENT '等级ID' AFTER `position_id`,
  ADD KEY `idx_position_id` (`position_id`),
  ADD KEY `idx_level_id` (`level_id`);

-- 迁移试题数据：通过章节获取岗位和等级信息
UPDATE `exam_question` q
INNER JOIN `exam_chapter` c ON q.`chapter_id` = c.`chapter_id`
SET q.`position_id` = c.`position_id`,
    q.`level_id` = c.`level_id`
WHERE q.`chapter_id` IS NOT NULL;

-- 对于没有章节的题目，根据category_id（原等级ID）设置默认值（默认为物流岗位）
UPDATE `exam_question` q
SET q.`position_id` = 1,
    q.`level_id` = (
        SELECT l.`level_id` 
        FROM `exam_level` l 
        WHERE l.`position_id` = 1 
        AND l.`level_name` = CASE 
            WHEN q.`category_id` = 4 THEN '初级'
            WHEN q.`category_id` = 5 THEN '中级'
            WHEN q.`category_id` = 6 THEN '高级'
            ELSE '初级'
        END
        LIMIT 1
    )
WHERE q.`position_id` IS NULL;

-- 删除旧的category_id字段（删除列时索引会自动删除）
ALTER TABLE `exam_question` DROP COLUMN `category_id`;

-- 设置level_id为NOT NULL
ALTER TABLE `exam_question` MODIFY COLUMN `level_id` bigint(20) NOT NULL COMMENT '等级ID';

-- ----------------------------
-- 7. 修改考试表（exam_paper），如果有category_id也需要修改
-- ----------------------------
-- 检查exam_paper表是否有category_id字段
-- 如果有，需要修改为position_id和level_id
-- 这里先检查，如果表结构不同可能需要调整
ALTER TABLE `exam_paper` 
  ADD COLUMN `position_id` bigint(20) DEFAULT NULL COMMENT '岗位ID' AFTER `paper_id`,
  ADD COLUMN `level_id` bigint(20) DEFAULT NULL COMMENT '等级ID' AFTER `position_id`,
  ADD KEY `idx_position_id` (`position_id`),
  ADD KEY `idx_level_id` (`level_id`);

-- 迁移考试数据：根据category_id（原等级ID）设置默认值（默认为物流岗位）
UPDATE `exam_paper` p
SET p.`position_id` = 1,
    p.`level_id` = (
        SELECT l.`level_id` 
        FROM `exam_level` l 
        WHERE l.`position_id` = 1 
        AND l.`level_name` = CASE 
            WHEN p.`category_id` = 4 THEN '初级'
            WHEN p.`category_id` = 5 THEN '中级'
            WHEN p.`category_id` = 6 THEN '高级'
            ELSE '初级'
        END
        LIMIT 1
    )
WHERE p.`category_id` IS NOT NULL;

-- 删除旧的category_id字段（删除列时索引会自动删除）
ALTER TABLE `exam_paper` DROP COLUMN `category_id`;

-- ----------------------------
-- 8. 备份原表（可选，建议先备份）
-- ----------------------------
-- CREATE TABLE `exam_category_backup` AS SELECT * FROM `exam_category`;

-- ----------------------------
-- 9. 删除或重命名旧表（可选，迁移完成后执行）
-- ----------------------------
-- DROP TABLE IF EXISTS `exam_category`;
-- 或者重命名：
-- ALTER TABLE `exam_category` RENAME TO `exam_category_old`;

