package com.ruoyi.web.controller.exam;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.system.domain.ExamAnswer;
import com.ruoyi.system.domain.ExamPaper;
import com.ruoyi.system.domain.ExamRecord;
import com.ruoyi.system.service.IExamAnswerService;
import com.ruoyi.system.service.IExamPaperService;
import com.ruoyi.system.service.IExamRecordService;

/**
 * 在线考试Controller（考生端）
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/online")
public class ExamOnlineController extends BaseController
{
    @Autowired
    private IExamPaperService examPaperService;

    @Autowired
    private IExamRecordService examRecordService;

    @Autowired
    private IExamAnswerService examAnswerService;

    /**
     * 查询可参加的考试列表
     */
    @GetMapping("/availableList")
    public TableDataInfo availableList(ExamPaper examPaper)
    {
        startPage();
        List<ExamPaper> list = examPaperService.selectAvailableExamPaperList(examPaper);
        return getDataTable(list);
    }

    /**
     * 检查用户是否已参加考试
     */
    @GetMapping("/checkRecord/{paperId}")
    public AjaxResult checkRecord(@PathVariable("paperId") Long paperId)
    {
        Long userId = SecurityUtils.getUserId();
        ExamRecord record = examRecordService.selectExamRecordByPaperIdAndUserId(paperId, userId);
        if (record != null) {
            // 返回考试记录信息，包括状态
            return success(record);
        }
        return success(null);
    }

    /**
     * 获取考试详情（用于开始考试前查看）
     */
    @GetMapping("/paper/{paperId}")
    public AjaxResult getPaperInfo(@PathVariable("paperId") Long paperId)
    {
        ExamPaper paper = examPaperService.selectExamPaperByPaperId(paperId);
        if (paper != null) {
            // 不返回题目列表，只返回考试基本信息
            paper.setQuestionList(null);
        }
        return success(paper);
    }

    /**
     * 开始考试
     */
    @PostMapping("/start/{paperId}")
    public AjaxResult startExam(@PathVariable("paperId") Long paperId)
    {
        Long userId = SecurityUtils.getUserId();
        try {
            ExamRecord record = examRecordService.startExam(paperId, userId);
            // 加载考试题目
            ExamPaper paper = examPaperService.selectExamPaperByPaperId(paperId);
            record.setPaper(paper);
            return success(record);
        } catch (Exception e) {
            return error(e.getMessage());
        }
    }

    /**
     * 获取考试题目（开始考试后）
     */
    @GetMapping("/questions/{recordId}")
    public AjaxResult getQuestions(@PathVariable("recordId") Long recordId)
    {
        ExamRecord record = examRecordService.selectExamRecordByRecordId(recordId);
        if (record == null) {
            return error("考试记录不存在");
        }
        
        // 检查权限
        Long userId = SecurityUtils.getUserId();
        if (!record.getUserId().equals(userId)) {
            return error("无权访问该考试记录");
        }

        // 检查状态
        if ("2".equals(record.getStatus())) {
            return error("考试已提交");
        }

        ExamPaper paper = examPaperService.selectExamPaperByPaperId(record.getPaperId());
        return success(paper.getQuestionList());
    }

    /**
     * 保存答案（单个）
     */
    @PostMapping("/saveAnswer")
    public AjaxResult saveAnswer(@RequestBody ExamAnswer examAnswer)
    {
        Long userId = SecurityUtils.getUserId();
        
        // 验证考试记录
        ExamRecord record = examRecordService.selectExamRecordByRecordId(examAnswer.getRecordId());
        if (record == null) {
            return error("考试记录不存在");
        }
        
        if (!record.getUserId().equals(userId)) {
            return error("无权操作该考试记录");
        }
        
        if ("2".equals(record.getStatus())) {
            return error("考试已提交，不能修改答案");
        }

        return toAjax(examAnswerService.saveAnswer(examAnswer));
    }

    /**
     * 批量保存答案
     */
    @PostMapping("/batchSaveAnswer")
    public AjaxResult batchSaveAnswer(@RequestBody List<ExamAnswer> answerList)
    {
        if (answerList == null || answerList.isEmpty()) {
            return error("答案列表不能为空");
        }

        Long userId = SecurityUtils.getUserId();
        Long recordId = answerList.get(0).getRecordId();

        // 验证考试记录
        ExamRecord record = examRecordService.selectExamRecordByRecordId(recordId);
        if (record == null) {
            return error("考试记录不存在");
        }
        
        if (!record.getUserId().equals(userId)) {
            return error("无权操作该考试记录");
        }
        
        if ("2".equals(record.getStatus())) {
            return error("考试已提交，不能修改答案");
        }

        return toAjax(examAnswerService.batchSaveAnswer(answerList));
    }

    /**
     * 提交试卷
     */
    @PostMapping("/submit/{recordId}")
    public AjaxResult submitExam(@PathVariable("recordId") Long recordId)
    {
        Long userId = SecurityUtils.getUserId();
        
        // 验证考试记录
        ExamRecord record = examRecordService.selectExamRecordByRecordId(recordId);
        if (record == null) {
            return error("考试记录不存在");
        }
        
        if (!record.getUserId().equals(userId)) {
            return error("无权操作该考试记录");
        }
        
        if ("2".equals(record.getStatus())) {
            return error("试卷已经提交");
        }

        try {
            int result = examRecordService.submitExam(recordId);
            if (result > 0) {
                // 返回提交后的考试记录（包含成绩）
                ExamRecord submittedRecord = examRecordService.selectExamRecordByRecordId(recordId);
                return success(submittedRecord);
            }
            return error("提交失败");
        } catch (Exception e) {
            return error(e.getMessage());
        }
    }

    /**
     * 获取考试结果（提交后查看）
     */
    @GetMapping("/result/{recordId}")
    public AjaxResult getResult(@PathVariable("recordId") Long recordId)
    {
        Long userId = SecurityUtils.getUserId();
        
        ExamRecord record = examRecordService.selectExamRecordByRecordId(recordId);
        if (record == null) {
            return error("考试记录不存在");
        }
        
        if (!record.getUserId().equals(userId)) {
            return error("无权访问该考试记录");
        }

        // 加载答案列表
        List<ExamAnswer> answerList = examAnswerService.selectExamAnswerListByRecordId(recordId);
        record.setAnswerList(answerList);

        // 加载考试信息
        ExamPaper paper = examPaperService.selectExamPaperByPaperId(record.getPaperId());
        record.setPaper(paper);

        return success(record);
    }
}


