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
import com.ruoyi.system.domain.ExamChapter;
import com.ruoyi.system.service.IExamChapterService;

/**
 * 章节Controller
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/chapter")
public class ExamChapterController extends BaseController
{
    @Autowired
    private IExamChapterService examChapterService;

    /**
     * 查询章节列表（管理员端，需要权限）
     */
    @PreAuthorize("@ss.hasPermi('exam:chapter:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamChapter examChapter)
    {
        startPage();
        List<ExamChapter> list = examChapterService.selectExamChapterList(examChapter);
        return getDataTable(list);
    }

    /**
     * 查询章节列表（考生端，无需权限，用于练习模式选择章节）
     */
    @GetMapping("/all")
    public AjaxResult all(ExamChapter examChapter)
    {
        List<ExamChapter> list = examChapterService.selectExamChapterList(examChapter);
        return success(list);
    }

    /**
     * 根据等级ID查询章节列表
     */
    @GetMapping("/listByLevel/{levelId}")
    public AjaxResult listByLevel(@PathVariable("levelId") Long levelId)
    {
        List<ExamChapter> list = examChapterService.selectExamChapterListByLevelId(levelId);
        return success(list);
    }

    /**
     * 根据岗位ID查询章节列表
     */
    @GetMapping("/listByPosition/{positionId}")
    public AjaxResult listByPosition(@PathVariable("positionId") Long positionId)
    {
        List<ExamChapter> list = examChapterService.selectExamChapterListByPositionId(positionId);
        return success(list);
    }

    /**
     * 导出章节列表
     */
    @PreAuthorize("@ss.hasPermi('exam:chapter:export')")
    @Log(title = "章节", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExamChapter examChapter)
    {
        List<ExamChapter> list = examChapterService.selectExamChapterList(examChapter);
        ExcelUtil<ExamChapter> util = new ExcelUtil<ExamChapter>(ExamChapter.class);
        util.exportExcel(response, list, "章节数据");
    }

    /**
     * 获取章节详细信息
     */
    @PreAuthorize("@ss.hasPermi('exam:chapter:query')")
    @GetMapping(value = "/{chapterId}")
    public AjaxResult getInfo(@PathVariable("chapterId") Long chapterId)
    {
        return success(examChapterService.selectExamChapterByChapterId(chapterId));
    }

    /**
     * 新增章节
     */
    @PreAuthorize("@ss.hasPermi('exam:chapter:add')")
    @Log(title = "章节", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ExamChapter examChapter)
    {
        examChapter.setCreateBy(getUsername());
        return toAjax(examChapterService.insertExamChapter(examChapter));
    }

    /**
     * 修改章节
     */
    @PreAuthorize("@ss.hasPermi('exam:chapter:edit')")
    @Log(title = "章节", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ExamChapter examChapter)
    {
        examChapter.setUpdateBy(getUsername());
        return toAjax(examChapterService.updateExamChapter(examChapter));
    }

    /**
     * 删除章节
     */
    @PreAuthorize("@ss.hasPermi('exam:chapter:remove')")
    @Log(title = "章节", businessType = BusinessType.DELETE)
	@DeleteMapping("/{chapterIds}")
    public AjaxResult remove(@PathVariable Long[] chapterIds)
    {
        return toAjax(examChapterService.deleteExamChapterByChapterIds(chapterIds));
    }
}


