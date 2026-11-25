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
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.system.domain.ExamPaper;
import com.ruoyi.system.service.IExamPaperService;

/**
 * 考试Controller
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/paper")
public class ExamPaperController extends BaseController
{
    @Autowired
    private IExamPaperService examPaperService;

    /**
     * 查询考试列表
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamPaper examPaper)
    {
        startPage();
        List<ExamPaper> list = examPaperService.selectExamPaperList(examPaper);
        return getDataTable(list);
    }

    /**
     * 查询可参加的考试列表（考生端）
     */
    @GetMapping("/available")
    public AjaxResult available(ExamPaper examPaper)
    {
        List<ExamPaper> list = examPaperService.selectAvailableExamPaperList(examPaper);
        return success(list);
    }

    /**
     * 导出考试列表
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:export')")
    @Log(title = "考试", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExamPaper examPaper)
    {
        List<ExamPaper> list = examPaperService.selectExamPaperList(examPaper);
        ExcelUtil<ExamPaper> util = new ExcelUtil<ExamPaper>(ExamPaper.class);
        util.exportExcel(response, list, "考试数据");
    }

    /**
     * 获取考试详细信息
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:query')")
    @GetMapping(value = "/{paperId}")
    public AjaxResult getInfo(@PathVariable("paperId") Long paperId)
    {
        return success(examPaperService.selectExamPaperByPaperId(paperId));
    }

    /**
     * 新增考试
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:add')")
    @Log(title = "考试", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ExamPaper examPaper)
    {
        examPaper.setCreateBy(getUsername());
        return toAjax(examPaperService.insertExamPaper(examPaper));
    }

    /**
     * 修改考试
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:edit')")
    @Log(title = "考试", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ExamPaper examPaper)
    {
        examPaper.setUpdateBy(getUsername());
        return toAjax(examPaperService.updateExamPaper(examPaper));
    }

    /**
     * 删除考试
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:remove')")
    @Log(title = "考试", businessType = BusinessType.DELETE)
	@DeleteMapping("/{paperIds}")
    public AjaxResult remove(@PathVariable Long[] paperIds)
    {
        return toAjax(examPaperService.deleteExamPaperByPaperIds(paperIds));
    }

    /**
     * 发布考试
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:edit')")
    @Log(title = "考试", businessType = BusinessType.UPDATE)
    @PostMapping("/publish/{paperId}")
    public AjaxResult publish(@PathVariable("paperId") Long paperId)
    {
        try {
            return toAjax(examPaperService.publishExamPaper(paperId));
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }

    /**
     * 取消发布考试
     */
    @PreAuthorize("@ss.hasPermi('exam:paper:edit')")
    @Log(title = "考试", businessType = BusinessType.UPDATE)
    @PostMapping("/unpublish/{paperId}")
    public AjaxResult unpublish(@PathVariable("paperId") Long paperId)
    {
        try {
            return toAjax(examPaperService.unpublishExamPaper(paperId));
        } catch (RuntimeException e) {
            return error(e.getMessage());
        }
    }
}





