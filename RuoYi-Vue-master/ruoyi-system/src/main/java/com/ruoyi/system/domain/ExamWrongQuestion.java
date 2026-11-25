package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 错题集对象 exam_wrong_question
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public class ExamWrongQuestion extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 主键ID */
    private Long id;

    /** 用户ID */
    @Excel(name = "用户ID")
    private Long userId;

    /** 试题ID */
    @Excel(name = "试题ID")
    private Long questionId;

    /** 错误答案 */
    private String wrongAnswer;

    /** 错误次数 */
    @Excel(name = "错误次数")
    private Integer wrongCount;

    /** 最后错误时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "最后错误时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date lastWrongTime;

    /** 是否已掌握（0否 1是） */
    @Excel(name = "是否已掌握", readConverterExp = "0=否,1=是")
    private String isMastered;

    /** 试题信息（不存储到数据库） */
    private ExamQuestion question;

    public void setId(Long id) 
    {
        this.id = id;
    }

    public Long getId() 
    {
        return id;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setQuestionId(Long questionId) 
    {
        this.questionId = questionId;
    }

    public Long getQuestionId() 
    {
        return questionId;
    }

    public void setWrongAnswer(String wrongAnswer) 
    {
        this.wrongAnswer = wrongAnswer;
    }

    public String getWrongAnswer() 
    {
        return wrongAnswer;
    }

    public void setWrongCount(Integer wrongCount) 
    {
        this.wrongCount = wrongCount;
    }

    public Integer getWrongCount() 
    {
        return wrongCount;
    }

    public void setLastWrongTime(Date lastWrongTime) 
    {
        this.lastWrongTime = lastWrongTime;
    }

    public Date getLastWrongTime() 
    {
        return lastWrongTime;
    }

    public void setIsMastered(String isMastered) 
    {
        this.isMastered = isMastered;
    }

    public String getIsMastered() 
    {
        return isMastered;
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









