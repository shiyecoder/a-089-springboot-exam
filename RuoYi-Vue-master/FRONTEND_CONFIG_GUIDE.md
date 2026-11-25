# 前端配置指南

## 一、路由配置

路由配置已添加到 `src/router/index.js` 文件中，包括：

1. **在线考试路由** (`/exam/online/:paperId`) - 在线考试页面
2. **考试结果路由** (`/exam/result/:recordId`) - 考试结果页面
3. **练习结果路由** (`/exam/practice/result/:practiceId`) - 练习结果页面

这些路由已添加到 `dynamicRoutes` 中，会根据用户权限动态加载。

## 二、菜单配置

### 1. 执行菜单SQL

执行 `sql/exam_menu.sql` 文件，将考试系统的菜单添加到数据库中。

```sql
-- 在MySQL中执行
source sql/exam_menu.sql;
```

或者直接在数据库管理工具中执行该SQL文件。

### 2. 菜单结构

#### 管理端菜单（考试管理）
- **题库分类** (`/exam/category`) - 权限：`exam:category:list`
- **章节管理** (`/exam/chapter`) - 权限：`exam:chapter:list`
- **试题管理** (`/exam/question`) - 权限：`exam:question:list`
- **考试管理** (`/exam/paper`) - 权限：`exam:paper:list`
- **考卷批阅** (`/exam/review`) - 权限：`exam:review:list`
- **考试统计** (`/exam/statistics`) - 权限：`exam:statistics:list`

#### 考生端菜单（在线考试）
- **可参加考试** (`/exam/available`) - 权限：`exam:available:list`
- **我的考试记录** (`/exam/record`) - 权限：`exam:record:list`
- **练习模式** (`/exam/practice`) - 权限：`exam:practice:list`
- **错题集** (`/exam/wrongQuestion`) - 权限：`exam:wrongQuestion:list`

### 3. 分配菜单权限

1. 登录系统管理后台
2. 进入 **系统管理 > 角色管理**
3. 选择需要分配权限的角色（如：管理员、考生）
4. 点击 **修改**，进入权限分配页面
5. 勾选相应的菜单权限
6. 保存

## 三、依赖安装

### 1. ECharts（统计页面需要）

如果使用统计页面，需要安装 ECharts：

```bash
cd ruoyi-ui
npm install echarts --save
```

### 2. 其他依赖

确保已安装所有基础依赖：

```bash
npm install
```

## 四、页面访问路径

### 管理端页面
- 题库分类：`/exam/category`
- 章节管理：`/exam/chapter`
- 试题管理：`/exam/question`
- 考试管理：`/exam/paper`
- 考卷批阅：`/exam/review`
- 考试统计：`/exam/statistics`

### 考生端页面
- 可参加考试：`/exam/available`
- 我的考试记录：`/exam/record`
- 练习模式：`/exam/practice`
- 错题集：`/exam/wrongQuestion`

### 动态路由页面
- 在线考试：`/exam/online/:paperId`（从可参加考试列表进入）
- 考试结果：`/exam/result/:recordId`（从考试记录进入）
- 练习结果：`/exam/practice/result/:practiceId`（从练习模式进入）

## 五、权限标识说明

### 题库分类权限
- `exam:category:query` - 查询
- `exam:category:add` - 新增
- `exam:category:edit` - 修改
- `exam:category:remove` - 删除
- `exam:category:export` - 导出

### 章节权限
- `exam:chapter:query` - 查询
- `exam:chapter:add` - 新增
- `exam:chapter:edit` - 修改
- `exam:chapter:remove` - 删除

### 试题权限
- `exam:question:query` - 查询
- `exam:question:add` - 新增
- `exam:question:edit` - 修改
- `exam:question:remove` - 删除
- `exam:question:export` - 导出

### 考试权限
- `exam:paper:query` - 查询
- `exam:paper:add` - 新增
- `exam:paper:edit` - 修改
- `exam:paper:remove` - 删除

### 批阅权限
- `exam:review:query` - 查询
- `exam:review:review` - 批阅

### 统计权限
- `exam:statistics:query` - 查询

### 错题权限
- `exam:wrongQuestion:query` - 查询
- `exam:wrongQuestion:remove` - 删除

## 六、注意事项

1. **菜单图标**：菜单SQL中使用的图标名称需要在 `src/assets/icons/svg` 目录下存在对应的SVG文件，或者使用Element UI内置的图标名称。

2. **权限控制**：所有页面都使用了 `v-hasPermi` 指令进行权限控制，确保用户只能访问有权限的页面和功能。

3. **路由缓存**：部分页面（如在线考试）可能需要禁用缓存，可以在路由配置中设置 `meta: { noCache: true }`。

4. **文件上传**：试题管理页面中的图片上传功能需要确保后端文件上传接口正常工作。

5. **API接口**：确保所有API接口都已实现并正常工作。

## 七、测试步骤

1. **执行菜单SQL**：在数据库中执行 `sql/exam_menu.sql`
2. **分配权限**：为管理员和考生角色分配相应的菜单权限
3. **启动前端**：`npm run dev`
4. **登录测试**：使用不同角色的账号登录，测试各页面功能
5. **权限测试**：验证权限控制是否正常工作

## 八、常见问题

### 1. 菜单不显示
- 检查是否执行了菜单SQL
- 检查角色是否分配了菜单权限
- 检查菜单状态是否为正常（status='0'）

### 2. 页面404
- 检查路由配置是否正确
- 检查组件路径是否正确
- 检查是否有权限访问

### 3. 权限按钮不显示
- 检查是否分配了相应的按钮权限
- 检查 `v-hasPermi` 指令是否正确使用

### 4. 图表不显示
- 检查是否安装了 ECharts
- 检查图表数据是否正确返回









