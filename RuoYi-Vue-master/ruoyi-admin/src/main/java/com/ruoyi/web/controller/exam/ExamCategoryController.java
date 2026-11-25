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
import com.ruoyi.system.domain.ExamCategory;
import com.ruoyi.system.service.IExamCategoryService;

/**
 * 题库分类Controller
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/category")
public class ExamCategoryController extends BaseController
{
    @Autowired
    private IExamCategoryService examCategoryService;

    /**
     * 查询题库分类列表
     */
    @PreAuthorize("@ss.hasPermi('exam:category:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamCategory examCategory)
    {
        startPage();
        List<ExamCategory> list = examCategoryService.selectExamCategoryList(examCategory);
        return getDataTable(list);
    }

    /**
     * 根据类型查询分类列表
     */
    @GetMapping("/listByType/{categoryType}")
    public AjaxResult listByType(@PathVariable("categoryType") String categoryType)
    {
        List<ExamCategory> list = examCategoryService.selectExamCategoryListByType(categoryType);
        return success(list);
    }

    /**
     * 导出题库分类列表
     */
    @PreAuthorize("@ss.hasPermi('exam:category:export')")
    @Log(title = "题库分类", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExamCategory examCategory)
    {
        List<ExamCategory> list = examCategoryService.selectExamCategoryList(examCategory);
        ExcelUtil<ExamCategory> util = new ExcelUtil<ExamCategory>(ExamCategory.class);
        util.exportExcel(response, list, "题库分类数据");
    }

    /**
     * 获取题库分类详细信息
     */
    @PreAuthorize("@ss.hasPermi('exam:category:query')")
    @GetMapping(value = "/{categoryId}")
    public AjaxResult getInfo(@PathVariable("categoryId") Long categoryId)
    {
        return success(examCategoryService.selectExamCategoryByCategoryId(categoryId));
    }

    /**
     * 新增题库分类
     */
    @PreAuthorize("@ss.hasPermi('exam:category:add')")
    @Log(title = "题库分类", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ExamCategory examCategory)
    {
        examCategory.setCreateBy(getUsername());
        return toAjax(examCategoryService.insertExamCategory(examCategory));
    }

    /**
     * 修改题库分类
     */
    @PreAuthorize("@ss.hasPermi('exam:category:edit')")
    @Log(title = "题库分类", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ExamCategory examCategory)
    {
        examCategory.setUpdateBy(getUsername());
        return toAjax(examCategoryService.updateExamCategory(examCategory));
    }

    /**
     * 删除题库分类
     */
    @PreAuthorize("@ss.hasPermi('exam:category:remove')")
    @Log(title = "题库分类", businessType = BusinessType.DELETE)
	@DeleteMapping("/{categoryIds}")
    public AjaxResult remove(@PathVariable Long[] categoryIds)
    {
        return toAjax(examCategoryService.deleteExamCategoryByCategoryIds(categoryIds));
    }
}









