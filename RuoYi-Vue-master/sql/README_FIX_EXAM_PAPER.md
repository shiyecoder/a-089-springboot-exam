# 修复 exam_paper 表 category_id 字段问题

## 问题描述

新增考试时出现错误：
```
Field 'category_id' doesn't have a default value
```

这是因为数据库表 `exam_paper` 中还存在 `category_id` 字段（必填），但代码已经改为使用 `position_id` 和 `level_id`。

## 解决方案

执行 `fix_exam_paper_category_id.sql` 脚本来修复表结构。

## 执行步骤

### 1. 备份数据（重要！）

```sql
-- 备份 exam_paper 表
CREATE TABLE `exam_paper_backup` AS SELECT * FROM `exam_paper`;
```

### 2. 执行修复脚本

**方法一：如果字段已存在**
- 如果 `position_id` 和 `level_id` 字段已经存在，第一步会报错，可以忽略
- 直接执行第二步（数据迁移）和第三步（修改字段属性）

**方法二：如果字段不存在**
- 完整执行整个脚本

### 3. 验证结果

取消注释脚本中的验证查询，检查：
- 是否所有考试都有 `position_id` 和 `level_id`
- 数据是否正确迁移

### 4. 删除旧字段（可选）

确认数据迁移无误后，可以取消注释脚本最后部分的删除语句来删除 `category_id` 字段。

## 注意事项

1. **执行前务必备份数据**
2. 如果第一步报错（字段已存在），可以忽略，继续执行后续步骤
3. 确保 `exam_position` 和 `exam_level` 表中有数据
4. 默认岗位设置为第一个正常状态的岗位
5. `category_id` 值映射规则：
   - 4 → 初级
   - 5 → 中级
   - 6 → 高级

## 快速修复（如果只需要解决新增考试的问题）

如果只是需要快速解决新增考试的问题，可以只执行以下SQL：

```sql
-- 1. 修改 category_id 为允许 NULL
ALTER TABLE `exam_paper` 
  MODIFY COLUMN `category_id` bigint(20) DEFAULT NULL;

-- 2. 添加 position_id 和 level_id（如果不存在）
ALTER TABLE `exam_paper` 
  ADD COLUMN `position_id` bigint(20) DEFAULT NULL COMMENT '岗位ID' AFTER `paper_id`,
  ADD COLUMN `level_id` bigint(20) DEFAULT NULL COMMENT '等级ID' AFTER `position_id`;

-- 3. 添加索引
ALTER TABLE `exam_paper` 
  ADD KEY `idx_position_id` (`position_id`),
  ADD KEY `idx_level_id` (`level_id`);
```

这样新增考试时就不会报错了，但需要确保前端传递 `position_id` 和 `level_id` 值。

