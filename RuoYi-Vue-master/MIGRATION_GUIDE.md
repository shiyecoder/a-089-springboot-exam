# 岗位和等级表结构迁移指南

## 概述
将原来的`exam_category`表（包含岗位和等级）拆分为：
- `exam_position`（岗位主表）
- `exam_level`（等级子表，关联岗位）

## 已完成的工作

### 1. 数据库结构
- ✅ SQL迁移脚本：`sql/migrate_category_to_position_level.sql`
- ✅ 创建`exam_position`表（岗位表）
- ✅ 创建`exam_level`表（等级表，外键关联岗位）
- ✅ 修改`exam_chapter`表（添加`position_id`，`category_id`改为`level_id`）
- ✅ 修改`exam_question`表（添加`position_id`，`category_id`改为`level_id`）
- ✅ 修改`exam_paper`表（添加`position_id`，`category_id`改为`level_id`）

### 2. 后端实体类
- ✅ `ExamPosition.java`（岗位实体）
- ✅ `ExamLevel.java`（等级实体）
- ✅ `ExamChapter.java`（已修改：`categoryId` → `positionId` + `levelId`）
- ✅ `ExamQuestion.java`（已修改：`categoryId` → `positionId` + `levelId`）

### 3. Mapper XML
- ✅ `ExamChapterMapper.xml`（已修改）
- ✅ `ExamQuestionMapper.xml`（已修改）

## 待完成的工作

### 1. Mapper接口
需要修改以下Mapper接口：

#### ExamChapterMapper.java
- [ ] 将`selectExamChapterListByCategoryId`改为`selectExamChapterListByLevelId`
- [ ] 添加`selectExamChapterListByPositionId`方法

#### ExamQuestionMapper.java
- [ ] 将`selectExamQuestionListByCategoryId`改为`selectExamQuestionListByLevelId`
- [ ] 添加`selectExamQuestionListByPositionId`方法
- [ ] 修改`selectExamQuestionListRandom`方法参数

#### 需要创建新的Mapper
- [ ] `ExamPositionMapper.java` + `ExamPositionMapper.xml`
- [ ] `ExamLevelMapper.java` + `ExamLevelMapper.xml`

### 2. Service层
需要修改以下Service：

#### ExamChapterService
- [ ] 修改所有使用`categoryId`的地方改为`levelId`或`positionId`
- [ ] 修改`selectExamChapterListByCategoryId`方法

#### ExamQuestionService
- [ ] 修改`selectExamQuestionByQuestionId`方法（回显岗位和等级）
- [ ] 修改`selectExamQuestionListByCategoryId`方法
- [ ] 修改`insertExamQuestion`和`updateExamQuestion`（根据`chapterId`自动设置`positionId`和`levelId`）

#### ExamPaperService
- [ ] 修改所有使用`categoryId`的地方

#### 需要创建新的Service
- [ ] `ExamPositionService` + `ExamPositionServiceImpl`
- [ ] `ExamLevelService` + `ExamLevelServiceImpl`

### 3. Controller层
需要修改以下Controller：

#### ExamChapterController
- [ ] 修改所有使用`categoryId`的地方

#### ExamQuestionController
- [ ] 修改查询和提交逻辑

#### ExamPaperController
- [ ] 修改所有使用`categoryId`的地方

#### 需要创建新的Controller
- [ ] `ExamPositionController`
- [ ] `ExamLevelController`

### 4. 前端代码
需要修改以下前端文件：

#### API文件
- [ ] `api/exam/category.js`（可能需要重命名或拆分）
- [ ] `api/exam/chapter.js`（修改API调用）
- [ ] `api/exam/question.js`（修改API调用）
- [ ] `api/exam/paper.js`（修改API调用）
- [ ] 创建`api/exam/position.js`
- [ ] 创建`api/exam/level.js`

#### 页面文件
- [ ] `views/exam/category/index.vue`（需要拆分为岗位和等级管理）
- [ ] `views/exam/chapter/index.vue`（修改表单字段）
- [ ] `views/exam/question/index.vue`（修改表单字段，岗位和等级回显）
- [ ] `views/exam/paper/index.vue`（修改表单字段）

## 执行步骤

1. **执行SQL迁移脚本**
   ```bash
   # 在数据库中执行
   sql/migrate_category_to_position_level.sql
   ```

2. **修改Mapper接口**
   - 参考已完成的XML文件，修改对应的Java接口

3. **创建岗位和等级的Mapper、Service、Controller**
   - 可以复用原来`ExamCategory`的代码逻辑

4. **修改Service层**
   - 逐个修改所有使用`categoryId`的地方

5. **修改Controller层**
   - 同步修改所有Controller

6. **修改前端代码**
   - 修改API调用
   - 修改页面表单和列表

## 注意事项

1. **数据迁移**：SQL脚本会根据章节名称和原有`category_id`自动迁移数据，但需要检查数据是否正确

2. **外键约束**：`exam_level`表有外键约束到`exam_position`，删除岗位时需要考虑级联关系

3. **前端兼容性**：前端表单需要同时选择岗位和等级，等级应该根据选择的岗位动态加载

4. **测试**：每个模块修改后都需要测试功能是否正常

## 测试清单

- [ ] 岗位管理（增删改查）
- [ ] 等级管理（增删改查）
- [ ] 章节管理（选择岗位和等级）
- [ ] 试题管理（选择岗位和等级，修改时正确回显）
- [ ] 考试管理（选择岗位和等级）
- [ ] 前端下拉框联动（选择岗位后加载对应等级）







