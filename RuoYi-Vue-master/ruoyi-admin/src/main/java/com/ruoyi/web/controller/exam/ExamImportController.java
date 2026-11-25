package com.ruoyi.web.controller.exam;

import java.io.IOException;
import java.net.URLEncoder;
import java.util.List;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.multipart.MultipartFile;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.domain.ExamCategory;
import com.ruoyi.system.domain.ExamChapter;
import com.ruoyi.system.service.IExamQuestionService;
import com.ruoyi.system.service.IExamCategoryService;
import com.ruoyi.system.service.IExamChapterService;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.Row;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.ss.usermodel.DataValidation;
import org.apache.poi.ss.usermodel.DataValidationConstraint;
import org.apache.poi.ss.usermodel.DataValidationHelper;
import org.apache.poi.ss.util.CellRangeAddressList;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;

/**
 * 题库导入Controller（管理员端）
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/import")
public class ExamImportController extends BaseController
{
    @Autowired
    private IExamQuestionService examQuestionService;

    @Autowired
    private IExamCategoryService examCategoryService;

    @Autowired
    private IExamChapterService examChapterService;

    /**
     * 导入试题数据
     */
    @PreAuthorize("@ss.hasPermi('exam:question:import')")
    @Log(title = "试题管理", businessType = BusinessType.IMPORT)
    @PostMapping("/importData")
    public AjaxResult importData(
        @RequestParam("file") MultipartFile file,
        @RequestParam(value = "updateSupport", defaultValue = "false") boolean updateSupport,
        @RequestParam(value = "categoryId", required = false) Long categoryId) throws Exception
    {
        ExcelUtil<ExamQuestion> util = new ExcelUtil<ExamQuestion>(ExamQuestion.class);
        List<ExamQuestion> questionList = util.importExcel(file.getInputStream());
        
        String operName = getUsername();
        String message = importQuestions(questionList, updateSupport, operName, categoryId);
        return success(message);
    }

    /**
     * 下载导入模板
     */
    @PostMapping("/importTemplate")
    public void importTemplate(HttpServletResponse response,
                               @RequestParam(value = "withDict", defaultValue = "false") boolean withDict)
    {
        if (!withDict)
        {
            ExcelUtil<ExamQuestion> util = new ExcelUtil<ExamQuestion>(ExamQuestion.class);
            util.importTemplateExcel(response, "试题数据");
            return;
        }

        writeTemplateWithDropdown(response);
    }

    /**
     * 自定义模板：携带分类/章节下拉
     */
    private void writeTemplateWithDropdown(HttpServletResponse response)
    {
        List<ExamCategory> categories = examCategoryService.selectExamCategoryList(new ExamCategory());
        List<ExamChapter> chapters = examChapterService.selectExamChapterList(new ExamChapter());

        // 仅取有效分类与章节的ID列表（字符串形式，便于下拉约束）
        List<String> categoryNames = categories.stream()
                .map(c -> c.getCategoryName())
                .collect(Collectors.toList());
        List<String> chapterNames = chapters.stream()
                .map(ExamChapter::getChapterName)
                .collect(Collectors.toList());

        try (Workbook wb = new XSSFWorkbook())
        {
            // 主表
            Sheet sheet = wb.createSheet("试题数据");
            String[] headers = new String[] {
                "题型(1单选 2多选 3判断 4简答)",
                "题目标题",
                "所属分类（名称下拉）",
                "所属分类ID",
                "所属章节（名称下拉）",
                "所属章节ID",
                "难度(1简单 2中等 3困难)",
                "分值",
                "正确答案",
                "解析",
                "状态(0正常 1停用)"
            };
            Row head = sheet.createRow(0);
            for (int i = 0; i < headers.length; i++)
            {
                Cell cell = head.createCell(i);
                cell.setCellValue(headers[i]);
                sheet.setColumnWidth(i, 22 * 256);
            }

            // 示例行，方便用户理解格式（1:单选，2:多选，3:判断，4:简答）
            int sampleStartRow = 1;
            // 单选
            Row sample1 = sheet.createRow(sampleStartRow);
            sample1.createCell(0).setCellValue("1");
            sample1.createCell(1).setCellValue("单选题示例：下列哪项为正确答案？");
            sample1.createCell(2).setCellValue(categoryNames.isEmpty() ? "" : categoryNames.get(0));
            sample1.createCell(3).setCellFormula("IF(C" + (sampleStartRow + 1) + "=\"\",\"\",VLOOKUP(C" + (sampleStartRow + 1) + ",'分类字典'!$A$2:$B$" + (categories.size() + 1) + ",2,FALSE))");
            sample1.createCell(4).setCellValue(chapterNames.isEmpty() ? "" : chapterNames.get(0));
            sample1.createCell(5).setCellFormula("IF(E" + (sampleStartRow + 1) + "=\"\",\"\",VLOOKUP(E" + (sampleStartRow + 1) + ",'章节字典'!$A$2:$B$" + (chapters.size() + 1) + ",2,FALSE))");
            sample1.createCell(6).setCellValue("1");
            sample1.createCell(7).setCellValue("1");
            sample1.createCell(8).setCellValue("A");
            sample1.createCell(9).setCellValue("单选题示例解析");
            sample1.createCell(10).setCellValue("0");

            // 多选
            Row sample2 = sheet.createRow(sampleStartRow + 1);
            sample2.createCell(0).setCellValue("2");
            sample2.createCell(1).setCellValue("多选题示例：以下哪些是正确答案？（用逗号分隔选项标识）");
            sample2.createCell(2).setCellValue(categoryNames.size() > 1 ? categoryNames.get(1) : (categoryNames.isEmpty() ? "" : categoryNames.get(0)));
            sample2.createCell(3).setCellFormula("IF(C" + (sampleStartRow + 2) + "=\"\",\"\",VLOOKUP(C" + (sampleStartRow + 2) + ",'分类字典'!$A$2:$B$" + (categories.size() + 1) + ",2,FALSE))");
            sample2.createCell(4).setCellValue(chapterNames.size() > 1 ? chapterNames.get(1) : (chapterNames.isEmpty() ? "" : chapterNames.get(0)));
            sample2.createCell(5).setCellFormula("IF(E" + (sampleStartRow + 2) + "=\"\",\"\",VLOOKUP(E" + (sampleStartRow + 2) + ",'章节字典'!$A$2:$B$" + (chapters.size() + 1) + ",2,FALSE))");
            sample2.createCell(6).setCellValue("2");
            sample2.createCell(7).setCellValue("2");
            sample2.createCell(8).setCellValue("A,B");
            sample2.createCell(9).setCellValue("多选题示例解析");
            sample2.createCell(10).setCellValue("0");

            // 判断
            Row sample3 = sheet.createRow(sampleStartRow + 2);
            sample3.createCell(0).setCellValue("3");
            sample3.createCell(1).setCellValue("判断题示例：此陈述是否正确？");
            sample3.createCell(2).setCellValue(categoryNames.size() > 2 ? categoryNames.get(2) : (categoryNames.isEmpty() ? "" : categoryNames.get(0)));
            sample3.createCell(3).setCellFormula("IF(C" + (sampleStartRow + 3) + "=\"\",\"\",VLOOKUP(C" + (sampleStartRow + 3) + ",'分类字典'!$A$2:$B$" + (categories.size() + 1) + ",2,FALSE))");
            sample3.createCell(4).setCellValue(chapterNames.size() > 2 ? chapterNames.get(2) : (chapterNames.isEmpty() ? "" : chapterNames.get(0)));
            sample3.createCell(5).setCellFormula("IF(E" + (sampleStartRow + 3) + "=\"\",\"\",VLOOKUP(E" + (sampleStartRow + 3) + ",'章节字典'!$A$2:$B$" + (chapters.size() + 1) + ",2,FALSE))");
            sample3.createCell(6).setCellValue("1");
            sample3.createCell(7).setCellValue("1");
            sample3.createCell(8).setCellValue("true/false 或 1/0");
            sample3.createCell(9).setCellValue("判断题示例解析");
            sample3.createCell(10).setCellValue("0");

            // 简答
            Row sample4 = sheet.createRow(sampleStartRow + 3);
            sample4.createCell(0).setCellValue("4");
            sample4.createCell(1).setCellValue("简答题示例：请简述关键要点。");
            sample4.createCell(2).setCellValue(categoryNames.size() > 3 ? categoryNames.get(3) : (categoryNames.isEmpty() ? "" : categoryNames.get(0)));
            sample4.createCell(3).setCellFormula("IF(C" + (sampleStartRow + 4) + "=\"\",\"\",VLOOKUP(C" + (sampleStartRow + 4) + ",'分类字典'!$A$2:$B$" + (categories.size() + 1) + ",2,FALSE))");
            sample4.createCell(4).setCellValue(chapterNames.size() > 3 ? chapterNames.get(3) : (chapterNames.isEmpty() ? "" : chapterNames.get(0)));
            sample4.createCell(5).setCellFormula("IF(E" + (sampleStartRow + 4) + "=\"\",\"\",VLOOKUP(E" + (sampleStartRow + 4) + ",'章节字典'!$A$2:$B$" + (chapters.size() + 1) + ",2,FALSE))");
            sample4.createCell(6).setCellValue("2");
            sample4.createCell(7).setCellValue("5");
            sample4.createCell(8).setCellValue("参考答案示例（简答）");
            sample4.createCell(9).setCellValue("简答题示例解析");
            sample4.createCell(10).setCellValue("0");

            // 数据验证（下拉）: 分类ID -> 第3列, 章节ID -> 第4列
            DataValidationHelper helper = sheet.getDataValidationHelper();
            // 分类字典
            Sheet categoryDict = wb.createSheet("分类字典");
            Row cHead = categoryDict.createRow(0);
            cHead.createCell(0).setCellValue("分类名称");
            cHead.createCell(1).setCellValue("分类ID");
            cHead.createCell(2).setCellValue("分类类型(1岗位/2等级)");
            int cRow = 1;
            for (ExamCategory c : categories)
            {
                Row r = categoryDict.createRow(cRow++);
                r.createCell(0).setCellValue(c.getCategoryName());
                r.createCell(1).setCellValue(c.getCategoryId());
                r.createCell(2).setCellValue(c.getCategoryType());
            }

            // 章节字典
            Sheet chapterDict = wb.createSheet("章节字典");
            Row chHead = chapterDict.createRow(0);
            chHead.createCell(0).setCellValue("章节名称");
            chHead.createCell(1).setCellValue("章节ID");
            chHead.createCell(2).setCellValue("所属等级ID");
            int chRow = 1;
            for (ExamChapter ch : chapters)
            {
                Row r = chapterDict.createRow(chRow++);
                r.createCell(0).setCellValue(ch.getChapterName());
                r.createCell(1).setCellValue(ch.getChapterId());
                r.createCell(2).setCellValue(ch.getLevelId());
            }

            // 创建名称管理的下拉源，避免超出255字符限制
            if (!categoryNames.isEmpty())
            {
                String categoryRange = "'分类字典'!$A$2:$A$" + (categories.size() + 1);
                org.apache.poi.ss.usermodel.Name catName = wb.createName();
                catName.setNameName("categoryList");
                catName.setRefersToFormula(categoryRange);

                DataValidationConstraint categoryConstraint = helper.createFormulaListConstraint("categoryList");
                CellRangeAddressList addr = new CellRangeAddressList(1, 5000, 2, 2);
                DataValidation validation = helper.createValidation(categoryConstraint, addr);
                validation.setSuppressDropDownArrow(true);
                sheet.addValidationData(validation);
            }
            if (!chapterNames.isEmpty())
            {
                String chapterRange = "'章节字典'!$A$2:$A$" + (chapters.size() + 1);
                org.apache.poi.ss.usermodel.Name chName = wb.createName();
                chName.setNameName("chapterList");
                chName.setRefersToFormula(chapterRange);

                DataValidationConstraint chapterConstraint = helper.createFormulaListConstraint("chapterList");
                CellRangeAddressList addr = new CellRangeAddressList(1, 5000, 4, 4);
                DataValidation validation = helper.createValidation(chapterConstraint, addr);
                validation.setSuppressDropDownArrow(true);
                sheet.addValidationData(validation);
            }

            String fileName = URLEncoder.encode("question_template_with_dict.xlsx", "UTF-8");
            response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
            response.setCharacterEncoding("utf-8");
            response.setHeader("Content-disposition", "attachment;filename=" + fileName);
            wb.write(response.getOutputStream());
        }
        catch (IOException e)
        {
            throw new RuntimeException("导出试题导入模板失败", e);
        }
    }

    /**
     * 导入试题
     */
    private String importQuestions(List<ExamQuestion> questionList, Boolean updateSupport, String operName, Long categoryId)
    {
        if (questionList == null || questionList.isEmpty())
        {
            throw new RuntimeException("导入试题数据不能为空！");
        }
        
        int successNum = 0;
        int failureNum = 0;
        StringBuilder successMsg = new StringBuilder();
        StringBuilder failureMsg = new StringBuilder();
        
        for (ExamQuestion question : questionList)
        {
            try
            {
                // 如果指定了分类ID（此处兼容旧参数，视为等级ID），则使用指定的等级
                if (categoryId != null) {
                    question.setLevelId(categoryId);
                }
                
                // 验证必填字段（题型、标题、等级）
                if (question.getQuestionType() == null || question.getQuestionTitle() == null 
                    || question.getLevelId() == null) {
                    failureNum++;
                    failureMsg.append("<br/>" + failureNum + "、试题标题、题型、等级不能为空");
                    continue;
                }
                
                // 设置默认值
                if (question.getStatus() == null) {
                    question.setStatus("0");
                }
                if (question.getScore() == null) {
                    question.setScore(new java.math.BigDecimal("1.00"));
                }
                if (question.getDifficulty() == null) {
                    question.setDifficulty("1");
                }
                
                question.setCreateBy(operName);
                
                // 插入试题
                examQuestionService.insertExamQuestion(question);
                successNum++;
                successMsg.append("<br/>" + successNum + "、试题 " + question.getQuestionTitle() + " 导入成功");
            }
            catch (Exception e)
            {
                failureNum++;
                String msg = "<br/>" + failureNum + "、试题 " + (question.getQuestionTitle() != null ? question.getQuestionTitle() : "未知") + " 导入失败：";
                failureMsg.append(msg + e.getMessage());
            }
        }
        
        if (failureNum > 0)
        {
            failureMsg.insert(0, "很抱歉，导入失败！共 " + failureNum + " 条数据格式不正确，错误如下：");
            throw new RuntimeException(failureMsg.toString());
        }
        else
        {
            successMsg.insert(0, "恭喜您，数据已全部导入成功！共 " + successNum + " 条，数据如下：");
        }
        return successMsg.toString();
    }
}


