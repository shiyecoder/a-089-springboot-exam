package com.ruoyi.web.controller.exam;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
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
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.system.domain.ExamRecord;
import com.ruoyi.system.service.IExamRecordService;

/**
 * 考试记录Controller
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/record")
public class ExamRecordController extends BaseController
{
    @Autowired
    private IExamRecordService examRecordService;

    /**
     * 查询考试记录列表
     */
    @PreAuthorize("@ss.hasPermi('exam:record:list')")
    @GetMapping("/list")
    public TableDataInfo list(ExamRecord examRecord)
    {
        startPage();
        List<ExamRecord> list = examRecordService.selectExamRecordList(examRecord);
        return getDataTable(list);
    }

    /**
     * 查询当前用户的考试记录列表（考生端）
     */
    @GetMapping("/myList")
    public AjaxResult myList()
    {
        Long userId = SecurityUtils.getUserId();
        List<ExamRecord> list = examRecordService.selectExamRecordListByUserId(userId);
        return success(list);
    }

    /**
     * 开始考试（考生端）
     */
    @PostMapping("/start/{paperId}")
    public AjaxResult startExam(@PathVariable("paperId") Long paperId)
    {
        Long userId = SecurityUtils.getUserId();
        try {
            ExamRecord record = examRecordService.startExam(paperId, userId);
            return success(record);
        } catch (Exception e) {
            return error(e.getMessage());
        }
    }

    /**
     * 提交试卷（考生端）
     */
    @PostMapping("/submit/{recordId}")
    public AjaxResult submitExam(@PathVariable("recordId") Long recordId)
    {
        try {
            int result = examRecordService.submitExam(recordId);
            return toAjax(result);
        } catch (Exception e) {
            return error(e.getMessage());
        }
    }

    /**
     * 导出考试记录列表
     */
    @PreAuthorize("@ss.hasPermi('exam:record:export')")
    @Log(title = "考试记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ExamRecord examRecord)
    {
        List<ExamRecord> list = examRecordService.selectExamRecordList(examRecord);
        ExcelUtil<ExamRecord> util = new ExcelUtil<ExamRecord>(ExamRecord.class);
        util.exportExcel(response, list, "考试记录数据");
    }

    /**
     * 获取考试记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('exam:record:query')")
    @GetMapping(value = "/{recordId}")
    public AjaxResult getInfo(@PathVariable("recordId") Long recordId)
    {
        return success(examRecordService.selectExamRecordByRecordId(recordId));
    }

    /**
     * 删除考试记录
     */
    @PreAuthorize("@ss.hasPermi('exam:record:remove')")
    @Log(title = "考试记录", businessType = BusinessType.DELETE)
    @PostMapping("/remove/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        return toAjax(examRecordService.deleteExamRecordByRecordIds(recordIds));
    }
}









