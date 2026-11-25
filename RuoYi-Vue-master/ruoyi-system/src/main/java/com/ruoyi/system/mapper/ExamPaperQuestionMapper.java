package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.ExamPaperQuestion;

/**
 * 考试题目关联Mapper接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface ExamPaperQuestionMapper 
{
    /**
     * 查询考试题目关联列表
     * 
     * @param examPaperQuestion 考试题目关联
     * @return 考试题目关联集合
     */
    public List<ExamPaperQuestion> selectExamPaperQuestionList(ExamPaperQuestion examPaperQuestion);

    /**
     * 根据考试ID查询题目关联列表
     * 
     * @param paperId 考试ID
     * @return 考试题目关联集合
     */
    public List<ExamPaperQuestion> selectExamPaperQuestionListByPaperId(Long paperId);

    /**
     * 新增考试题目关联
     * 
     * @param examPaperQuestion 考试题目关联
     * @return 结果
     */
    public int insertExamPaperQuestion(ExamPaperQuestion examPaperQuestion);

    /**
     * 批量新增考试题目关联
     * 
     * @param examPaperQuestionList 关联列表
     * @return 结果
     */
    public int batchInsertExamPaperQuestion(List<ExamPaperQuestion> examPaperQuestionList);

    /**
     * 删除考试题目关联
     * 
     * @param id 主键ID
     * @return 结果
     */
    public int deleteExamPaperQuestionById(Long id);

    /**
     * 根据考试ID删除题目关联
     * 
     * @param paperId 考试ID
     * @return 结果
     */
    public int deleteExamPaperQuestionByPaperId(Long paperId);

    /**
     * 批量删除考试题目关联
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteExamPaperQuestionByIds(Long[] ids);
}









