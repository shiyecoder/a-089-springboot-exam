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
import com.ruoyi.system.domain.ExamAnswer;
import com.ruoyi.system.service.IExamAnswerService;

/**
 * 考试答案Controller
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/answer")
public class ExamAnswerController extends BaseController
{
    @Autowired
    private IExamAnswerService examAnswerService;

    /**
     * 查询考试答案列表
     */
    @GetMapping("/list")
    public TableDataInfo list(ExamAnswer examAnswer)
    {
        List<ExamAnswer> list = examAnswerService.selectExamAnswerList(examAnswer);
        return getDataTable(list);
    }

    /**
     * 根据记录ID查询答案列表
     */
    @GetMapping("/listByRecord/{recordId}")
    public AjaxResult listByRecord(@PathVariable("recordId") Long recordId)
    {
        List<ExamAnswer> list = examAnswerService.selectExamAnswerListByRecordId(recordId);
        return success(list);
    }

    /**
     * 保存答案（单个）
     */
    @PostMapping("/save")
    public AjaxResult save(@RequestBody ExamAnswer examAnswer)
    {
        return toAjax(examAnswerService.saveAnswer(examAnswer));
    }

    /**
     * 批量保存答案
     */
    @PostMapping("/batchSave")
    public AjaxResult batchSave(@RequestBody List<ExamAnswer> answerList)
    {
        return toAjax(examAnswerService.batchSaveAnswer(answerList));
    }

    /**
     * 获取考试答案详细信息
     */
    @GetMapping(value = "/{answerId}")
    public AjaxResult getInfo(@PathVariable("answerId") Long answerId)
    {
        return success(examAnswerService.selectExamAnswerByAnswerId(answerId));
    }
}

