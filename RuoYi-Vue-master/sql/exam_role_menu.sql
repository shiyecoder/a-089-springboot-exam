-- ----------------------------
-- 考试系统角色和菜单权限SQL
-- ----------------------------

-- 注意：执行此SQL前，请先执行 exam_menu.sql 创建菜单

-- ----------------------------
-- 1、创建考试系统角色
-- ----------------------------

-- 考试管理员角色（role_id=3）
-- 角色名称：考试管理员
-- 角色权限：admin（管理员权限字符）
-- 显示顺序：3
-- 数据范围：1（全部数据权限）
-- 菜单树选择项是否关联显示：1（是）
-- 部门树选择项是否关联显示：1（是）
-- 角色状态：0（正常）
-- 删除标志：0（存在）
insert into sys_role values('3', '考试管理员', 'exam_admin', 3, 1, 1, 1, '0', '0', 'admin', sysdate(), '', null, '考试管理员，负责题库、试题、考试的管理和批阅');

-- 考生角色（role_id=4）
-- 角色名称：考生
-- 角色权限：student（考生权限字符）
-- 显示顺序：4
-- 数据范围：2（自定义数据权限）
-- 菜单树选择项是否关联显示：1（是）
-- 部门树选择项是否关联显示：1（是）
-- 角色状态：0（正常）
-- 删除标志：0（存在）
insert into sys_role values('4', '考生', 'student', 4, 2, 1, 1, '0', '0', 'admin', sysdate(), '', null, '考生角色，可以参加考试和练习');

-- ----------------------------
-- 2、为考试管理员角色分配菜单权限
-- ----------------------------
-- 角色ID：3（考试管理员）

-- 考试管理目录（2000）
insert into sys_role_menu values ('3', '2000');

-- 题库分类管理（2001）及其按钮权限
insert into sys_role_menu values ('3', '2001');
insert into sys_role_menu values ('3', '2002'); -- 查询
insert into sys_role_menu values ('3', '2003'); -- 新增
insert into sys_role_menu values ('3', '2004'); -- 修改
insert into sys_role_menu values ('3', '2005'); -- 删除
insert into sys_role_menu values ('3', '2006'); -- 导出

-- 章节管理（2010）及其按钮权限
insert into sys_role_menu values ('3', '2010');
insert into sys_role_menu values ('3', '2011'); -- 查询
insert into sys_role_menu values ('3', '2012'); -- 新增
insert into sys_role_menu values ('3', '2013'); -- 修改
insert into sys_role_menu values ('3', '2014'); -- 删除

-- 试题管理（2020）及其按钮权限
insert into sys_role_menu values ('3', '2020');
insert into sys_role_menu values ('3', '2021'); -- 查询
insert into sys_role_menu values ('3', '2022'); -- 新增
insert into sys_role_menu values ('3', '2023'); -- 修改
insert into sys_role_menu values ('3', '2024'); -- 删除
insert into sys_role_menu values ('3', '2025'); -- 导出

-- 考试管理（2030）及其按钮权限
insert into sys_role_menu values ('3', '2030');
insert into sys_role_menu values ('3', '2031'); -- 查询
insert into sys_role_menu values ('3', '2032'); -- 新增
insert into sys_role_menu values ('3', '2033'); -- 修改
insert into sys_role_menu values ('3', '2034'); -- 删除

-- 考卷批阅（2040）及其按钮权限
insert into sys_role_menu values ('3', '2040');
insert into sys_role_menu values ('3', '2041'); -- 查询
insert into sys_role_menu values ('3', '2042'); -- 批阅

-- 考试统计（2050）及其按钮权限
insert into sys_role_menu values ('3', '2050');
insert into sys_role_menu values ('3', '2051'); -- 查询

-- ----------------------------
-- 3、为考生角色分配菜单权限
-- ----------------------------
-- 角色ID：4（考生）

-- 在线考试目录（2100）
insert into sys_role_menu values ('4', '2100');

-- 可参加考试（2101）
insert into sys_role_menu values ('4', '2101');

-- 我的考试记录（2110）
insert into sys_role_menu values ('4', '2110');

-- 练习模式（2120）
insert into sys_role_menu values ('4', '2120');

-- 错题集（2130）及其按钮权限
insert into sys_role_menu values ('4', '2130');
insert into sys_role_menu values ('4', '2131'); -- 查询
insert into sys_role_menu values ('4', '2132'); -- 删除

-- ----------------------------
-- 4、可选：为超级管理员（role_id=1）分配所有考试系统菜单权限
-- ----------------------------
-- 如果希望超级管理员也能看到考试系统菜单，可以执行以下SQL

-- 考试管理目录及所有子菜单
insert into sys_role_menu values ('1', '2000');
insert into sys_role_menu values ('1', '2001');
insert into sys_role_menu values ('1', '2002');
insert into sys_role_menu values ('1', '2003');
insert into sys_role_menu values ('1', '2004');
insert into sys_role_menu values ('1', '2005');
insert into sys_role_menu values ('1', '2006');
insert into sys_role_menu values ('1', '2010');
insert into sys_role_menu values ('1', '2011');
insert into sys_role_menu values ('1', '2012');
insert into sys_role_menu values ('1', '2013');
insert into sys_role_menu values ('1', '2014');
insert into sys_role_menu values ('1', '2020');
insert into sys_role_menu values ('1', '2021');
insert into sys_role_menu values ('1', '2022');
insert into sys_role_menu values ('1', '2023');
insert into sys_role_menu values ('1', '2024');
insert into sys_role_menu values ('1', '2025');
insert into sys_role_menu values ('1', '2030');
insert into sys_role_menu values ('1', '2031');
insert into sys_role_menu values ('1', '2032');
insert into sys_role_menu values ('1', '2033');
insert into sys_role_menu values ('1', '2034');
insert into sys_role_menu values ('1', '2040');
insert into sys_role_menu values ('1', '2041');
insert into sys_role_menu values ('1', '2042');
insert into sys_role_menu values ('1', '2050');
insert into sys_role_menu values ('1', '2051');

-- 在线考试目录及所有子菜单
insert into sys_role_menu values ('1', '2100');
insert into sys_role_menu values ('1', '2101');
insert into sys_role_menu values ('1', '2110');
insert into sys_role_menu values ('1', '2120');
insert into sys_role_menu values ('1', '2130');
insert into sys_role_menu values ('1', '2131');
insert into sys_role_menu values ('1', '2132');

-- ----------------------------
-- 说明：
-- 1. 执行此SQL前，请确保已执行 exam_menu.sql 创建菜单
-- 2. 角色ID说明：
--    - 1：超级管理员（已存在）
--    - 2：普通角色（已存在）
--    - 3：考试管理员（新增）
--    - 4：考生（新增）
-- 3. 菜单ID说明：
--    - 2000-2051：管理端菜单（考试管理）
--    - 2100-2132：考生端菜单（在线考试）
-- 4. 如果需要修改角色权限，可以删除对应的 sys_role_menu 记录后重新插入
-- ----------------------------









