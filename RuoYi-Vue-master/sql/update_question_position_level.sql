-- ============================================
-- 更新试题表的岗位和等级字段
-- 从章节表（exam_chapter）读取正确的position_id和level_id
-- ============================================

-- ----------------------------
-- 1. 更新有章节的试题：从章节表读取岗位和等级
-- ----------------------------
UPDATE `exam_question` q
INNER JOIN `exam_chapter` c ON q.`chapter_id` = c.`chapter_id`
SET q.`position_id` = c.`position_id`,
    q.`level_id` = c.`level_id`
WHERE q.`chapter_id` IS NOT NULL 
  AND c.`position_id` IS NOT NULL 
  AND c.`level_id` IS NOT NULL
  AND (q.`position_id` IS NULL OR q.`level_id` IS NULL);

-- ----------------------------
-- 2. 更新没有章节或章节没有岗位等级的试题：设置默认值
-- 默认设置为第一个岗位的第一个等级（通常是物流岗位的初级）
-- 注意：使用变量来避免子查询问题
-- ----------------------------
SET @default_position_id = (
    SELECT `position_id` 
    FROM `exam_position` 
    WHERE `status` = '0' 
    ORDER BY `order_num` ASC, `position_id` ASC 
    LIMIT 1
);

SET @default_level_id = (
    SELECT l.`level_id` 
    FROM `exam_level` l
    INNER JOIN `exam_position` p ON l.`position_id` = p.`position_id`
    WHERE p.`status` = '0' 
      AND l.`status` = '0'
      AND l.`position_id` = @default_position_id
    ORDER BY l.`order_num` ASC, l.`level_id` ASC
    LIMIT 1
);

UPDATE `exam_question` q
SET q.`position_id` = @default_position_id,
    q.`level_id` = @default_level_id
WHERE (q.`position_id` IS NULL OR q.`level_id` IS NULL)
  AND (
    -- 没有章节的试题
    q.`chapter_id` IS NULL
    OR 
    -- 章节存在但章节本身没有岗位或等级
    EXISTS (
        SELECT 1 
        FROM `exam_chapter` c 
        WHERE c.`chapter_id` = q.`chapter_id` 
          AND (c.`position_id` IS NULL OR c.`level_id` IS NULL)
    )
  );

-- ----------------------------
-- 3. 验证更新结果：查看还有哪些试题的岗位或等级为空
-- ----------------------------
-- SELECT 
--     q.`question_id`,
--     q.`question_title`,
--     q.`chapter_id`,
--     q.`position_id`,
--     q.`level_id`,
--     c.`chapter_name`,
--     c.`position_id` AS chapter_position_id,
--     c.`level_id` AS chapter_level_id
-- FROM `exam_question` q
-- LEFT JOIN `exam_chapter` c ON q.`chapter_id` = c.`chapter_id`
-- WHERE q.`position_id` IS NULL OR q.`level_id` IS NULL;

-- ----------------------------
-- 4. 统计更新结果
-- ----------------------------
-- SELECT 
--     COUNT(*) AS total_questions,
--     SUM(CASE WHEN position_id IS NOT NULL AND level_id IS NOT NULL THEN 1 ELSE 0 END) AS updated_questions,
--     SUM(CASE WHEN position_id IS NULL OR level_id IS NULL THEN 1 ELSE 0 END) AS null_questions
-- FROM `exam_question`;

