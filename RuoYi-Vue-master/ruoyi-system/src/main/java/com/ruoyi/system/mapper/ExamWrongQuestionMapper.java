package com.ruoyi.system.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.system.domain.ExamWrongQuestion;

/**
 * 错题集Mapper接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface ExamWrongQuestionMapper 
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
     * 根据用户ID和试题ID查询错题
     * 
     * @param userId 用户ID
     * @param questionId 试题ID
     * @return 错题集
     */
    public ExamWrongQuestion selectExamWrongQuestionByUserIdAndQuestionId(@Param("userId") Long userId, @Param("questionId") Long questionId);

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
     * 删除错题集
     * 
     * @param id 错题集主键
     * @return 结果
     */
    public int deleteExamWrongQuestionById(Long id);

    /**
     * 批量删除错题集
     * 
     * @param ids 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteExamWrongQuestionByIds(Long[] ids);

    /**
     * 根据用户ID删除错题集
     * 
     * @param userId 用户ID
     * @return 结果
     */
    public int deleteExamWrongQuestionByUserId(Long userId);
}








