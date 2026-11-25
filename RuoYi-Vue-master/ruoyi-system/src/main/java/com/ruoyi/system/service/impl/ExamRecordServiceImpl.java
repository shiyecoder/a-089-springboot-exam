package com.ruoyi.system.service.impl;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.ExamAnswer;
import com.ruoyi.system.domain.ExamPaper;
import com.ruoyi.system.domain.ExamRecord;
import com.ruoyi.system.mapper.ExamPaperMapper;
import com.ruoyi.system.mapper.ExamRecordMapper;
import com.ruoyi.system.service.IExamRecordService;
import com.ruoyi.system.service.IExamAnswerService;
import com.ruoyi.system.service.IExamWrongQuestionService;

/**
 * 考试记录Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@Service
public class ExamRecordServiceImpl implements IExamRecordService 
{
    @Autowired
    private ExamRecordMapper examRecordMapper;

    @Autowired
    private ExamPaperMapper examPaperMapper;

    @Autowired
    private IExamAnswerService examAnswerService;

    @Autowired
    private IExamWrongQuestionService examWrongQuestionService;

    /**
     * 查询考试记录
     * 
     * @param recordId 考试记录主键
     * @return 考试记录
     */
    @Override
    public ExamRecord selectExamRecordByRecordId(Long recordId)
    {
        ExamRecord record = examRecordMapper.selectExamRecordByRecordId(recordId);
        if (record != null) {
            // 加载考试信息
            ExamPaper paper = examPaperMapper.selectExamPaperByPaperId(record.getPaperId());
            record.setPaper(paper);
        }
        return record;
    }

    /**
     * 查询考试记录列表
     * 
     * @param examRecord 考试记录
     * @return 考试记录
     */
    @Override
    public List<ExamRecord> selectExamRecordList(ExamRecord examRecord)
    {
        return examRecordMapper.selectExamRecordList(examRecord);
    }

    /**
     * 根据考试ID和用户ID查询考试记录
     * 
     * @param paperId 考试ID
     * @param userId 用户ID
     * @return 考试记录
     */
    @Override
    public ExamRecord selectExamRecordByPaperIdAndUserId(Long paperId, Long userId)
    {
        return examRecordMapper.selectExamRecordByPaperIdAndUserId(paperId, userId);
    }

    /**
     * 根据用户ID查询考试记录列表
     * 
     * @param userId 用户ID
     * @return 考试记录集合
     */
    @Override
    public List<ExamRecord> selectExamRecordListByUserId(Long userId)
    {
        ExamRecord examRecord = new ExamRecord();
        examRecord.setUserId(userId);
        return selectExamRecordList(examRecord);
    }

    /**
     * 根据考试ID查询考试记录列表
     * 
     * @param paperId 考试ID
     * @return 考试记录集合
     */
    @Override
    public List<ExamRecord> selectExamRecordListByPaperId(Long paperId)
    {
        ExamRecord examRecord = new ExamRecord();
        examRecord.setPaperId(paperId);
        return selectExamRecordList(examRecord);
    }

    /**
     * 开始考试（创建考试记录）
     * 
     * @param paperId 考试ID
     * @param userId 用户ID
     * @return 考试记录
     */
    @Override
    @Transactional
    public ExamRecord startExam(Long paperId, Long userId)
    {
        // 检查是否已经存在考试记录
        ExamRecord existRecord = examRecordMapper.selectExamRecordByPaperIdAndUserId(paperId, userId);
        if (existRecord != null) {
            // 如果已存在且未提交，返回已有记录
            if (!"2".equals(existRecord.getStatus())) {
                return existRecord;
            }
            // 如果已提交，不允许重新开始
            throw new RuntimeException("该考试已经提交，不能重新开始");
        }

        // 查询考试信息
        ExamPaper paper = examPaperMapper.selectExamPaperByPaperId(paperId);
        if (paper == null) {
            throw new RuntimeException("考试不存在");
        }

        // 检查考试时间
        Date now = new Date();
        if (now.before(paper.getStartTime())) {
            throw new RuntimeException("考试尚未开始");
        }
        if (now.after(paper.getEndTime())) {
            throw new RuntimeException("考试已结束");
        }

        // 创建考试记录
        ExamRecord record = new ExamRecord();
        record.setPaperId(paperId);
        record.setUserId(userId);
        record.setStartTime(now);
        record.setStatus("1"); // 答题中
        record.setTotalScore(paper.getTotalScore());
        examRecordMapper.insertExamRecord(record);

        return selectExamRecordByRecordId(record.getRecordId());
    }

    /**
     * 提交试卷
     * 
     * @param recordId 考试记录ID
     * @return 结果
     */
    @Override
    @Transactional
    public int submitExam(Long recordId)
    {
        ExamRecord record = examRecordMapper.selectExamRecordByRecordId(recordId);
        if (record == null) {
            throw new RuntimeException("考试记录不存在");
        }

        if ("2".equals(record.getStatus()) || "3".equals(record.getStatus())) {
            throw new RuntimeException("试卷已经提交");
        }

        // 计算实际用时
        if (record.getStartTime() != null) {
            long duration = (System.currentTimeMillis() - record.getStartTime().getTime()) / (1000 * 60);
            record.setDuration((int) duration);
        }

        // 只自动判分理论题（单选、多选、判断）
        // 简答题需要等待管理员手动批阅
        BigDecimal theoryScore = examAnswerService.autoGradeTheoryQuestions(recordId);
        record.setTheoryScore(theoryScore);

        // 将错题添加到错题集
        List<ExamAnswer> answerList = examAnswerService.selectExamAnswerListByRecordId(recordId);
        for (ExamAnswer answer : answerList) {
            // 只处理已判分的理论题，且答错的题目
            if ("0".equals(answer.getIsCorrect()) && answer.getAnswerContent() != null) {
                try {
                    examWrongQuestionService.addWrongQuestion(
                        record.getUserId(), 
                        answer.getQuestionId(), 
                        answer.getAnswerContent()
                    );
                } catch (Exception e) {
                    // 添加错题失败不影响提交，只记录日志
                    // 可以在这里添加日志记录
                }
            }
        }

        // 不计算最终得分和是否及格，等待判题完成后再计算
        // finalScore 和 isPassed 将在批阅时（ExamReviewController）计算

        // 更新状态为已提交（等待判题）
        record.setStatus("2");
        record.setSubmitTime(new Date());

        return examRecordMapper.updateExamRecord(record);
    }

    /**
     * 新增考试记录
     * 
     * @param examRecord 考试记录
     * @return 结果
     */
    @Override
    public int insertExamRecord(ExamRecord examRecord)
    {
        return examRecordMapper.insertExamRecord(examRecord);
    }

    /**
     * 修改考试记录
     * 
     * @param examRecord 考试记录
     * @return 结果
     */
    @Override
    public int updateExamRecord(ExamRecord examRecord)
    {
        return examRecordMapper.updateExamRecord(examRecord);
    }

    /**
     * 批量删除考试记录
     * 
     * @param recordIds 需要删除的考试记录主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteExamRecordByRecordIds(Long[] recordIds)
    {
        // 删除答案
        for (Long recordId : recordIds) {
            examAnswerService.deleteExamAnswerByRecordId(recordId);
        }
        return examRecordMapper.deleteExamRecordByRecordIds(recordIds);
    }

    /**
     * 删除考试记录信息
     * 
     * @param recordId 考试记录主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteExamRecordByRecordId(Long recordId)
    {
        // 删除答案
        examAnswerService.deleteExamAnswerByRecordId(recordId);
        return examRecordMapper.deleteExamRecordByRecordId(recordId);
    }
}

