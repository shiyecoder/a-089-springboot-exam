package com.ruoyi.system.domain;

import java.math.BigDecimal;
import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;

/**
 * 考试答案对象 exam_answer
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public class ExamAnswer
{
    private static final long serialVersionUID = 1L;

    /** 答案ID */
    private Long answerId;

    /** 考试记录ID */
    private Long recordId;

    /** 试题ID */
    private Long questionId;

    /** 答案内容（理论题：选项ID或选项ID数组JSON，简答题：文本答案） */
    private String answerContent;

    /** 是否正确（理论题自动判分，简答题NULL） */
    private String isCorrect;

    /** 得分 */
    private BigDecimal score;

    /** 批阅人（简答题） */
    private String reviewBy;

    /** 批阅时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date reviewTime;

    /** 批阅备注 */
    private String reviewRemark;

    /** 试题信息（不存储到数据库） */
    private ExamQuestion question;

    public void setAnswerId(Long answerId) 
    {
        this.answerId = answerId;
    }

    public Long getAnswerId() 
    {
        return answerId;
    }

    public void setRecordId(Long recordId) 
    {
        this.recordId = recordId;
    }

    public Long getRecordId() 
    {
        return recordId;
    }

    public void setQuestionId(Long questionId) 
    {
        this.questionId = questionId;
    }

    public Long getQuestionId() 
    {
        return questionId;
    }

    public void setAnswerContent(String answerContent) 
    {
        this.answerContent = answerContent;
    }

    public String getAnswerContent() 
    {
        return answerContent;
    }

    public void setIsCorrect(String isCorrect) 
    {
        this.isCorrect = isCorrect;
    }

    public String getIsCorrect() 
    {
        return isCorrect;
    }

    public void setScore(BigDecimal score) 
    {
        this.score = score;
    }

    public BigDecimal getScore() 
    {
        return score;
    }

    public void setReviewBy(String reviewBy) 
    {
        this.reviewBy = reviewBy;
    }

    public String getReviewBy() 
    {
        return reviewBy;
    }

    public void setReviewTime(Date reviewTime) 
    {
        this.reviewTime = reviewTime;
    }

    public Date getReviewTime() 
    {
        return reviewTime;
    }

    public void setReviewRemark(String reviewRemark) 
    {
        this.reviewRemark = reviewRemark;
    }

    public String getReviewRemark() 
    {
        return reviewRemark;
    }

    public ExamQuestion getQuestion() 
    {
        return question;
    }

    public void setQuestion(ExamQuestion question) 
    {
        this.question = question;
    }
}









