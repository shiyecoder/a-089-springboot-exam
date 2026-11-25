package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamQuestion;

/**
 * 试题Service接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface IExamQuestionService 
{
    /**
     * 查询试题
     * 
     * @param questionId 试题主键
     * @return 试题
     */
    public ExamQuestion selectExamQuestionByQuestionId(Long questionId);

    /**
     * 查询试题列表
     * 
     * @param examQuestion 试题
     * @return 试题集合
     */
    public List<ExamQuestion> selectExamQuestionList(ExamQuestion examQuestion);

    /**
     * 根据等级ID查询试题列表
     * 
     * @param levelId 等级ID
     * @return 试题集合
     */
    public List<ExamQuestion> selectExamQuestionListByLevelId(Long levelId);

    /**
     * 根据岗位ID查询试题列表
     * 
     * @param positionId 岗位ID
     * @return 试题集合
     */
    public List<ExamQuestion> selectExamQuestionListByPositionId(Long positionId);

    /**
     * 根据章节ID查询试题列表
     * 
     * @param chapterId 章节ID
     * @return 试题集合
     */
    public List<ExamQuestion> selectExamQuestionListByChapterId(Long chapterId);

    /**
     * 随机查询试题列表（用于随机练习）
     * 
     * @param examQuestion 试题
     * @param limit 数量限制
     * @return 试题集合
     */
    public List<ExamQuestion> selectExamQuestionListRandom(ExamQuestion examQuestion, Integer limit);

    /**
     * 新增试题
     * 
     * @param examQuestion 试题
     * @return 结果
     */
    public int insertExamQuestion(ExamQuestion examQuestion);

    /**
     * 修改试题
     * 
     * @param examQuestion 试题
     * @return 结果
     */
    public int updateExamQuestion(ExamQuestion examQuestion);

    /**
     * 批量删除试题
     * 
     * @param questionIds 需要删除的试题主键集合
     * @return 结果
     */
    public int deleteExamQuestionByQuestionIds(Long[] questionIds);

    /**
     * 删除试题信息
     * 
     * @param questionId 试题主键
     * @return 结果
     */
    public int deleteExamQuestionByQuestionId(Long questionId);
}



