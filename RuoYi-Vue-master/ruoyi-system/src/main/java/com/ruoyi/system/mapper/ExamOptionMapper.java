package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.ExamOption;

/**
 * 选项Mapper接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface ExamOptionMapper 
{
    /**
     * 查询选项
     * 
     * @param optionId 选项主键
     * @return 选项
     */
    public ExamOption selectExamOptionByOptionId(Long optionId);

    /**
     * 查询选项列表
     * 
     * @param examOption 选项
     * @return 选项集合
     */
    public List<ExamOption> selectExamOptionList(ExamOption examOption);

    /**
     * 根据试题ID查询选项列表
     * 
     * @param questionId 试题ID
     * @return 选项集合
     */
    public List<ExamOption> selectExamOptionListByQuestionId(Long questionId);

    /**
     * 新增选项
     * 
     * @param examOption 选项
     * @return 结果
     */
    public int insertExamOption(ExamOption examOption);

    /**
     * 批量新增选项
     * 
     * @param examOptionList 选项列表
     * @return 结果
     */
    public int batchInsertExamOption(List<ExamOption> examOptionList);

    /**
     * 修改选项
     * 
     * @param examOption 选项
     * @return 结果
     */
    public int updateExamOption(ExamOption examOption);

    /**
     * 删除选项
     * 
     * @param optionId 选项主键
     * @return 结果
     */
    public int deleteExamOptionByOptionId(Long optionId);

    /**
     * 根据试题ID删除选项
     * 
     * @param questionId 试题ID
     * @return 结果
     */
    public int deleteExamOptionByQuestionId(Long questionId);

    /**
     * 批量删除选项
     * 
     * @param optionIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteExamOptionByOptionIds(Long[] optionIds);
}









