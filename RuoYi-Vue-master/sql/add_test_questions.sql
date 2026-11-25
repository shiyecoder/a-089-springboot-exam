-- 插入试题测试数据
-- 为每个章节生成少量测试题目，覆盖所有题型

-- ============ 物流-初级 基础流程 (chapter_id=1, category_id=4) ============
-- 单选题
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '物流基础流程中，订单处理的第一步是什么？', 4, 1, '1', 2.00, NULL, '订单处理的第一步是接收订单信息，确认订单的完整性和准确性。', '0', 'admin', NOW());

SET @q1 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q1, 'A', '接收订单', '1', 1),
(@q1, 'B', '货物分拣', '0', 2),
(@q1, 'C', '打包发货', '0', 3),
(@q1, 'D', '物流跟踪', '0', 4);

-- 多选题
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('2', '物流基础流程包括以下哪些环节？（多选）', 4, 1, '2', 3.00, NULL, '物流基础流程包括订单接收、货物分拣、打包发货和物流跟踪等多个环节。', '0', 'admin', NOW());

SET @q2 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q2, 'A', '订单接收', '1', 1),
(@q2, 'B', '货物分拣', '1', 2),
(@q2, 'C', '打包发货', '1', 3),
(@q2, 'D', '客户签收', '0', 4);

UPDATE `exam_question` SET `answer` = (SELECT GROUP_CONCAT(`option_id` ORDER BY `order_num`) FROM `exam_option` WHERE `question_id` = @q2 AND `is_correct` = '1') WHERE `question_id` = @q2;

-- 判断题
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('3', '物流流程中，订单接收后可以直接发货，无需检查库存。', 4, 1, '1', 2.00, NULL, '订单接收后需要先检查库存，确认货物是否充足，然后才能进行后续流程。', '0', 'admin', NOW());

SET @q3 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q3, 'A', '正确', '0', 1),
(@q3, 'B', '错误', '1', 2);

-- 简答题
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('4', '简述物流基础流程的主要步骤。', 4, 1, '2', 5.00, '物流基础流程主要包括：1.订单接收和确认；2.库存检查；3.货物分拣；4.打包包装；5.发货配送；6.物流跟踪；7.客户签收。', '这是一个开放性问题，需要考生理解完整的物流流程。', '0', 'admin', NOW());

-- ============ 物流-初级 安全规范 (chapter_id=2, category_id=4) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '物流作业中，以下哪种做法不符合安全规范？', 4, 2, '2', 2.00, NULL, '在仓库内使用明火是严重违反安全规范的行为，可能导致火灾。', '0', 'admin', NOW());
SET @q4 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q4, 'A', '穿着防滑鞋', '0', 1),
(@q4, 'B', '使用明火照明', '1', 2),
(@q4, 'C', '保持通道畅通', '0', 3),
(@q4, 'D', '佩戴安全帽', '0', 4);

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('3', '易燃易爆物品可以与普通货物混装运输。', 4, 2, '1', 2.00, NULL, '易燃易爆物品必须单独运输，严禁与普通货物混装，以确保运输安全。', '0', 'admin', NOW());
SET @q5 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q5, 'A', '正确', '0', 1),
(@q5, 'B', '错误', '1', 2);

-- ============ 物流-中级 仓储优化 (chapter_id=3, category_id=5) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '仓储优化中，ABC分类法的核心思想是什么？', 5, 3, '2', 3.00, NULL, 'ABC分类法是根据物品的价值和重要性进行分类，重点管理高价值的A类物品。', '0', 'admin', NOW());
SET @q6 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q6, 'A', '按颜色分类', '0', 1),
(@q6, 'B', '按价值重要性分类', '1', 2),
(@q6, 'C', '按体积大小分类', '0', 3),
(@q6, 'D', '按入库时间分类', '0', 4);

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('2', '仓储优化策略包括哪些方法？（多选）', 5, 3, '2', 3.00, NULL, '仓储优化包括合理布局、库存管理、作业流程优化等多个方面。', '0', 'admin', NOW());
SET @q7 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q7, 'A', '合理规划仓库布局', '1', 1),
(@q7, 'B', '优化库存管理', '1', 2),
(@q7, 'C', '提高作业效率', '1', 3),
(@q7, 'D', '随意堆放货物', '0', 4);
UPDATE `exam_question` SET `answer` = (SELECT GROUP_CONCAT(`option_id` ORDER BY `order_num`) FROM `exam_option` WHERE `question_id` = @q7 AND `is_correct` = '1') WHERE `question_id` = @q7;

-- ============ 专卖-初级 产品认知 (chapter_id=7, category_id=4) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '专卖店员工需要了解产品的哪些方面？', 4, 7, '1', 2.00, NULL, '专卖店员工需要全面了解产品的功能、特点、价格和适用人群等各个方面。', '0', 'admin', NOW());
SET @q8 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q8, 'A', '功能、特点、价格', '0', 1),
(@q8, 'B', '生产厂家地址', '0', 2),
(@q8, 'C', '功能、特点、价格、适用人群', '1', 3),
(@q8, 'D', '仅了解价格', '0', 4);

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('4', '请简要说明专卖店员工应如何向客户介绍产品。', 4, 7, '2', 5.00, '应了解客户需求，突出产品核心卖点，结合实际使用场景，耐心解答客户疑问，提供专业的购买建议。', '考查员工的产品介绍能力和客户服务意识。', '0', 'admin', NOW());

-- ============ 专卖-初级 服务礼仪 (chapter_id=8, category_id=4) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '专卖店服务礼仪中，接待客户时的正确做法是？', 4, 8, '1', 2.00, NULL, '主动问候、微笑服务是基本的服务礼仪，能够给客户留下良好印象。', '0', 'admin', NOW());
SET @q9 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q9, 'A', '主动问候、微笑服务', '1', 1),
(@q9, 'B', '等待客户主动询问', '0', 2),
(@q9, 'C', '低头玩手机', '0', 3),
(@q9, 'D', '大声喧哗', '0', 4);

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('3', '客户离店时，员工应该主动道别。', 4, 8, '1', 2.00, NULL, '客户离店时应礼貌道别，展现良好的服务形象。', '0', 'admin', NOW());
SET @q10 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q10, 'A', '正确', '1', 1),
(@q10, 'B', '错误', '0', 2);

-- ============ 专卖-中级 销售话术 (chapter_id=9, category_id=5) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '销售话术中，FAB法则中的F指的是？', 5, 9, '2', 3.00, NULL, 'FAB法则中，F代表Features（特性），A代表Advantages（优势），B代表Benefits（利益）。', '0', 'admin', NOW());
SET @q11 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q11, 'A', 'Features（特性）', '1', 1),
(@q11, 'B', 'Functions（功能）', '0', 2),
(@q11, 'C', 'Features（功能）', '0', 3),
(@q11, 'D', 'Future（未来）', '0', 4);

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('2', '有效的销售话术应包含哪些要素？（多选）', 5, 9, '2', 3.00, NULL, '有效销售话术需要突出产品特性、优势，以及给客户带来的实际利益。', '0', 'admin', NOW());
SET @q12 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q12, 'A', '产品特性', '1', 1),
(@q12, 'B', '产品优势', '1', 2),
(@q12, 'C', '客户利益', '1', 3),
(@q12, 'D', '竞争对手缺点', '0', 4);
UPDATE `exam_question` SET `answer` = (SELECT GROUP_CONCAT(`option_id` ORDER BY `order_num`) FROM `exam_option` WHERE `question_id` = @q12 AND `is_correct` = '1') WHERE `question_id` = @q12;

-- ============ 营销-初级 市场入门 (chapter_id=13, category_id=4) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '市场营销的4P理论包括哪些要素？', 4, 13, '1', 2.00, NULL, '4P理论包括Product（产品）、Price（价格）、Place（渠道）、Promotion（促销）。', '0', 'admin', NOW());
SET @q13 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q13, 'A', '产品、价格、渠道、促销', '1', 1),
(@q13, 'B', '产品、人员、价格、促销', '0', 2),
(@q13, 'C', '价格、渠道、促销、服务', '0', 3),
(@q13, 'D', '产品、渠道、促销、广告', '0', 4);

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('3', '目标市场是指企业决定进入的细分市场。', 4, 13, '1', 2.00, NULL, '目标市场是企业通过市场细分后，选择进入的特定细分市场。', '0', 'admin', NOW());
SET @q14 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q14, 'A', '正确', '1', 1),
(@q14, 'B', '错误', '0', 2);

-- ============ 营销-初级 文案基础 (chapter_id=14, category_id=4) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '好的营销文案应具备哪些特点？', 4, 14, '2', 3.00, NULL, '好的营销文案需要吸引注意、清晰传达信息、激发行动，并且真实可信。', '0', 'admin', NOW());
SET @q15 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q15, 'A', '吸引注意', '1', 1),
(@q15, 'B', '清晰传达', '1', 2),
(@q15, 'C', '激发行动', '1', 3),
(@q15, 'D', '夸大其词', '0', 4);
UPDATE `exam_question` SET `answer` = (SELECT GROUP_CONCAT(`option_id` ORDER BY `order_num`) FROM `exam_option` WHERE `question_id` = @q15 AND `is_correct` = '1') WHERE `question_id` = @q15;

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('4', '请简述撰写营销文案的基本流程。', 4, 14, '2', 5.00, '基本流程包括：1.明确目标受众；2.分析产品卖点；3.确定核心信息；4.选择表达方式；5.撰写初稿；6.修改优化；7.测试反馈。', '考查文案撰写的基本方法和流程。', '0', 'admin', NOW());

-- ============ 营销-中级 投放实战 (chapter_id=15, category_id=5) ============
INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('1', '广告投放中，CPC指的是？', 5, 15, '2', 3.00, NULL, 'CPC（Cost Per Click）指每次点击成本，是广告投放中常用的计费方式。', '0', 'admin', NOW());
SET @q16 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q16, 'A', '每次点击成本', '1', 1),
(@q16, 'B', '每次转化成本', '0', 2),
(@q16, 'C', '每千次展示成本', '0', 3),
(@q16, 'D', '每次注册成本', '0', 4);

INSERT INTO `exam_question` (`question_type`, `question_title`, `category_id`, `chapter_id`, `difficulty`, `score`, `answer`, `analysis`, `status`, `create_by`, `create_time`) 
VALUES ('2', '广告投放优化需要关注哪些指标？（多选）', 5, 15, '3', 4.00, NULL, '广告投放优化需要全面关注展示量、点击率、转化率、成本等多个核心指标。', '0', 'admin', NOW());
SET @q17 = LAST_INSERT_ID();
INSERT INTO `exam_option` (`question_id`, `option_label`, `option_content`, `is_correct`, `order_num`) VALUES
(@q17, 'A', '点击率（CTR）', '1', 1),
(@q17, 'B', '转化率（CVR）', '1', 2),
(@q17, 'C', '成本（CPA/CPC）', '1', 3),
(@q17, 'D', '竞争对手情况', '0', 4);
UPDATE `exam_question` SET `answer` = (SELECT GROUP_CONCAT(`option_id` ORDER BY `order_num`) FROM `exam_option` WHERE `question_id` = @q17 AND `is_correct` = '1') WHERE `question_id` = @q17;

-- ============ 更新所有单选题和判断题的answer字段 ============
UPDATE `exam_question` q
SET q.`answer` = (
    SELECT o.`option_id` 
    FROM `exam_option` o 
    WHERE o.`question_id` = q.`question_id` AND o.`is_correct` = '1' 
    LIMIT 1
)
WHERE q.`question_type` IN ('1', '3') AND q.`answer` IS NULL;







