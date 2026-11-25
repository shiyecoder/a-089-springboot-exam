package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.ExamPaper;
import com.ruoyi.system.domain.ExamPaperQuestion;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.mapper.ExamPaperMapper;
import com.ruoyi.system.mapper.ExamPaperQuestionMapper;
import com.ruoyi.system.service.IExamPaperService;
import com.ruoyi.system.service.IExamQuestionService;

/**
 * 考试Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@Service
public class ExamPaperServiceImpl implements IExamPaperService 
{
    @Autowired
    private ExamPaperMapper examPaperMapper;

    @Autowired
    private ExamPaperQuestionMapper examPaperQuestionMapper;

    @Autowired
    private IExamQuestionService examQuestionService;

    /**
     * 查询考试
     * 
     * @param paperId 考试主键
     * @return 考试
     */
    @Override
    public ExamPaper selectExamPaperByPaperId(Long paperId)
    {
        ExamPaper paper = examPaperMapper.selectExamPaperByPaperId(paperId);
        if (paper != null) {
            // 加载题目列表
            List<ExamPaperQuestion> paperQuestions = examPaperQuestionMapper.selectExamPaperQuestionListByPaperId(paperId);
            if (paperQuestions != null && !paperQuestions.isEmpty()) {
                List<ExamQuestion> questionList = new java.util.ArrayList<>();
                BigDecimal totalScore = BigDecimal.ZERO;
                for (ExamPaperQuestion pq : paperQuestions) {
                    ExamQuestion question = examQuestionService.selectExamQuestionByQuestionId(pq.getQuestionId());
                    if (question != null) {
                        question.setScore(pq.getScore());
                        questionList.add(question);
                        totalScore = totalScore.add(pq.getScore());
                    }
                }
                paper.setQuestionList(questionList);
                paper.setTotalScore(totalScore);
            }
        }
        return paper;
    }

    /**
     * 查询考试列表
     * 
     * @param examPaper 考试
     * @return 考试
     */
    @Override
    public List<ExamPaper> selectExamPaperList(ExamPaper examPaper)
    {
        return examPaperMapper.selectExamPaperList(examPaper);
    }

    /**
     * 查询可参加的考试列表
     * 
     * @param examPaper 考试
     * @return 考试集合
     */
    @Override
    public List<ExamPaper> selectAvailableExamPaperList(ExamPaper examPaper)
    {
        List<ExamPaper> list = examPaperMapper.selectAvailableExamPaperList(examPaper);
        // 如果考试的岗位和等级为空，从题目中获取
        for (ExamPaper paper : list) {
            // 如果positionId或levelId为空，或者position或level为空，尝试从题目中获取
            if (paper.getPositionId() == null || paper.getLevelId() == null 
                || paper.getPosition() == null || paper.getLevel() == null) {
                // 从题目中获取岗位和等级
                List<ExamPaperQuestion> paperQuestions = examPaperQuestionMapper.selectExamPaperQuestionListByPaperId(paper.getPaperId());
                if (paperQuestions != null && !paperQuestions.isEmpty()) {
                    // 取第一个题目的岗位和等级
                    ExamQuestion firstQuestion = examQuestionService.selectExamQuestionByQuestionId(paperQuestions.get(0).getQuestionId());
                    if (firstQuestion != null) {
                        if (paper.getPositionId() == null && firstQuestion.getPositionId() != null) {
                            paper.setPositionId(firstQuestion.getPositionId());
                        }
                        if (paper.getPosition() == null && firstQuestion.getPositionName() != null) {
                            paper.setPosition(firstQuestion.getPositionName());
                        }
                        if (paper.getLevelId() == null && firstQuestion.getLevelId() != null) {
                            paper.setLevelId(firstQuestion.getLevelId());
                        }
                        if (paper.getLevel() == null && firstQuestion.getLevelName() != null) {
                            paper.setLevel(firstQuestion.getLevelName());
                        }
                    }
                }
            }
        }
        return list;
    }

    /**
     * 新增考试
     * 
     * @param examPaper 考试
     * @return 结果
     */
    @Override
    @Transactional
    public int insertExamPaper(ExamPaper examPaper)
    {
        // 计算总分
        if (examPaper.getQuestionList() != null && !examPaper.getQuestionList().isEmpty()) {
            BigDecimal totalScore = BigDecimal.ZERO;
            for (ExamQuestion question : examPaper.getQuestionList()) {
                totalScore = totalScore.add(question.getScore());
            }
            examPaper.setTotalScore(totalScore);
        }
        
        examPaper.setStatus("0"); // 默认未开始
        int rows = examPaperMapper.insertExamPaper(examPaper);
        
        // 插入考试题目关联
        if (examPaper.getQuestionList() != null && !examPaper.getQuestionList().isEmpty()) {
            int orderNum = 1;
            for (ExamQuestion question : examPaper.getQuestionList()) {
                ExamPaperQuestion pq = new ExamPaperQuestion();
                pq.setPaperId(examPaper.getPaperId());
                pq.setQuestionId(question.getQuestionId());
                pq.setScore(question.getScore());
                pq.setOrderNum(orderNum++);
                examPaperQuestionMapper.insertExamPaperQuestion(pq);
            }
        }
        
        return rows;
    }

    /**
     * 修改考试
     * 
     * @param examPaper 考试
     * @return 结果
     */
    @Override
    @Transactional
    public int updateExamPaper(ExamPaper examPaper)
    {
        // 计算总分
        if (examPaper.getQuestionList() != null && !examPaper.getQuestionList().isEmpty()) {
            BigDecimal totalScore = BigDecimal.ZERO;
            for (ExamQuestion question : examPaper.getQuestionList()) {
                totalScore = totalScore.add(question.getScore());
            }
            examPaper.setTotalScore(totalScore);
        }
        
        // 如果题目列表有变化，更新关联表
        if (examPaper.getQuestionList() != null) {
            // 删除旧关联
            examPaperQuestionMapper.deleteExamPaperQuestionByPaperId(examPaper.getPaperId());
            // 插入新关联
            if (!examPaper.getQuestionList().isEmpty()) {
                int orderNum = 1;
                for (ExamQuestion question : examPaper.getQuestionList()) {
                    ExamPaperQuestion pq = new ExamPaperQuestion();
                    pq.setPaperId(examPaper.getPaperId());
                    pq.setQuestionId(question.getQuestionId());
                    pq.setScore(question.getScore());
                    pq.setOrderNum(orderNum++);
                    examPaperQuestionMapper.insertExamPaperQuestion(pq);
                }
            }
        }
        
        return examPaperMapper.updateExamPaper(examPaper);
    }

    /**
     * 批量删除考试
     * 
     * @param paperIds 需要删除的考试主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteExamPaperByPaperIds(Long[] paperIds)
    {
        // 删除考试题目关联
        for (Long paperId : paperIds) {
            examPaperQuestionMapper.deleteExamPaperQuestionByPaperId(paperId);
        }
        return examPaperMapper.deleteExamPaperByPaperIds(paperIds);
    }

    /**
     * 删除考试信息
     * 
     * @param paperId 考试主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteExamPaperByPaperId(Long paperId)
    {
        // 删除考试题目关联
        examPaperQuestionMapper.deleteExamPaperQuestionByPaperId(paperId);
        return examPaperMapper.deleteExamPaperByPaperId(paperId);
    }

    /**
     * 发布考试
     * 
     * @param paperId 考试主键
     * @return 结果
     */
    @Override
    public int publishExamPaper(Long paperId)
    {
        ExamPaper paper = examPaperMapper.selectExamPaperByPaperId(paperId);
        if (paper == null) {
            throw new RuntimeException("考试不存在");
        }
        // 检查是否有题目
        List<ExamPaperQuestion> paperQuestions = examPaperQuestionMapper.selectExamPaperQuestionListByPaperId(paperId);
        if (paperQuestions == null || paperQuestions.isEmpty()) {
            throw new RuntimeException("请先为考试添加题目");
        }
        // 检查开始时间和结束时间
        if (paper.getStartTime() == null || paper.getEndTime() == null) {
            throw new RuntimeException("请先设置考试的开始时间和结束时间");
        }
        // 设置状态为已发布（1）
        paper.setStatus("1");
        return examPaperMapper.updateExamPaper(paper);
    }

    /**
     * 取消发布考试
     * 
     * @param paperId 考试主键
     * @return 结果
     */
    @Override
    public int unpublishExamPaper(Long paperId)
    {
        ExamPaper paper = examPaperMapper.selectExamPaperByPaperId(paperId);
        if (paper == null) {
            throw new RuntimeException("考试不存在");
        }
        // 设置状态为草稿（0）
        paper.setStatus("0");
        return examPaperMapper.updateExamPaper(paper);
    }

}

