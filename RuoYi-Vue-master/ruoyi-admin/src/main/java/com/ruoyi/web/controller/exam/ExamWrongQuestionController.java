package com.ruoyi.web.controller.exam;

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
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.system.domain.ExamWrongQuestion;
import com.ruoyi.system.service.IExamWrongQuestionService;

/**
 * 错题集Controller
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/wrongQuestion")
public class ExamWrongQuestionController extends BaseController
{
    @Autowired
    private IExamWrongQuestionService examWrongQuestionService;

    /**
     * 查询错题集列表
     */
    @PreAuthorize("@ss.hasPermi('exam:wrongQuestion:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamWrongQuestion examWrongQuestion)
    {
        startPage();
        List<ExamWrongQuestion> list = examWrongQuestionService.selectExamWrongQuestionList(examWrongQuestion);
        return getDataTable(list);
    }

    /**
     * 查询当前用户的错题集列表（考生端）
     */
    @GetMapping("/myList")
    public AjaxResult myList(ExamWrongQuestion examWrongQuestion)
    {
        Long userId = SecurityUtils.getUserId();
        examWrongQuestion.setUserId(userId);
        List<ExamWrongQuestion> list = examWrongQuestionService.selectExamWrongQuestionList(examWrongQuestion);
        return success(list);
    }

    /**
     * 添加错题
     */
    @PostMapping("/add")
    public AjaxResult add(@RequestBody ExamWrongQuestion examWrongQuestion)
    {
        Long userId = SecurityUtils.getUserId();
        return toAjax(examWrongQuestionService.addWrongQuestion(
            userId, examWrongQuestion.getQuestionId(), examWrongQuestion.getWrongAnswer()));
    }

    /**
     * 标记已掌握
     */
    @PostMapping("/markMastered/{id}")
    public AjaxResult markMastered(@PathVariable("id") Long id)
    {
        return toAjax(examWrongQuestionService.markAsMastered(id));
    }

    /**
     * 获取错题集详细信息
     */
    @GetMapping(value = "/{id}")
    public AjaxResult getInfo(@PathVariable("id") Long id)
    {
        return success(examWrongQuestionService.selectExamWrongQuestionById(id));
    }

    /**
     * 删除错题集（管理员端，需要权限）
     */
    @PreAuthorize("@ss.hasPermi('exam:wrongQuestion:remove')")
    @Log(title = "错题集", businessType = BusinessType.DELETE)
    @PostMapping("/remove/{ids}")
    public AjaxResult remove(@PathVariable Long[] ids)
    {
        return toAjax(examWrongQuestionService.deleteExamWrongQuestionByIds(ids));
    }

    /**
     * 删除当前用户的错题（考生端，无需权限）
     */
    @PostMapping("/delete/{id}")
    public AjaxResult deleteMyWrongQuestion(@PathVariable("id") Long id)
    {
        Long userId = SecurityUtils.getUserId();
        ExamWrongQuestion wrongQuestion = examWrongQuestionService.selectExamWrongQuestionById(id);
        if (wrongQuestion == null) {
            return error("错题不存在");
        }
        if (!wrongQuestion.getUserId().equals(userId)) {
            return error("无权删除该错题");
        }
        return toAjax(examWrongQuestionService.deleteExamWrongQuestionByIds(new Long[]{id}));
    }

    /**
     * 清空当前用户的错题集（考生端，无需权限）
     */
    @PostMapping("/clear")
    public AjaxResult clearMyWrongQuestion()
    {
        Long userId = SecurityUtils.getUserId();
        ExamWrongQuestion examWrongQuestion = new ExamWrongQuestion();
        examWrongQuestion.setUserId(userId);
        List<ExamWrongQuestion> list = examWrongQuestionService.selectExamWrongQuestionList(examWrongQuestion);
        if (list.isEmpty()) {
            return success("错题集已为空");
        }
        Long[] ids = list.stream().map(ExamWrongQuestion::getId).toArray(Long[]::new);
        return toAjax(examWrongQuestionService.deleteExamWrongQuestionByIds(ids));
    }
}


