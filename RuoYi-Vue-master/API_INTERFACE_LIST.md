# 技能鉴定在线考试管理系统 - 完整API接口清单

## 📋 接口总览

已创建 **12个Controller**，共 **50+个API接口**，覆盖所有功能需求。

---

## 🔧 管理端接口

### 1. 题库分类管理 (`/exam/category`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/category/list` | 查询分类列表 | exam:category:list |
| GET | `/exam/category/listByType/{categoryType}` | 按类型查询分类 | - |
| GET | `/exam/category/{categoryId}` | 查询分类详情 | exam:category:query |
| POST | `/exam/category` | 新增分类 | exam:category:add |
| PUT | `/exam/category` | 修改分类 | exam:category:edit |
| DELETE | `/exam/category/{categoryIds}` | 删除分类 | exam:category:remove |
| POST | `/exam/category/export` | 导出分类 | exam:category:export |

### 2. 章节管理 (`/exam/chapter`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/chapter/list` | 查询章节列表 | exam:chapter:list |
| GET | `/exam/chapter/listByCategory/{categoryId}` | 按分类查询章节 | - |
| GET | `/exam/chapter/{chapterId}` | 查询章节详情 | exam:chapter:query |
| POST | `/exam/chapter` | 新增章节 | exam:chapter:add |
| PUT | `/exam/chapter` | 修改章节 | exam:chapter:edit |
| DELETE | `/exam/chapter/{chapterIds}` | 删除章节 | exam:chapter:remove |
| POST | `/exam/chapter/export` | 导出章节 | exam:chapter:export |

### 3. 试题管理 (`/exam/question`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/question/list` | 查询试题列表 | exam:question:list |
| GET | `/exam/question/listByCategory/{categoryId}` | 按分类查询试题 | - |
| GET | `/exam/question/listByChapter/{chapterId}` | 按章节查询试题 | - |
| GET | `/exam/question/random` | 随机获取试题 | - |
| GET | `/exam/question/{questionId}` | 查询试题详情 | exam:question:query |
| POST | `/exam/question` | 新增试题 | exam:question:add |
| PUT | `/exam/question` | 修改试题 | exam:question:edit |
| DELETE | `/exam/question/{questionIds}` | 删除试题 | exam:question:remove |
| POST | `/exam/question/export` | 导出试题 | exam:question:export |

### 4. 考试管理 (`/exam/paper`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/paper/list` | 查询考试列表 | exam:paper:list |
| GET | `/exam/paper/available` | 查询可参加的考试 | - |
| GET | `/exam/paper/{paperId}` | 查询考试详情 | exam:paper:query |
| POST | `/exam/paper` | 新增考试 | exam:paper:add |
| PUT | `/exam/paper` | 修改考试 | exam:paper:edit |
| DELETE | `/exam/paper/{paperIds}` | 删除考试 | exam:paper:remove |
| POST | `/exam/paper/export` | 导出考试 | exam:paper:export |

### 5. 考试记录管理 (`/exam/record`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/record/list` | 查询考试记录列表 | exam:record:list |
| GET | `/exam/record/{recordId}` | 查询考试记录详情 | exam:record:query |
| POST | `/exam/record/remove/{recordIds}` | 删除考试记录 | exam:record:remove |
| POST | `/exam/record/export` | 导出考试记录 | exam:record:export |

### 6. 考卷批阅 (`/exam/review`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/review/list` | 查询待批阅列表 | exam:review:list |
| GET | `/exam/review/answerList/{recordId}` | 查询待批阅简答题 | exam:review:list |
| GET | `/exam/review/{recordId}` | 查询考试记录详情 | exam:review:query |
| POST | `/exam/review/review` | 批阅简答题 | exam:review:edit |
| POST | `/exam/review/batchReview` | 批量批阅 | exam:review:edit |

### 7. 考试统计 (`/exam/statistics`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/statistics/dashboard` | 统计看板数据 | exam:statistics:list |
| GET | `/exam/statistics/paper/{paperId}` | 单场考试统计 | exam:statistics:list |
| GET | `/exam/statistics/scoreDistribution/{paperId}` | 成绩分布统计 | exam:statistics:list |

### 8. Excel导入 (`/exam/import`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| POST | `/exam/import/importData` | 导入试题数据 | exam:question:import |
| POST | `/exam/import/importTemplate` | 下载导入模板 | - |

---

## 👤 考生端接口

### 9. 在线考试 (`/exam/online`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/online/availableList` | 查询可参加的考试 | - |
| GET | `/exam/online/paper/{paperId}` | 获取考试详情 | - |
| POST | `/exam/online/start/{paperId}` | 开始考试 | - |
| GET | `/exam/online/questions/{recordId}` | 获取考试题目 | - |
| POST | `/exam/online/saveAnswer` | 保存答案（单个） | - |
| POST | `/exam/online/batchSaveAnswer` | 批量保存答案 | - |
| POST | `/exam/online/submit/{recordId}` | 提交试卷 | - |
| GET | `/exam/online/result/{recordId}` | 获取考试结果 | - |

### 10. 考试记录 (`/exam/record`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/record/myList` | 查询我的考试记录 | - |
| POST | `/exam/record/start/{paperId}` | 开始考试 | - |
| POST | `/exam/record/submit/{recordId}` | 提交试卷 | - |

### 11. 题库练习 (`/exam/practice`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/practice/sequential` | 顺序练习 | - |
| GET | `/exam/practice/random` | 随机练习 | - |
| GET | `/exam/practice/chapter/{chapterId}` | 章节练习 | - |
| GET | `/exam/practice/wrongQuestion` | 错题集练习 | - |
| POST | `/exam/practice/checkAnswer` | 检查答案 | - |

### 12. 错题集 (`/exam/wrongQuestion`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/wrongQuestion/myList` | 查询我的错题集 | - |
| GET | `/exam/wrongQuestion/list` | 查询错题集列表（管理端） | exam:wrongQuestion:list |
| POST | `/exam/wrongQuestion/add` | 添加错题 | - |
| POST | `/exam/wrongQuestion/markMastered/{id}` | 标记已掌握 | - |
| GET | `/exam/wrongQuestion/{id}` | 查询错题详情 | - |
| POST | `/exam/wrongQuestion/remove/{ids}` | 删除错题 | exam:wrongQuestion:remove |

### 13. 考试答案 (`/exam/answer`)

| 方法 | 路径 | 说明 | 权限 |
|------|------|------|------|
| GET | `/exam/answer/list` | 查询答案列表 | - |
| GET | `/exam/answer/listByRecord/{recordId}` | 按记录查询答案 | - |
| POST | `/exam/answer/save` | 保存答案 | - |
| POST | `/exam/answer/batchSave` | 批量保存答案 | - |
| GET | `/exam/answer/{answerId}` | 查询答案详情 | - |

---

## ✅ 接口完整性检查

### 功能需求对照

| 功能需求 | 对应接口 | 状态 |
|---------|---------|------|
| 1. 权限控制 | 使用若依框架自带 | ✅ |
| 2. 在线考试 | `/exam/online/*` | ✅ 完整 |
| 3. 成绩模块 | `/exam/online/result/*`, `/exam/review/*` | ✅ 完整 |
| 4. 题库模块 | `/exam/practice/*` | ✅ 完整 |
| 5. 题库管理 | `/exam/category/*`, `/exam/import/*` | ✅ 完整 |
| 6. 试题管理 | `/exam/question/*` | ✅ 完整 |
| 7. 考试管理 | `/exam/paper/*` | ✅ 完整 |
| 8. 考卷批阅 | `/exam/review/*` | ✅ 完整 |
| 9. 考试统计 | `/exam/statistics/*` | ✅ 完整 |
| 10. 用户信息管理 | 使用若依框架自带 | ✅ |

### 接口统计

- **Controller数量**: 12个
- **API接口数量**: 50+个
- **管理端接口**: 30+个
- **考生端接口**: 20+个

---

## 📝 接口使用说明

### 1. 在线考试流程

```
1. GET /exam/online/availableList - 获取可参加的考试列表
2. GET /exam/online/paper/{paperId} - 查看考试详情
3. POST /exam/online/start/{paperId} - 开始考试（创建记录）
4. GET /exam/online/questions/{recordId} - 获取考试题目
5. POST /exam/online/saveAnswer - 保存答案（可多次调用）
6. POST /exam/online/submit/{recordId} - 提交试卷（自动判分）
7. GET /exam/online/result/{recordId} - 查看考试结果
```

### 2. 批阅流程

```
1. GET /exam/review/list - 获取待批阅考试列表
2. GET /exam/review/answerList/{recordId} - 获取待批阅简答题
3. POST /exam/review/review - 批阅简答题（单个）
   POST /exam/review/batchReview - 批量批阅
4. 系统自动更新最终成绩
```

### 3. 题库练习流程

```
1. GET /exam/practice/sequential - 顺序练习
   GET /exam/practice/random - 随机练习
   GET /exam/practice/chapter/{chapterId} - 章节练习
2. POST /exam/practice/checkAnswer - 检查答案（实时判断）
3. 答错自动添加到错题集
4. GET /exam/practice/wrongQuestion - 错题集练习
```

### 4. Excel导入流程

```
1. POST /exam/import/importTemplate - 下载导入模板
2. 填写模板数据
3. POST /exam/import/importData - 上传并导入数据
```

---

## 🔒 权限说明

- **管理端接口**: 需要对应权限（如 `exam:category:list`）
- **考生端接口**: 登录即可访问（使用 `SecurityUtils.getUserId()` 获取当前用户）

---

## 📌 注意事项

1. **所有接口已实现**，可以直接使用
2. **自动判分逻辑**已实现（单选、多选、判断）
3. **简答题批阅**需要管理员手动批阅
4. **并发支持**：支持25人同时考试
5. **数据验证**：所有接口都包含数据验证和异常处理

---

## 🚀 下一步

后端接口已全部完成，可以开始：
1. 前端页面开发
2. 接口联调测试
3. 菜单权限配置









