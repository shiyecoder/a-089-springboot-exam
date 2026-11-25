package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.alibaba.fastjson2.JSON;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.system.domain.ExamAnswer;
import com.ruoyi.system.domain.ExamOption;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.mapper.ExamAnswerMapper;
import com.ruoyi.system.mapper.ExamOptionMapper;
import com.ruoyi.system.mapper.ExamQuestionMapper;
import com.ruoyi.system.service.IExamAnswerService;

/**
 * 考试答案Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@Service
public class ExamAnswerServiceImpl implements IExamAnswerService 
{
    @Autowired
    private ExamAnswerMapper examAnswerMapper;

    @Autowired
    private ExamQuestionMapper examQuestionMapper;

    @Autowired
    private ExamOptionMapper examOptionMapper;

    /**
     * 查询考试答案
     * 
     * @param answerId 考试答案主键
     * @return 考试答案
     */
    @Override
    public ExamAnswer selectExamAnswerByAnswerId(Long answerId)
    {
        ExamAnswer answer = examAnswerMapper.selectExamAnswerByAnswerId(answerId);
        if (answer != null) {
            // 加载试题信息
            ExamQuestion question = examQuestionMapper.selectExamQuestionByQuestionId(answer.getQuestionId());
            answer.setQuestion(question);
        }
        return answer;
    }

    /**
     * 查询考试答案列表
     * 
     * @param examAnswer 考试答案
     * @return 考试答案
     */
    @Override
    public List<ExamAnswer> selectExamAnswerList(ExamAnswer examAnswer)
    {
        List<ExamAnswer> list = examAnswerMapper.selectExamAnswerList(examAnswer);
        // 加载试题信息
        for (ExamAnswer answer : list) {
            ExamQuestion question = examQuestionMapper.selectExamQuestionByQuestionId(answer.getQuestionId());
            answer.setQuestion(question);
        }
        return list;
    }

    /**
     * 根据记录ID查询答案列表
     * 
     * @param recordId 记录ID
     * @return 考试答案集合
     */
    @Override
    public List<ExamAnswer> selectExamAnswerListByRecordId(Long recordId)
    {
        ExamAnswer examAnswer = new ExamAnswer();
        examAnswer.setRecordId(recordId);
        return selectExamAnswerList(examAnswer);
    }

    /**
     * 根据记录ID和试题ID查询答案
     * 
     * @param recordId 记录ID
     * @param questionId 试题ID
     * @return 考试答案
     */
    @Override
    public ExamAnswer selectExamAnswerByRecordIdAndQuestionId(Long recordId, Long questionId)
    {
        return examAnswerMapper.selectExamAnswerByRecordIdAndQuestionId(recordId, questionId);
    }

    /**
     * 保存答案（单个）
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    @Override
    public int saveAnswer(ExamAnswer examAnswer)
    {
        // 检查是否已存在答案
        ExamAnswer existAnswer = examAnswerMapper.selectExamAnswerByRecordIdAndQuestionId(
            examAnswer.getRecordId(), examAnswer.getQuestionId());
        
        if (existAnswer != null) {
            // 更新答案
            examAnswer.setAnswerId(existAnswer.getAnswerId());
            return examAnswerMapper.updateExamAnswer(examAnswer);
        } else {
            // 新增答案
            return examAnswerMapper.insertExamAnswer(examAnswer);
        }
    }

    /**
     * 批量保存答案
     * 
     * @param answerList 答案列表
     * @return 结果
     */
    @Override
    @Transactional
    public int batchSaveAnswer(List<ExamAnswer> answerList)
    {
        int count = 0;
        for (ExamAnswer answer : answerList) {
            count += saveAnswer(answer);
        }
        return count;
    }

    /**
     * 自动判分（理论题）
     * 
     * @param recordId 记录ID
     * @return 理论题得分
     */
    @Override
    @Transactional
    public BigDecimal autoGradeTheoryQuestions(Long recordId)
    {
        List<ExamAnswer> answerList = selectExamAnswerListByRecordId(recordId);
        BigDecimal totalScore = BigDecimal.ZERO;

        for (ExamAnswer answer : answerList) {
            ExamQuestion question = examQuestionMapper.selectExamQuestionByQuestionId(answer.getQuestionId());
            if (question == null) {
                continue;
            }

            // 只判分理论题（单选、多选、判断）
            String questionType = question.getQuestionType();
            if ("1".equals(questionType) || "2".equals(questionType) || "3".equals(questionType)) {
                boolean isCorrect = checkAnswer(question, answer.getAnswerContent());
                answer.setIsCorrect(isCorrect ? "1" : "0");
                
                if (isCorrect) {
                    // 获取该题分值（从考试题目关联表或试题表）
                    BigDecimal score = question.getScore();
                    if (score == null) {
                        score = BigDecimal.ZERO;
                    }
                    answer.setScore(score);
                    totalScore = totalScore.add(score);
                } else {
                    answer.setScore(BigDecimal.ZERO);
                }
                
                // 更新答案
                examAnswerMapper.updateExamAnswer(answer);
            }
        }

        return totalScore;
    }

    /**
     * 检查答案是否正确
     * 
     * @param question 试题
     * @param userAnswer 用户答案
     * @return 是否正确
     */
    private boolean checkAnswer(ExamQuestion question, String userAnswer)
    {
        if (StringUtils.isEmpty(userAnswer) || StringUtils.isEmpty(question.getAnswer())) {
            return false;
        }

        String questionType = question.getQuestionType();
        
        if ("1".equals(questionType)) {
            // 单选题：答案完全匹配
            return question.getAnswer().trim().equals(userAnswer.trim());
        } else if ("2".equals(questionType)) {
            // 多选题：答案集合完全匹配（顺序无关）
            try {
                List<String> correctAnswers = JSON.parseArray(question.getAnswer(), String.class);
                List<String> userAnswers = JSON.parseArray(userAnswer, String.class);
                
                if (correctAnswers.size() != userAnswers.size()) {
                    return false;
                }
                
                // 转换为集合比较（忽略顺序）
                java.util.Set<String> correctSet = new java.util.HashSet<>(correctAnswers);
                java.util.Set<String> userSet = new java.util.HashSet<>(userAnswers);
                return correctSet.equals(userSet);
            } catch (Exception e) {
                return false;
            }
        } else if ("3".equals(questionType)) {
            // 判断题：答案完全匹配
            return question.getAnswer().trim().equals(userAnswer.trim());
        }
        
        return false;
    }

    /**
     * 新增考试答案
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    @Override
    public int insertExamAnswer(ExamAnswer examAnswer)
    {
        return examAnswerMapper.insertExamAnswer(examAnswer);
    }

    /**
     * 修改考试答案
     * 
     * @param examAnswer 考试答案
     * @return 结果
     */
    @Override
    public int updateExamAnswer(ExamAnswer examAnswer)
    {
        return examAnswerMapper.updateExamAnswer(examAnswer);
    }

    /**
     * 批量删除考试答案
     * 
     * @param answerIds 需要删除的考试答案主键
     * @return 结果
     */
    @Override
    public int deleteExamAnswerByAnswerIds(Long[] answerIds)
    {
        return examAnswerMapper.deleteExamAnswerByAnswerIds(answerIds);
    }

    /**
     * 删除考试答案信息
     * 
     * @param answerId 考试答案主键
     * @return 结果
     */
    @Override
    public int deleteExamAnswerByAnswerId(Long answerId)
    {
        return examAnswerMapper.deleteExamAnswerByAnswerId(answerId);
    }

    /**
     * 根据记录ID删除答案
     * 
     * @param recordId 记录ID
     * @return 结果
     */
    @Override
    public int deleteExamAnswerByRecordId(Long recordId)
    {
        return examAnswerMapper.deleteExamAnswerByRecordId(recordId);
    }
}

