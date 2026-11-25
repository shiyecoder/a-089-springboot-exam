package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamWrongQuestion;

/**
 * 错题集Service接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface IExamWrongQuestionService 
{
    /**
     * 查询错题集
     * 
     * @param id 错题集主键
     * @return 错题集
     */
    public ExamWrongQuestion selectExamWrongQuestionById(Long id);

    /**
     * 查询错题集列表
     * 
     * @param examWrongQuestion 错题集
     * @return 错题集集合
     */
    public List<ExamWrongQuestion> selectExamWrongQuestionList(ExamWrongQuestion examWrongQuestion);

    /**
     * 根据用户ID查询错题集列表
     * 
     * @param userId 用户ID
     * @return 错题集集合
     */
    public List<ExamWrongQuestion> selectExamWrongQuestionListByUserId(Long userId);

    /**
     * 添加错题
     * 
     * @param userId 用户ID
     * @param questionId 试题ID
     * @param wrongAnswer 错误答案
     * @return 结果
     */
    public int addWrongQuestion(Long userId, Long questionId, String wrongAnswer);

    /**
     * 标记已掌握
     * 
     * @param id 错题集主键
     * @return 结果
     */
    public int markAsMastered(Long id);

    /**
     * 新增错题集
     * 
     * @param examWrongQuestion 错题集
     * @return 结果
     */
    public int insertExamWrongQuestion(ExamWrongQuestion examWrongQuestion);

    /**
     * 修改错题集
     * 
     * @param examWrongQuestion 错题集
     * @return 结果
     */
    public int updateExamWrongQuestion(ExamWrongQuestion examWrongQuestion);

    /**
     * 批量删除错题集
     * 
     * @param ids 需要删除的错题集主键集合
     * @return 结果
     */
    public int deleteExamWrongQuestionByIds(Long[] ids);

    /**
     * 删除错题集信息
     * 
     * @param id 错题集主键
     * @return 结果
     */
    public int deleteExamWrongQuestionById(Long id);
}









