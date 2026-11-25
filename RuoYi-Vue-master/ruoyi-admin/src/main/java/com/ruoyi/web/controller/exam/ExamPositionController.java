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
import com.ruoyi.system.domain.ExamPosition;
import com.ruoyi.system.service.IExamPositionService;

/**
 * 岗位Controller
 * 
 * @author ruoyi
 * @date 2025-01-13
 */
@RestController
@RequestMapping("/exam/position")
public class ExamPositionController extends BaseController
{
    @Autowired
    private IExamPositionService examPositionService;

    /**
     * 查询岗位列表
     */
    @PreAuthorize("@ss.hasPermi('exam:position:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamPosition examPosition)
    {
        startPage();
        List<ExamPosition> list = examPositionService.selectExamPositionList(examPosition);
        return getDataTable(list);
    }

    /**
     * 查询所有启用的岗位列表（不分页，用于下拉框）
     */
    @GetMapping("/listAll")
    public AjaxResult listAll()
    {
        List<ExamPosition> list = examPositionService.selectExamPositionListAll();
        return success(list);
    }

    /**
     * 导出岗位列表
     */
    @PreAuthorize("@ss.hasPermi('exam:position:export')")
    @Log(title = "岗位", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExamPosition examPosition)
    {
        List<ExamPosition> list = examPositionService.selectExamPositionList(examPosition);
        ExcelUtil<ExamPosition> util = new ExcelUtil<ExamPosition>(ExamPosition.class);
        util.exportExcel(response, list, "岗位数据");
    }

    /**
     * 获取岗位详细信息
     */
    @PreAuthorize("@ss.hasPermi('exam:position:query')")
    @GetMapping(value = "/{positionId}")
    public AjaxResult getInfo(@PathVariable("positionId") Long positionId)
    {
        return success(examPositionService.selectExamPositionByPositionId(positionId));
    }

    /**
     * 新增岗位
     */
    @PreAuthorize("@ss.hasPermi('exam:position:add')")
    @Log(title = "岗位", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ExamPosition examPosition)
    {
        examPosition.setCreateBy(getUsername());
        return toAjax(examPositionService.insertExamPosition(examPosition));
    }

    /**
     * 修改岗位
     */
    @PreAuthorize("@ss.hasPermi('exam:position:edit')")
    @Log(title = "岗位", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ExamPosition examPosition)
    {
        examPosition.setUpdateBy(getUsername());
        return toAjax(examPositionService.updateExamPosition(examPosition));
    }

    /**
     * 删除岗位
     */
    @PreAuthorize("@ss.hasPermi('exam:position:remove')")
    @Log(title = "岗位", businessType = BusinessType.DELETE)
    @DeleteMapping("/{positionIds}")
    public AjaxResult remove(@PathVariable Long[] positionIds)
    {
        return toAjax(examPositionService.deleteExamPositionByPositionIds(positionIds));
    }
}







