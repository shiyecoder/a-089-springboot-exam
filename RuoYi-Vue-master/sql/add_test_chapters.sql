-- ----------------------------
-- 为各岗位与等级添加章节测试数据
-- 约定：
-- - exam_category 表已有岗位：1=物流，2=专卖，3=营销
-- - exam_category 表已有等级：4=初级，5=中级，6=高级
-- - 章节表 exam_chapter 的 category_id 关联等级分类（可根据实际业务调整）
-- 执行后可用于练习模式按章节练习的测试数据
-- ----------------------------

-- 物流-初级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('物流-初级 基础流程', 4, 1, '0', 'admin', sysdate(), '基础知识'),
('物流-初级 安全规范', 4, 2, '0', 'admin', sysdate(), '安全与规范');

-- 物流-中级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('物流-中级 仓储优化', 5, 1, '0', 'admin', sysdate(), '仓储与调度'),
('物流-中级 运输计划', 5, 2, '0', 'admin', sysdate(), '运输与成本');

-- 物流-高级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('物流-高级 网络规划', 6, 1, '0', 'admin', sysdate(), '网络与供应链'),
('物流-高级 风险管理', 6, 2, '0', 'admin', sysdate(), '风控与应急');

-- 专卖-初级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('专卖-初级 产品认知', 4, 3, '0', 'admin', sysdate(), '基础产品知识'),
('专卖-初级 服务礼仪', 4, 4, '0', 'admin', sysdate(), '服务与礼仪');

-- 专卖-中级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('专卖-中级 销售话术', 5, 3, '0', 'admin', sysdate(), '销售技巧'),
('专卖-中级 客户维护', 5, 4, '0', 'admin', sysdate(), '维护与复购');

-- 专卖-高级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('专卖-高级 旗舰运营', 6, 3, '0', 'admin', sysdate(), '门店运营'),
('专卖-高级 数据驱动', 6, 4, '0', 'admin', sysdate(), '数据分析与决策');

-- 营销-初级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('营销-初级 市场入门', 4, 5, '0', 'admin', sysdate(), '市场基础'),
('营销-初级 文案基础', 4, 6, '0', 'admin', sysdate(), '文案与素材');

-- 营销-中级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('营销-中级 投放实战', 5, 5, '0', 'admin', sysdate(), '投放与优化'),
('营销-中级 活动策划', 5, 6, '0', 'admin', sysdate(), '策划与执行');

-- 营销-高级
insert into exam_chapter (chapter_name, category_id, order_num, status, create_by, create_time, remark) values
('营销-高级 品牌战略', 6, 5, '0', 'admin', sysdate(), '品牌与长期主义'),
('营销-高级 增长实验', 6, 6, '0', 'admin', sysdate(), '增长与实验');







