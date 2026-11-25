-- ============================================
-- 修复 exam_paper 表的 category_id 字段问题
-- 将 category_id 迁移为 position_id 和 level_id
-- ============================================

-- ----------------------------
-- 1. 添加 position_id 和 level_id 字段（如果不存在会报错，可以忽略）
-- ----------------------------
-- 如果字段已存在，执行会报错，可以忽略
ALTER TABLE `exam_paper` 
  ADD COLUMN `position_id` bigint(20) DEFAULT NULL COMMENT '岗位ID' AFTER `paper_id`,
  ADD COLUMN `level_id` bigint(20) DEFAULT NULL COMMENT '等级ID' AFTER `position_id`;

-- 添加索引（如果不存在会报错，可以忽略）
ALTER TABLE `exam_paper` 
  ADD KEY `idx_position_id` (`position_id`),
  ADD KEY `idx_level_id` (`level_id`);

-- ----------------------------
-- 2. 迁移现有数据：从 category_id 转换为 position_id 和 level_id
-- 假设 category_id 的值对应等级：4=初级，5=中级，6=高级
-- 默认岗位设置为第一个正常状态的岗位（通常是物流岗位）
-- ----------------------------
-- 先设置默认岗位ID（第一个正常状态的岗位）
SET @default_position_id = (
    SELECT `position_id` 
    FROM `exam_position` 
    WHERE `status` = '0' 
    ORDER BY `order_num` ASC, `position_id` ASC 
    LIMIT 1
);

-- 迁移数据：根据 category_id 设置对应的岗位和等级
UPDATE `exam_paper` p
SET p.`position_id` = COALESCE(@default_position_id, 1),
    p.`level_id` = (
        SELECT l.`level_id` 
        FROM `exam_level` l 
        WHERE l.`position_id` = COALESCE(@default_position_id, 1)
          AND l.`status` = '0'
          AND l.`level_name` = CASE 
              WHEN p.`category_id` = 4 THEN '初级'
              WHEN p.`category_id` = 5 THEN '中级'
              WHEN p.`category_id` = 6 THEN '高级'
              ELSE '初级'
          END
        ORDER BY l.`order_num` ASC, l.`level_id` ASC
        LIMIT 1
    )
WHERE p.`category_id` IS NOT NULL 
  AND (p.`position_id` IS NULL OR p.`level_id` IS NULL);

-- 对于没有 category_id 或 category_id 为 NULL 的记录，设置默认值
UPDATE `exam_paper` p
SET p.`position_id` = COALESCE(@default_position_id, 1),
    p.`level_id` = (
        SELECT l.`level_id` 
        FROM `exam_level` l 
        WHERE l.`position_id` = COALESCE(@default_position_id, 1)
          AND l.`status` = '0'
        ORDER BY l.`order_num` ASC, l.`level_id` ASC
        LIMIT 1
    )
WHERE p.`position_id` IS NULL OR p.`level_id` IS NULL;

-- ----------------------------
-- 3. 修改 category_id 字段为允许 NULL（如果它是 NOT NULL）
-- ----------------------------
-- 如果字段已经是 NULL，执行不会报错
ALTER TABLE `exam_paper` 
  MODIFY COLUMN `category_id` bigint(20) DEFAULT NULL COMMENT '所属分类ID（已废弃，请使用position_id和level_id）';

-- ----------------------------
-- 4. 删除 category_id 字段（可选，建议先备份数据）
-- 如果确定不再需要 category_id，可以取消下面的注释来删除
-- 注意：删除前请确保所有数据都已迁移完成
-- ----------------------------
-- 先删除索引（如果存在）
-- ALTER TABLE `exam_paper` DROP INDEX `idx_category_id`;

-- 删除 category_id 字段（执行前请先备份数据）
-- ALTER TABLE `exam_paper` DROP COLUMN `category_id`;

-- ----------------------------
-- 5. 验证更新结果
-- ----------------------------
-- 查看还有哪些考试的岗位或等级为空
-- SELECT 
--     p.`paper_id`,
--     p.`paper_name`,
--     p.`category_id`,
--     p.`position_id`,
--     p.`level_id`,
--     pos.`position_name`,
--     lev.`level_name`
-- FROM `exam_paper` p
-- LEFT JOIN `exam_position` pos ON p.`position_id` = pos.`position_id`
-- LEFT JOIN `exam_level` lev ON p.`level_id` = lev.`level_id`
-- WHERE p.`position_id` IS NULL OR p.`level_id` IS NULL;

-- 统计更新结果
-- SELECT 
--     COUNT(*) AS total_papers,
--     SUM(CASE WHEN position_id IS NOT NULL AND level_id IS NOT NULL THEN 1 ELSE 0 END) AS updated_papers,
--     SUM(CASE WHEN position_id IS NULL OR level_id IS NULL THEN 1 ELSE 0 END) AS null_papers
-- FROM `exam_paper`;

