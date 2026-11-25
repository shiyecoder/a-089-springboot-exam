package com.ruoyi.system.domain;

import java.math.BigDecimal;

/**
 * 考试题目关联对象 exam_paper_question
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public class ExamPaperQuestion
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long id;

    /** 考试ID */
    private Long paperId;

    /** 试题ID */
    private Long questionId;

    /** 该题分值 */
    private BigDecimal score;

    /** 题目顺序 */
    private Integer orderNum;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setPaperId(Long paperId) 
    {
        this.paperId = paperId;
    }

    public Long getPaperId() 
    {
        return paperId;
    }

    public void setQuestionId(Long questionId) 
    {
        this.questionId = questionId;
    }

    public Long getQuestionId() 
    {
        return questionId;
    }

    public void setScore(BigDecimal score) 
    {
        this.score = score;
    }

    public BigDecimal getScore() 
    {
        return score;
    }

    public void setOrderNum(Integer orderNum) 
    {
        this.orderNum = orderNum;
    }

    public Integer getOrderNum() 
    {
        return orderNum;
    }
}









