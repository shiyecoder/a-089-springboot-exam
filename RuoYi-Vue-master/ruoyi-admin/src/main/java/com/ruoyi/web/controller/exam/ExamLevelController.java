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
import com.ruoyi.system.domain.ExamLevel;
import com.ruoyi.system.service.IExamLevelService;

/**
 * 等级Controller
 * 
 * @author ruoyi
 * @date 2025-01-13
 */
@RestController
@RequestMapping("/exam/level")
public class ExamLevelController extends BaseController
{
    @Autowired
    private IExamLevelService examLevelService;

    /**
     * 查询等级列表
     */
    @PreAuthorize("@ss.hasPermi('exam:level:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamLevel examLevel)
    {
        startPage();
        List<ExamLevel> list = examLevelService.selectExamLevelList(examLevel);
        return getDataTable(list);
    }

    /**
     * 根据岗位ID查询等级列表（不分页，用于下拉框）
     */
    @GetMapping("/listByPosition/{positionId}")
    public AjaxResult listByPosition(@PathVariable("positionId") Long positionId)
    {
        List<ExamLevel> list = examLevelService.selectExamLevelListByPositionId(positionId);
        return success(list);
    }

    /**
     * 查询所有启用的等级列表（不分页，用于下拉框）
     */
    @GetMapping("/listAll")
    public AjaxResult listAll()
    {
        List<ExamLevel> list = examLevelService.selectExamLevelListAll();
        return success(list);
    }

    /**
     * 导出等级列表
     */
    @PreAuthorize("@ss.hasPermi('exam:level:export')")
    @Log(title = "等级", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExamLevel examLevel)
    {
        List<ExamLevel> list = examLevelService.selectExamLevelList(examLevel);
        ExcelUtil<ExamLevel> util = new ExcelUtil<ExamLevel>(ExamLevel.class);
        util.exportExcel(response, list, "等级数据");
    }

    /**
     * 获取等级详细信息
     */
    @PreAuthorize("@ss.hasPermi('exam:level:query')")
    @GetMapping(value = "/{levelId}")
    public AjaxResult getInfo(@PathVariable("levelId") Long levelId)
    {
        return success(examLevelService.selectExamLevelByLevelId(levelId));
    }

    /**
     * 新增等级
     */
    @PreAuthorize("@ss.hasPermi('exam:level:add')")
    @Log(title = "等级", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ExamLevel examLevel)
    {
        examLevel.setCreateBy(getUsername());
        return toAjax(examLevelService.insertExamLevel(examLevel));
    }

    /**
     * 修改等级
     */
    @PreAuthorize("@ss.hasPermi('exam:level:edit')")
    @Log(title = "等级", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ExamLevel examLevel)
    {
        examLevel.setUpdateBy(getUsername());
        return toAjax(examLevelService.updateExamLevel(examLevel));
    }

    /**
     * 删除等级
     */
    @PreAuthorize("@ss.hasPermi('exam:level:remove')")
    @Log(title = "等级", businessType = BusinessType.DELETE)
    @DeleteMapping("/{levelIds}")
    public AjaxResult remove(@PathVariable Long[] levelIds)
    {
        return toAjax(examLevelService.deleteExamLevelByLevelIds(levelIds));
    }
}







