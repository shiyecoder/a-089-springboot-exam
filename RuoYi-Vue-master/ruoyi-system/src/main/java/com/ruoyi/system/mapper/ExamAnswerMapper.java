package com.ruoyi.system.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.system.domain.ExamAnswer;

/**
 * 考试答案Mapper接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface ExamAnswerMapper 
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
    public ExamAnswer selectExamAnswerByRecordIdAndQuestionId(@Param("recordId") Long recordId, @Param("questionId") Long questionId);

    /**
     * 新增考试答案
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    public int insertExamAnswer(ExamAnswer examAnswer);

    /**
     * 批量新增考试答案
     * 
     * @param examAnswerList 答案列表
     * @return 结果
     */
    public int batchInsertExamAnswer(List<ExamAnswer> examAnswerList);

    /**
     * 修改考试答案
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    public int updateExamAnswer(ExamAnswer examAnswer);

    /**
     * 删除考试答案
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

    /**
     * 批量删除考试答案
     * 
     * @param answerIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteExamAnswerByAnswerIds(Long[] answerIds);
}







