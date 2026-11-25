package com.ruoyi.system.service.impl;

import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.domain.ExamWrongQuestion;
import com.ruoyi.system.mapper.ExamQuestionMapper;
import com.ruoyi.system.mapper.ExamWrongQuestionMapper;
import com.ruoyi.system.service.IExamWrongQuestionService;

/**
 * 错题集Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@Service
public class ExamWrongQuestionServiceImpl implements IExamWrongQuestionService 
{
    @Autowired
    private ExamWrongQuestionMapper examWrongQuestionMapper;

    @Autowired
    private ExamQuestionMapper examQuestionMapper;

    /**
     * 查询错题集
     * 
     * @param id 错题集主键
     * @return 错题集
     */
    @Override
    public ExamWrongQuestion selectExamWrongQuestionById(Long id)
    {
        ExamWrongQuestion wrongQuestion = examWrongQuestionMapper.selectExamWrongQuestionById(id);
        if (wrongQuestion != null) {
            // 加载试题信息
            ExamQuestion question = examQuestionMapper.selectExamQuestionByQuestionId(wrongQuestion.getQuestionId());
            wrongQuestion.setQuestion(question);
        }
        return wrongQuestion;
    }

    /**
     * 查询错题集列表
     * 
     * @param examWrongQuestion 错题集
     * @return 错题集
     */
    @Override
    public List<ExamWrongQuestion> selectExamWrongQuestionList(ExamWrongQuestion examWrongQuestion)
    {
        List<ExamWrongQuestion> list = examWrongQuestionMapper.selectExamWrongQuestionList(examWrongQuestion);
        // 加载试题信息
        for (ExamWrongQuestion wrongQuestion : list) {
            ExamQuestion question = examQuestionMapper.selectExamQuestionByQuestionId(wrongQuestion.getQuestionId());
            wrongQuestion.setQuestion(question);
        }
        return list;
    }

    /**
     * 根据用户ID查询错题集列表
     * 
     * @param userId 用户ID
     * @return 错题集集合
     */
    @Override
    public List<ExamWrongQuestion> selectExamWrongQuestionListByUserId(Long userId)
    {
        ExamWrongQuestion examWrongQuestion = new ExamWrongQuestion();
        examWrongQuestion.setUserId(userId);
        return selectExamWrongQuestionList(examWrongQuestion);
    }

    /**
     * 添加错题
     * 
     * @param userId 用户ID
     * @param questionId 试题ID
     * @param wrongAnswer 错误答案
     * @return 结果
     */
    @Override
    public int addWrongQuestion(Long userId, Long questionId, String wrongAnswer)
    {
        // 检查是否已存在
        ExamWrongQuestion exist = examWrongQuestionMapper.selectExamWrongQuestionByUserIdAndQuestionId(userId, questionId);
        
        if (exist != null) {
            // 更新错误次数和时间
            exist.setWrongCount(exist.getWrongCount() + 1);
            exist.setLastWrongTime(new Date());
            exist.setWrongAnswer(wrongAnswer);
            exist.setIsMastered("0"); // 重新标记为未掌握
            return examWrongQuestionMapper.updateExamWrongQuestion(exist);
        } else {
            // 新增错题
            ExamWrongQuestion wrongQuestion = new ExamWrongQuestion();
            wrongQuestion.setUserId(userId);
            wrongQuestion.setQuestionId(questionId);
            wrongQuestion.setWrongAnswer(wrongAnswer);
            wrongQuestion.setWrongCount(1);
            wrongQuestion.setLastWrongTime(new Date());
            wrongQuestion.setIsMastered("0");
            return examWrongQuestionMapper.insertExamWrongQuestion(wrongQuestion);
        }
    }

    /**
     * 标记已掌握
     * 
     * @param id 错题集主键
     * @return 结果
     */
    @Override
    public int markAsMastered(Long id)
    {
        ExamWrongQuestion wrongQuestion = examWrongQuestionMapper.selectExamWrongQuestionById(id);
        if (wrongQuestion != null) {
            wrongQuestion.setIsMastered("1");
            return examWrongQuestionMapper.updateExamWrongQuestion(wrongQuestion);
        }
        return 0;
    }

    /**
     * 新增错题集
     * 
     * @param examWrongQuestion 错题集
     * @return 结果
     */
    @Override
    public int insertExamWrongQuestion(ExamWrongQuestion examWrongQuestion)
    {
        return examWrongQuestionMapper.insertExamWrongQuestion(examWrongQuestion);
    }

    /**
     * 修改错题集
     * 
     * @param examWrongQuestion 错题集
     * @return 结果
     */
    @Override
    public int updateExamWrongQuestion(ExamWrongQuestion examWrongQuestion)
    {
        return examWrongQuestionMapper.updateExamWrongQuestion(examWrongQuestion);
    }

    /**
     * 批量删除错题集
     * 
     * @param ids 需要删除的错题集主键
     * @return 结果
     */
    @Override
    public int deleteExamWrongQuestionByIds(Long[] ids)
    {
        return examWrongQuestionMapper.deleteExamWrongQuestionByIds(ids);
    }

    /**
     * 删除错题集信息
     * 
     * @param id 错题集主键
     * @return 结果
     */
    @Override
    public int deleteExamWrongQuestionById(Long id)
    {
        return examWrongQuestionMapper.deleteExamWrongQuestionById(id);
    }
}









