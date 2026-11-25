package com.ruoyi.web.controller.exam;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.service.IExamQuestionService;

/**
 * 试题Controller
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/question")
public class ExamQuestionController extends BaseController
{
    @Autowired
    private IExamQuestionService examQuestionService;

    /**
     * 查询试题列表
     */
    @PreAuthorize("@ss.hasPermi('exam:question:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamQuestion examQuestion)
    {
        startPage();
        List<ExamQuestion> list = examQuestionService.selectExamQuestionList(examQuestion);
        return getDataTable(list);
    }

    /**
     * 根据章节ID查询试题列表
     */
    @GetMapping("/listByChapter/{chapterId}")
    public AjaxResult listByChapter(@PathVariable("chapterId") Long chapterId)
    {
        List<ExamQuestion> list = examQuestionService.selectExamQuestionListByChapterId(chapterId);
        return success(list);
    }

    /**
     * 随机查询试题列表（用于随机练习）
     */
    @GetMapping("/random")
    public AjaxResult random(ExamQuestion examQuestion, @RequestParam(defaultValue = "10") Integer limit)
    {
        List<ExamQuestion> list = examQuestionService.selectExamQuestionListRandom(examQuestion, limit);
        return success(list);
    }

    /**
     * 导出试题列表
     */
    @PreAuthorize("@ss.hasPermi('exam:question:export')")
    @Log(title = "试题", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExamQuestion examQuestion)
    {
        List<ExamQuestion> list = examQuestionService.selectExamQuestionList(examQuestion);
        ExcelUtil<ExamQuestion> util = new ExcelUtil<ExamQuestion>(ExamQuestion.class);
        util.exportExcel(response, list, "试题数据");
    }

    /**
     * 获取试题详细信息
     */
    @PreAuthorize("@ss.hasPermi('exam:question:query')")
    @GetMapping(value = "/{questionId}")
    public AjaxResult getInfo(@PathVariable("questionId") Long questionId)
    {
        return success(examQuestionService.selectExamQuestionByQuestionId(questionId));
    }

    /**
     * 新增试题
     */
    @PreAuthorize("@ss.hasPermi('exam:question:add')")
    @Log(title = "试题", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ExamQuestion examQuestion)
    {
        examQuestion.setCreateBy(getUsername());
        return toAjax(examQuestionService.insertExamQuestion(examQuestion));
    }

    /**
     * 修改试题
     */
    @PreAuthorize("@ss.hasPermi('exam:question:edit')")
    @Log(title = "试题", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ExamQuestion examQuestion)
    {
        examQuestion.setUpdateBy(getUsername());
        return toAjax(examQuestionService.updateExamQuestion(examQuestion));
    }

    /**
     * 删除试题
     */
    @PreAuthorize("@ss.hasPermi('exam:question:remove')")
    @Log(title = "试题", businessType = BusinessType.DELETE)
	@DeleteMapping("/{questionIds}")
    public AjaxResult remove(@PathVariable Long[] questionIds)
    {
        return toAjax(examQuestionService.deleteExamQuestionByQuestionIds(questionIds));
    }
}




