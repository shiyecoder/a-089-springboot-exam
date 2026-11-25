package com.ruoyi.web.controller.exam;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.system.domain.ExamAnswer;
import com.ruoyi.system.domain.ExamRecord;
import com.ruoyi.system.service.IExamAnswerService;
import com.ruoyi.system.service.IExamRecordService;
import com.ruoyi.system.service.IExamWrongQuestionService;

/**
 * 考卷批阅Controller（管理员端）
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/review")
public class ExamReviewController extends BaseController
{
    @Autowired
    private IExamRecordService examRecordService;

    @Autowired
    private IExamAnswerService examAnswerService;

    @Autowired
    private IExamWrongQuestionService examWrongQuestionService;

    /**
     * 查询待批阅考试记录列表
     */
    @PreAuthorize("@ss.hasPermi('exam:review:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamRecord examRecord)
    {
        startPage();
        // 只查询已提交但未批阅的记录（状态为2，且技能题得分为空）
        examRecord.setStatus("2");
        List<ExamRecord> list = examRecordService.selectExamRecordList(examRecord);
        // 过滤出有待批阅简答题的记录
        list.removeIf(record -> {
            // 检查是否有简答题待批阅
            List<ExamAnswer> answers = examAnswerService.selectExamAnswerListByRecordId(record.getRecordId());
            return answers.stream().noneMatch(answer -> {
                if (answer.getQuestion() != null) {
                    return "4".equals(answer.getQuestion().getQuestionType()) 
                        && (answer.getScore() == null || answer.getScore().compareTo(BigDecimal.ZERO) == 0);
                }
                return false;
            });
        });
        return getDataTable(list);
    }

    /**
     * 查询待批阅简答题列表
     */
    @PreAuthorize("@ss.hasPermi('exam:review:list')")
    @GetMapping("/answerList/{recordId}")
    public AjaxResult answerList(@PathVariable("recordId") Long recordId)
    {
        List<ExamAnswer> answerList = examAnswerService.selectExamAnswerListByRecordId(recordId);
        // 只返回简答题且未批阅的
        answerList.removeIf(answer -> {
            if (answer.getQuestion() == null) {
                return true;
            }
            // 只返回简答题
            if (!"4".equals(answer.getQuestion().getQuestionType())) {
                return true;
            }
            // 只返回未批阅的（得分为空或0）
            return answer.getScore() != null && answer.getScore().compareTo(BigDecimal.ZERO) > 0;
        });
        return success(answerList);
    }

    /**
     * 批阅简答题
     */
    @PreAuthorize("@ss.hasPermi('exam:review:edit')")
    @Log(title = "考卷批阅", businessType = BusinessType.UPDATE)
    @PostMapping("/review")
    public AjaxResult review(@RequestBody ExamAnswer examAnswer)
    {
        if (examAnswer.getAnswerId() == null) {
            return error("答案ID不能为空");
        }

        ExamAnswer answer = examAnswerService.selectExamAnswerByAnswerId(examAnswer.getAnswerId());
        if (answer == null) {
            return error("答案不存在");
        }

        // 验证是否为简答题
        if (answer.getQuestion() == null || !"4".equals(answer.getQuestion().getQuestionType())) {
            return error("只能批阅简答题");
        }

        // 设置批阅信息
        answer.setScore(examAnswer.getScore());
        answer.setReviewBy(SecurityUtils.getUsername());
        answer.setReviewTime(new Date());
        answer.setReviewRemark(examAnswer.getReviewRemark());

        int result = examAnswerService.updateExamAnswer(answer);

        if (result > 0) {
            // 如果简答题得分小于题目分值，添加到错题集
            if (answer.getQuestion() != null && answer.getAnswerContent() != null) {
                BigDecimal questionScore = answer.getQuestion().getScore();
                if (questionScore != null && answer.getScore() != null) {
                    // 如果得分小于题目分值，认为是答错
                    if (answer.getScore().compareTo(questionScore) < 0) {
                        try {
                            ExamRecord record = examRecordService.selectExamRecordByRecordId(answer.getRecordId());
                            if (record != null) {
                                examWrongQuestionService.addWrongQuestion(
                                    record.getUserId(),
                                    answer.getQuestionId(),
                                    answer.getAnswerContent()
                                );
                            }
                        } catch (Exception e) {
                            // 添加错题失败不影响批阅，只记录日志
                        }
                    }
                }
            }
            
            // 更新考试记录的技能题得分和最终得分
            updateRecordScore(answer.getRecordId());
        }

        return toAjax(result);
    }

    /**
     * 批量批阅简答题
     */
    @PreAuthorize("@ss.hasPermi('exam:review:edit')")
    @Log(title = "考卷批阅", businessType = BusinessType.UPDATE)
    @PostMapping("/batchReview")
    public AjaxResult batchReview(@RequestBody List<ExamAnswer> answerList)
    {
        int count = 0;
        Long recordId = null;

        for (ExamAnswer examAnswer : answerList) {
            if (examAnswer.getAnswerId() == null) {
                continue;
            }

            ExamAnswer answer = examAnswerService.selectExamAnswerByAnswerId(examAnswer.getAnswerId());
            if (answer == null) {
                continue;
            }

            // 验证是否为简答题
            if (answer.getQuestion() == null || !"4".equals(answer.getQuestion().getQuestionType())) {
                continue;
            }

            // 设置批阅信息
            answer.setScore(examAnswer.getScore());
            answer.setReviewBy(SecurityUtils.getUsername());
            answer.setReviewTime(new Date());
            answer.setReviewRemark(examAnswer.getReviewRemark());

            int result = examAnswerService.updateExamAnswer(answer);
            if (result > 0) {
                // 如果简答题得分小于题目分值，添加到错题集
                if (answer.getQuestion() != null && answer.getAnswerContent() != null) {
                    BigDecimal questionScore = answer.getQuestion().getScore();
                    if (questionScore != null && answer.getScore() != null) {
                        // 如果得分小于题目分值，认为是答错
                        if (answer.getScore().compareTo(questionScore) < 0) {
                            try {
                                ExamRecord record = examRecordService.selectExamRecordByRecordId(answer.getRecordId());
                                if (record != null) {
                                    examWrongQuestionService.addWrongQuestion(
                                        record.getUserId(),
                                        answer.getQuestionId(),
                                        answer.getAnswerContent()
                                    );
                                }
                            } catch (Exception e) {
                                // 添加错题失败不影响批阅，只记录日志
                            }
                        }
                    }
                }
                
                count++;
                recordId = answer.getRecordId();
            }
        }

        if (recordId != null) {
            // 更新考试记录的技能题得分和最终得分
            updateRecordScore(recordId);
        }

        return success("成功批阅 " + count + " 道题");
    }

    /**
     * 更新考试记录的技能题得分和最终得分
     */
    private void updateRecordScore(Long recordId)
    {
        ExamRecord record = examRecordService.selectExamRecordByRecordId(recordId);
        if (record == null) {
            return;
        }

        // 计算技能题总分
        List<ExamAnswer> answerList = examAnswerService.selectExamAnswerListByRecordId(recordId);
        BigDecimal skillScore = BigDecimal.ZERO;
        for (ExamAnswer answer : answerList) {
            if (answer.getQuestion() != null && "4".equals(answer.getQuestion().getQuestionType())) {
                if (answer.getScore() != null) {
                    skillScore = skillScore.add(answer.getScore());
                }
            }
        }

        record.setSkillScore(skillScore);

        // 计算最终得分
        BigDecimal finalScore = record.getTheoryScore() != null ? record.getTheoryScore() : BigDecimal.ZERO;
        finalScore = finalScore.add(skillScore);
        record.setFinalScore(finalScore);

        // 判断是否及格
        if (record.getPaper() != null && record.getPaper().getPassScore() != null) {
            record.setIsPassed(finalScore.compareTo(record.getPaper().getPassScore()) >= 0 ? "1" : "0");
        }

        // 更新状态为已批阅
        record.setStatus("3");

        examRecordService.updateExamRecord(record);
    }

    /**
     * 获取考试记录详细信息（用于批阅）
     */
    @PreAuthorize("@ss.hasPermi('exam:review:query')")
    @GetMapping(value = "/{recordId}")
    public AjaxResult getInfo(@PathVariable("recordId") Long recordId)
    {
        ExamRecord record = examRecordService.selectExamRecordByRecordId(recordId);
        if (record != null) {
            // 加载答案列表
            List<ExamAnswer> answerList = examAnswerService.selectExamAnswerListByRecordId(recordId);
            record.setAnswerList(answerList);
        }
        return success(record);
    }
}









