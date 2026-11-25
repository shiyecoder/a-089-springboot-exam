-- 修复 exam_question 表的 category_id 字段问题
-- 该字段设置为允许为空，并设置默认值为 NULL

-- 修改 category_id 字段允许为空
ALTER TABLE `exam_question` MODIFY COLUMN `category_id` bigint(20) NULL DEFAULT NULL COMMENT '题库分类ID（已废弃，使用position_id和level_id替代）';

-- 如果上面的语句报错，可以尝试以下语句
-- ALTER TABLE `exam_question` ALTER COLUMN `category_id` SET DEFAULT NULL;

-- 或者如果想要删除这个字段（谨慎操作，确保该字段确实不再使用）
-- ALTER TABLE `exam_question` DROP COLUMN `category_id`;

