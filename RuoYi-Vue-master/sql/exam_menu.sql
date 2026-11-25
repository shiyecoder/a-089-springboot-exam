-- ----------------------------
-- 考试系统菜单SQL
-- ----------------------------

-- 一级菜单：考试管理（管理端）
insert into sys_menu values('2000', '考试管理', '0', '5', 'exam', null, '', '', 1, 0, 'M', '0', '0', '', 'education', 'admin', sysdate(), '', null, '考试管理目录');

-- 二级菜单：题库分类管理
insert into sys_menu values('2001', '题库分类', '2000', '1', 'category', 'exam/category/index', '', '', 1, 0, 'C', '0', '0', 'exam:category:list', 'tree', 'admin', sysdate(), '', null, '题库分类菜单');
-- 按钮权限
insert into sys_menu values('2002', '题库分类查询', '2001', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:query', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2003', '题库分类新增', '2001', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:add', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2004', '题库分类修改', '2001', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:edit', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2005', '题库分类删除', '2001', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:remove', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2006', '题库分类导出', '2001', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:category:export', '#', 'admin', sysdate(), '', null, '');

-- 二级菜单：章节管理
insert into sys_menu values('2010', '章节管理', '2000', '2', 'chapter', 'exam/chapter/index', '', '', 1, 0, 'C', '0', '0', 'exam:chapter:list', 'list', 'admin', sysdate(), '', null, '章节管理菜单');
-- 按钮权限
insert into sys_menu values('2011', '章节查询', '2010', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:query', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2012', '章节新增', '2010', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:add', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2013', '章节修改', '2010', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:edit', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2014', '章节删除', '2010', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:chapter:remove', '#', 'admin', sysdate(), '', null, '');

-- 二级菜单：试题管理
insert into sys_menu values('2020', '试题管理', '2000', '3', 'question', 'exam/question/index', '', '', 1, 0, 'C', '0', '0', 'exam:question:list', 'edit', 'admin', sysdate(), '', null, '试题管理菜单');
-- 按钮权限
insert into sys_menu values('2021', '试题查询', '2020', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:query', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2022', '试题新增', '2020', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:add', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2023', '试题修改', '2020', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:edit', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2024', '试题删除', '2020', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:remove', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2025', '试题导出', '2020', '5', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:export', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2026', '试题导入', '2020', '6', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:question:import', '#', 'admin', sysdate(), '', null, '');

-- 二级菜单：考试管理
insert into sys_menu values('2030', '考试管理', '2000', '4', 'paper', 'exam/paper/index', '', '', 1, 0, 'C', '0', '0', 'exam:paper:list', 'documentation', 'admin', sysdate(), '', null, '考试管理菜单');
-- 按钮权限
insert into sys_menu values('2031', '考试查询', '2030', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:query', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2032', '考试新增', '2030', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:add', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2033', '考试修改', '2030', '3', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:edit', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2034', '考试删除', '2030', '4', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:paper:remove', '#', 'admin', sysdate(), '', null, '');

-- 二级菜单：考卷批阅
insert into sys_menu values('2040', '考卷批阅', '2000', '5', 'review', 'exam/review/index', '', '', 1, 0, 'C', '0', '0', 'exam:review:list', 'form', 'admin', sysdate(), '', null, '考卷批阅菜单');
-- 按钮权限
insert into sys_menu values('2041', '批阅查询', '2040', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:review:query', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2042', '批阅', '2040', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:review:review', '#', 'admin', sysdate(), '', null, '');

-- 二级菜单：考试统计
insert into sys_menu values('2050', '考试统计', '2000', '6', 'statistics', 'exam/statistics/index', '', '', 1, 0, 'C', '0', '0', 'exam:statistics:list', 'chart', 'admin', sysdate(), '', null, '考试统计菜单');
-- 按钮权限
insert into sys_menu values('2051', '统计查询', '2050', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:statistics:query', '#', 'admin', sysdate(), '', null, '');

-- 一级菜单：在线考试（考生端）
insert into sys_menu values('2100', '在线考试', '0', '6', 'online', null, '', '', 1, 0, 'M', '0', '0', '', 'exam', 'admin', sysdate(), '', null, '在线考试目录');

-- 二级菜单：可参加考试
insert into sys_menu values('2101', '可参加考试', '2100', '1', 'available', 'exam/available/index', '', '', 1, 0, 'C', '0', '0', 'exam:available:list', 'list', 'admin', sysdate(), '', null, '可参加考试菜单');

-- 二级菜单：我的考试记录
insert into sys_menu values('2110', '我的考试记录', '2100', '2', 'record', 'exam/record/index', '', '', 1, 0, 'C', '0', '0', 'exam:record:list', 'documentation', 'admin', sysdate(), '', null, '我的考试记录菜单');

-- 二级菜单：练习模式
insert into sys_menu values('2120', '练习模式', '2100', '3', 'practice', 'exam/practice/index', '', '', 1, 0, 'C', '0', '0', 'exam:practice:list', 'edit', 'admin', sysdate(), '', null, '练习模式菜单');

-- 二级菜单：错题集
insert into sys_menu values('2130', '错题集', '2100', '4', 'wrongQuestion', 'exam/wrongQuestion/index', '', '', 1, 0, 'C', '0', '0', 'exam:wrongQuestion:list', 'bug', 'admin', sysdate(), '', null, '错题集菜单');
-- 按钮权限
insert into sys_menu values('2131', '错题查询', '2130', '1', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:wrongQuestion:query', '#', 'admin', sysdate(), '', null, '');
insert into sys_menu values('2132', '错题删除', '2130', '2', '#', '', '', '', 1, 0, 'F', '0', '0', 'exam:wrongQuestion:remove', '#', 'admin', sysdate(), '', null, '');


