# 基于SpringBoot+Vue的在线考试

**项目编号** `A-089`  
**技术栈** SpringBoot / Vue

需要源码、SQL 或配套资料，请通过[领取说明](https://github.com/shiyecoder/project-showcase/blob/main/GET-PROJECT.md)里的微信或抖音联系，发送「领取项目 A-089，基于SpringBoot+Vue的在线考试」。具体材料以回复为准。

## 项目简介

为管理员提供考试、公共、用户、题目、角色、Tool等后台管理能力，保证基础数据可维护、业务记录可追溯。

**功能范围覆盖**　五类题型题库、自动与手动组卷、乱序与防作弊记录、在线作答交卷、客观题自动判分、主观题批阅。

后端由 SysLoginController、SysLogininforController 承载，对应前端页面 1 个。

#### 适用角色

- **管理员**　系统最高权限，负责全局监管、用户管理、数据维护、统计分析。
- **普通用户**　注册登录后使用系统的核心业务功能。

#### 核心功能

**系统特点**

- **单端集中**　Vue 管理后台，所有功能在同一入口内完成，交互路径短。
- **角色划分**　admin / user，权限通过用户表的角色字段控制。
- **技术要点**　Token 鉴权、文件上传、分页查询、ECharts 图表。

- **界面采用经典后台三栏结构**　顶部栏（系统名称 + 当前用户 + 退出） + 左侧菜单（按模块折叠） + 右侧内容区（路由视图）。菜单项与路由表一一对应，登录后按角色加载。

- **数据表格**　序号、关键业务字段、状态标签、创建时间、操作列。

展示该模块的核心业务信息，字段与后端返回结构一致。

- **展示列**　用户ID / 部门ID / 用户账号 / 用户昵称 / 用户类型（00系统用户） / 用户邮箱 / 手机号码 / 用户性别（0男 1女 2未知）。

**界面设计原则**

- **布局**　管理端固定侧边栏 + 自适应内容区。小程序单列纵向滚动，底部 tabBar 不超过 5 项。
- **配色**　主色统一，状态用色区分（成功绿 / 警告橙 / 危险红），避免大面积高饱和色。
- **适配**　管理端最小宽度 1280px。小程序适配 iPhone 与主流安卓机型安全区。

其余 230 个接口的路径与处理方法命名规律相同，可在 Controller 目录 中检索。

约定 code=200 表示成功，非 200 时 message 携带可直接展示给用户的错误文案。分页数据统一放在 data.records（或 data.list）+ data.total 中，前端表格组件直接消费。

**安全设计**

- **认证机制**　登录成功后签发 Token，后续请求在请求头携带。服务端拦截器统一校验。
- **越权防护**　查询与修改操作均带当前登录用户 ID 作为条件，防止通过改 URL 参数访问他人数据。

**性能优化**

- **分页查询**　列表接口统一使用分页参数（pageNum / pageSize），数据库层 LIMIT，避免全表返回。
- **索引**　主键与常用查询字段（如 exam_answer、exam_category、exam_chapter）建立索引，41 张表带显式索引定义。
- **静态资源**　图片统一存放于 uploads / static 目录，由服务端直接返回，避免重复读写数据库。
- **连接池**　数据库连接由框架连接池统一管理（HikariCP），避免每次请求新建连接。

#### 系统设计

请求自上而下穿过各层，返回值再自下而上封装。跨域、登录态校验等横切逻辑放在拦截器 / 中间件中统一处理，避免在每个接口里重复编写。

## 界面截图

[![演示视频 00:10](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/01.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/01.jpg)
[![项目界面 2](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/02.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/02.jpg)

[![项目界面 3](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/03.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/03.jpg)
[![项目界面 4](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/04.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/04.jpg)

[![项目界面 5](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/05.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/05.jpg)
[![在线考试首页](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/06.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/06.jpg)

[![考试分类](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/07.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/07.jpg)
[![题库管理](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/08.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/08.jpg)

[![学习数据分析](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/09.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/09.jpg)
[![可参加的考试](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/10.jpg)](https://raw.githubusercontent.com/shiyecoder/project-showcase/2bbd4da5b869526daf01dd79e614c5148ea5bb65/assets/project-details/a-089/10.jpg)

图片来自项目原始截图、演示视频截帧、本地运行截图（演示数据）。

### 演示视频

原项目包含演示视频。联系时发送「领取项目 A-089」，可一并询问对应视频。

[返回项目总目录](https://github.com/shiyecoder/project-showcase)
