package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamAnswer;

/**
 * 考试答案Service接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface IExamAnswerService 
{
    /**
     * 查询考试答案
     * 
     * @param answerId 考试答案主键
     * @return 考试答案
     */
    public ExamAnswer selectExamAnswerByAnswerId(Long answerId);

    /**
     * 查询考试答案列表
     * 
     * @param examAnswer 考试答案
     * @return 考试答案集合
     */
    public List<ExamAnswer> selectExamAnswerList(ExamAnswer examAnswer);

    /**
     * 根据记录ID查询答案列表
     * 
     * @param recordId 记录ID
     * @return 考试答案集合
     */
    public List<ExamAnswer> selectExamAnswerListByRecordId(Long recordId);

    /**
     * 根据记录ID和试题ID查询答案
     * 
     * @param recordId 记录ID
     * @param questionId 试题ID
     * @return 考试答案
     */
    public ExamAnswer selectExamAnswerByRecordIdAndQuestionId(Long recordId, Long questionId);

    /**
     * 保存答案（单个）
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    public int saveAnswer(ExamAnswer examAnswer);

    /**
     * 批量保存答案
     * 
     * @param answerList 答案列表
     * @return 结果
     */
    public int batchSaveAnswer(List<ExamAnswer> answerList);

    /**
     * 自动判分（理论题）
     * 
     * @param recordId 记录ID
     * @return 理论题得分
     */
    public java.math.BigDecimal autoGradeTheoryQuestions(Long recordId);

    /**
     * 新增考试答案
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    public int insertExamAnswer(ExamAnswer examAnswer);

    /**
     * 修改考试答案
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    public int updateExamAnswer(ExamAnswer examAnswer);

    /**
     * 批量删除考试答案
     * 
     * @param answerIds 需要删除的考试答案主键集合
     * @return 结果
     */
    public int deleteExamAnswerByAnswerIds(Long[] answerIds);

    /**
     * 删除考试答案信息
     * 
     * @param answerId 考试答案主键
     * @return 结果
     */
    public int deleteExamAnswerByAnswerId(Long answerId);

    /**
     * 根据记录ID删除答案
     * 
     * @param recordId 记录ID
     * @return 结果
     */
    public int deleteExamAnswerByRecordId(Long recordId);
}

