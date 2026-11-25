# 技能鉴定在线考试管理系统

## 系统概述

技能鉴定在线考试管理系统是一个多角色在线培训考试系统，系统集成用户管理、角色管理、题库管理、试题管理、考试管理、在线考试等功能。

## 系统角色

- **管理员**：负责题库管理、试题管理、考试管理、考卷批阅、考试统计等
- **考生**：参与在线考试、查看成绩、题库练习、错题集等

## 核心功能模块

### 1. 权限控制
- 基于RuoYi框架的RBAC权限体系
- 角色：管理员、考生
- 权限菜单动态加载

### 2. 在线考试
- 支持最多25人同时考试
- 考试权限设置：公开、密码
- 考试时间设置：开始时间、结束时间、考试时长
- 岗位分类：物流、专卖、营销
- 等级分类：初级、中级、高级
- 题型支持：
  - 理论题：单选、多选、判断
  - 技能题：简答题
- 题目支持多配图
- 选项支持单配图
- 理论题自动判分
- 简答题需要管理员批阅

### 3. 成绩模块
- 考试结果自动核对理论题
- 简答题管理员批阅
- 考生查看考试详情
- 考生查看错题

### 4. 题库模块
- 分岗位、分等级练习
- 理论练习：
  - 顺序练习
  - 随机练习
- 技能训练（简答题）
- 章节练习
- 实时判断正确与否
- 简答题显示正确答案
- 生成错题集

### 5. 题库管理
- 管理员管理题库
- 支持各岗位、各等级题库一键导入（Excel）

### 6. 试题管理
- 支持复杂类型题目
- 题目支持多插图
- 选项答案支持单插图

### 7. 考试管理
- 创建考试
- 设置考试权限
- 设置考试时间
- 添加考试题目
- 考试状态管理

### 8. 考卷批阅
- 理论题自动判分
- 管理员批阅简答题
- 批阅备注

### 9. 考试统计
- 成绩统计看板
- 考生成绩分析
- 考试数据分析

### 10. 用户信息管理
- 用户基本信息管理
- 用户角色分配

## 数据库设计

### 核心表结构

1. **exam_category** - 题库分类表（岗位、等级）
2. **exam_chapter** - 章节表
3. **exam_question** - 试题表
4. **exam_option** - 选项表
5. **exam_paper** - 考试表
6. **exam_paper_question** - 考试题目关联表
7. **exam_record** - 考试记录表
8. **exam_answer** - 考试答案表
9. **exam_wrong_question** - 错题集表

### 数据库初始化

执行SQL脚本：`sql/exam_system.sql`

## 技术架构

### 后端技术栈
- Spring Boot 2.x
- MyBatis
- MySQL
- Spring Security
- JWT

### 前端技术栈
- Vue 2.x
- Element UI
- Axios
- Vue Router
- Vuex

## 项目结构

```
RuoYi-Vue-master/
├── ruoyi-admin/          # 后台管理模块
├── ruoyi-common/         # 公共模块
├── ruoyi-framework/      # 框架核心模块
├── ruoyi-system/         # 系统模块
│   └── src/main/java/com/ruoyi/system/
│       ├── domain/        # 实体类
│       │   ├── ExamCategory.java
│       │   ├── ExamQuestion.java
│       │   ├── ExamOption.java
│       │   ├── ExamPaper.java
│       │   ├── ExamRecord.java
│       │   ├── ExamAnswer.java
│       │   ├── ExamChapter.java
│       │   └── ExamWrongQuestion.java
│       ├── mapper/        # Mapper接口
│       ├── service/       # Service接口和实现
│       └── controller/   # Controller控制器
├── ruoyi-ui/             # 前端模块
│   └── src/
│       ├── views/        # 页面组件
│       ├── api/          # API接口
│       └── router/       # 路由配置
└── sql/                  # SQL脚本
    └── exam_system.sql   # 考试系统数据库表
```

## 开发进度

### 已完成
- ✅ 数据库表结构设计
- ✅ 核心实体类创建
  - ExamCategory（题库分类）
  - ExamQuestion（试题）
  - ExamOption（选项）
  - ExamPaper（考试）
  - ExamRecord（考试记录）
  - ExamAnswer（考试答案）
  - ExamChapter（章节）
  - ExamWrongQuestion（错题集）

### 待完成
- ⏳ Mapper接口和XML文件
- ⏳ Service层实现
- ⏳ Controller层实现
- ⏳ 前端页面开发
- ⏳ 路由配置
- ⏳ 权限配置
- ⏳ Excel导入功能
- ⏳ 在线考试功能
- ⏳ 自动判分功能
- ⏳ 批阅功能
- ⏳ 统计看板

## 使用说明

### 1. 数据库初始化
```sql
-- 执行SQL脚本
source sql/exam_system.sql;
```

### 2. 后端开发
1. 创建Mapper接口和XML文件
2. 创建Service接口和实现类
3. 创建Controller控制器
4. 配置权限菜单

### 3. 前端开发
1. 创建API接口文件
2. 创建页面组件
3. 配置路由
4. 配置菜单权限

## 注意事项

1. **并发处理**：系统需要支持25人同时考试，注意数据库连接池配置和事务处理
2. **性能优化**：考试过程中频繁查询题目和提交答案，需要优化数据库查询
3. **数据安全**：考试过程中防止作弊，需要记录考试日志
4. **文件上传**：题目和选项的图片上传需要配置文件存储路径
5. **Excel导入**：题库导入功能需要处理大量数据，注意内存和性能

## 后续开发建议

1. 先完成基础的CRUD功能（题库分类、章节、试题管理）
2. 然后实现考试管理功能
3. 再实现在线考试核心功能
4. 最后实现统计和批阅功能

## 联系方式

如有问题，请联系开发团队。









