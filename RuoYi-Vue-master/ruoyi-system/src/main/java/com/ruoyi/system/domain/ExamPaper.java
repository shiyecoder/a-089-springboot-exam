package com.ruoyi.system.domain;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 考试对象 exam_paper
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public class ExamPaper extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 考试ID */
    private Long paperId;

    /** 考试名称 */
    @Excel(name = "考试名称")
    private String paperName;

    /** 考试描述 */
    @Excel(name = "考试描述")
    private String paperDesc;

    /** 岗位ID */
    @Excel(name = "岗位ID")
    private Long positionId;

    /** 等级ID */
    @Excel(name = "等级ID")
    private Long levelId;

    /** 访问权限：1-公开，2-密码 */
    @Excel(name = "访问权限", readConverterExp = "1=公开,2=密码")
    private String accessType;

    /** 访问密码 */
    private String accessPassword;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    /** 结束时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "结束时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date endTime;

    /** 考试时长（分钟） */
    @Excel(name = "考试时长")
    private Integer duration;

    /** 总分 */
    @Excel(name = "总分")
    private BigDecimal totalScore;

    /** 及格分数 */
    @Excel(name = "及格分数")
    private BigDecimal passScore;

    /** 状态：0-未开始，1-进行中，2-已结束，3-已停用 */
    @Excel(name = "状态", readConverterExp = "0=未开始,1=进行中,2=已结束,3=已停用")
    private String status;

    /** 题目列表（不存储到数据库） */
    private List<ExamQuestion> questionList;

    /** 岗位（临时字段，用于显示，不存储到数据库） */
    private String position;

    /** 等级（临时字段，用于显示，不存储到数据库） */
    private String level;

    /** 题目数量（临时字段，用于显示，不存储到数据库） */
    private Integer questionCount;

    public void setPaperId(Long paperId) 
    {
        this.paperId = paperId;
    }

    public Long getPaperId() 
    {
        return paperId;
    }

    @NotBlank(message = "考试名称不能为空")
    public void setPaperName(String paperName) 
    {
        this.paperName = paperName;
    }

    public String getPaperName() 
    {
        return paperName;
    }

    public void setPaperDesc(String paperDesc) 
    {
        this.paperDesc = paperDesc;
    }

    public String getPaperDesc() 
    {
        return paperDesc;
    }

    public void setPositionId(Long positionId) 
    {
        this.positionId = positionId;
    }

    public Long getPositionId() 
    {
        return positionId;
    }

    @NotNull(message = "所属等级不能为空")
    public void setLevelId(Long levelId) 
    {
        this.levelId = levelId;
    }

    public Long getLevelId() 
    {
        return levelId;
    }

    public void setAccessType(String accessType) 
    {
        this.accessType = accessType;
    }

    public String getAccessType() 
    {
        return accessType;
    }

    public void setAccessPassword(String accessPassword) 
    {
        this.accessPassword = accessPassword;
    }

    public String getAccessPassword() 
    {
        return accessPassword;
    }

    @NotNull(message = "开始时间不能为空")
    public void setStartTime(Date startTime) 
    {
        this.startTime = startTime;
    }

    public Date getStartTime() 
    {
        return startTime;
    }

    @NotNull(message = "结束时间不能为空")
    public void setEndTime(Date endTime) 
    {
        this.endTime = endTime;
    }

    public Date getEndTime() 
    {
        return endTime;
    }

    @NotNull(message = "考试时长不能为空")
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

    public void setPassScore(BigDecimal passScore) 
    {
        this.passScore = passScore;
    }

    public BigDecimal getPassScore() 
    {
        return passScore;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public List<ExamQuestion> getQuestionList() 
    {
        return questionList;
    }

    public void setQuestionList(List<ExamQuestion> questionList) 
    {
        this.questionList = questionList;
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

    public Integer getQuestionCount() 
    {
        return questionCount;
    }

    public void setQuestionCount(Integer questionCount) 
    {
        this.questionCount = questionCount;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("paperId", getPaperId())
            .append("paperName", getPaperName())
            .append("paperDesc", getPaperDesc())
            .append("positionId", getPositionId())
            .append("levelId", getLevelId())
            .append("accessType", getAccessType())
            .append("accessPassword", getAccessPassword())
            .append("startTime", getStartTime())
            .append("endTime", getEndTime())
            .append("duration", getDuration())
            .append("totalScore", getTotalScore())
            .append("passScore", getPassScore())
            .append("status", getStatus())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}


