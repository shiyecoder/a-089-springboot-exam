package com.ruoyi.system.domain;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 考试记录对象 exam_record
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public class ExamRecord extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 记录ID */
    private Long recordId;

    /** 考试ID */
    @Excel(name = "考试ID")
    private Long paperId;

    /** 考生ID */
    @Excel(name = "考生ID")
    private Long userId;

    /** 开始答题时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "开始答题时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    /** 提交时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "提交时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date submitTime;

    /** 实际用时（分钟） */
    @Excel(name = "实际用时")
    private Integer duration;

    /** 总分 */
    @Excel(name = "总分")
    private BigDecimal totalScore;

    /** 理论题得分（自动判分） */
    @Excel(name = "理论题得分")
    private BigDecimal theoryScore;

    /** 技能题得分（管理员批阅） */
    @Excel(name = "技能题得分")
    private BigDecimal skillScore;

    /** 最终得分 */
    @Excel(name = "最终得分")
    private BigDecimal finalScore;

    /** 是否及格（0否 1是） */
    @Excel(name = "是否及格", readConverterExp = "0=否,1=是")
    private String isPassed;

    /** 状态：0-未开始，1-答题中，2-已提交，3-已批阅 */
    @Excel(name = "状态", readConverterExp = "0=未开始,1=答题中,2=已提交,3=已批阅")
    private String status;

    /** 答案列表（不存储到数据库） */
    private List<ExamAnswer> answerList;

    /** 考试信息（不存储到数据库） */
    private ExamPaper paper;

    /** 用户信息（不存储到数据库） */
    private String userName;
    private String nickName;

    /** 试卷名称（临时字段，用于显示，不存储到数据库） */
    private String paperName;

    /** 岗位（临时字段，用于显示，不存储到数据库） */
    private String position;

    /** 等级（临时字段，用于显示，不存储到数据库） */
    private String level;

    public void setRecordId(Long recordId) 
    {
        this.recordId = recordId;
    }

    public Long getRecordId() 
    {
        return recordId;
    }

    public void setPaperId(Long paperId) 
    {
        this.paperId = paperId;
    }

    public Long getPaperId() 
    {
        return paperId;
    }

    public void setUserId(Long userId) 
    {
        this.userId = userId;
    }

    public Long getUserId() 
    {
        return userId;
    }

    public void setStartTime(Date startTime) 
    {
        this.startTime = startTime;
    }

    public Date getStartTime() 
    {
        return startTime;
    }

    public void setSubmitTime(Date submitTime) 
    {
        this.submitTime = submitTime;
    }

    public Date getSubmitTime() 
    {
        return submitTime;
    }

    public void setDuration(Integer duration) 
    {
        this.duration = duration;
    }

    public Integer getDuration() 
    {
        return duration;
    }

    public void setTotalScore(BigDecimal totalScore) 
    {
        this.totalScore = totalScore;
    }

    public BigDecimal getTotalScore() 
    {
        return totalScore;
    }

    public void setTheoryScore(BigDecimal theoryScore) 
    {
        this.theoryScore = theoryScore;
    }

    public BigDecimal getTheoryScore() 
    {
        return theoryScore;
    }

    public void setSkillScore(BigDecimal skillScore) 
    {
        this.skillScore = skillScore;
    }

    public BigDecimal getSkillScore() 
    {
        return skillScore;
    }

    public void setFinalScore(BigDecimal finalScore) 
    {
        this.finalScore = finalScore;
    }

    public BigDecimal getFinalScore() 
    {
        return finalScore;
    }

    public void setIsPassed(String isPassed) 
    {
        this.isPassed = isPassed;
    }

    public String getIsPassed() 
    {
        return isPassed;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public List<ExamAnswer> getAnswerList() 
    {
        return answerList;
    }

    public void setAnswerList(List<ExamAnswer> answerList) 
    {
        this.answerList = answerList;
    }

    public ExamPaper getPaper() 
    {
        return paper;
    }

    public void setPaper(ExamPaper paper) 
    {
        this.paper = paper;
    }

    public String getUserName() 
    {
        return userName;
    }

    public void setUserName(String userName) 
    {
        this.userName = userName;
    }

    public String getNickName() 
    {
        return nickName;
    }

    public void setNickName(String nickName) 
    {
        this.nickName = nickName;
    }

    public String getPaperName() 
    {
        return paperName;
    }

    public void setPaperName(String paperName) 
    {
        this.paperName = paperName;
    }

    public String getPosition() 
    {
        return position;
    }

    public void setPosition(String position) 
    {
        this.position = position;
    }

    public String getLevel() 
    {
        return level;
    }

    public void setLevel(String level) 
    {
        this.level = level;
    }
}








