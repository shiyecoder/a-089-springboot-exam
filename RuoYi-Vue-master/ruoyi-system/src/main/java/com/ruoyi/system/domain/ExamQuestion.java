package com.ruoyi.system.domain;

import java.math.BigDecimal;
import java.util.List;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 试题对象 exam_question
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public class ExamQuestion extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 试题ID */
    private Long questionId;

    /** 题型：1-单选，2-多选，3-判断，4-简答题 */
    @Excel(name = "题型", readConverterExp = "1=单选,2=多选,3=判断,4=简答题")
    private String questionType;

    /** 题目标题 */
    @Excel(name = "题目标题")
    private String questionTitle;

    /** 题目配图（JSON数组，支持多图） */
    private String questionImages;

    /** 岗位ID */
    @Excel(name = "岗位ID")
    private Long positionId;

    /** 等级ID */
    @Excel(name = "等级ID")
    private Long levelId;

    /** 所属章节ID */
    @Excel(name = "所属章节ID")
    private Long chapterId;

    /** 难度：1-简单，2-中等，3-困难 */
    @Excel(name = "难度", readConverterExp = "1=简单,2=中等,3=困难")
    private String difficulty;

    /** 分值 */
    @Excel(name = "分值")
    private BigDecimal score;

    /** 正确答案（单选/判断：选项ID，多选：选项ID数组JSON，简答：参考答案） */
    private String answer;

    /** 解析 */
    private String analysis;

    /** 状态（0正常 1停用） */
    @Excel(name = "状态", readConverterExp = "0=正常,1=停用")
    private String status;

    /** 选项列表（不存储到数据库） */
    private List<ExamOption> optionList;

    /** 题目配图列表（不存储到数据库） */
    private List<String> questionImageList;

    /** 岗位（不存储到数据库，用于前端显示） */
    private String position;

    /** 等级（不存储到数据库，用于前端显示） */
    private String level;

    /** 岗位名称（不存储到数据库，用于前端显示） */
    private String positionName;

    /** 等级名称（不存储到数据库，用于前端显示） */
    private String levelName;

    public void setQuestionId(Long questionId) 
    {
        this.questionId = questionId;
    }

    public Long getQuestionId() 
    {
        return questionId;
    }

    @NotBlank(message = "题型不能为空")
    public void setQuestionType(String questionType) 
    {
        this.questionType = questionType;
    }

    public String getQuestionType() 
    {
        return questionType;
    }

    @NotBlank(message = "题目标题不能为空")
    public void setQuestionTitle(String questionTitle) 
    {
        this.questionTitle = questionTitle;
    }

    public String getQuestionTitle() 
    {
        return questionTitle;
    }

    public void setQuestionImages(String questionImages) 
    {
        this.questionImages = questionImages;
    }

    public String getQuestionImages() 
    {
        return questionImages;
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

    public void setChapterId(Long chapterId) 
    {
        this.chapterId = chapterId;
    }

    public Long getChapterId() 
    {
        return chapterId;
    }

    public void setDifficulty(String difficulty) 
    {
        this.difficulty = difficulty;
    }

    public String getDifficulty() 
    {
        return difficulty;
    }

    public void setScore(BigDecimal score) 
    {
        this.score = score;
    }

    public BigDecimal getScore() 
    {
        return score;
    }

    public void setAnswer(String answer) 
    {
        this.answer = answer;
    }

    public String getAnswer() 
    {
        return answer;
    }

    public void setAnalysis(String analysis) 
    {
        this.analysis = analysis;
    }

    public String getAnalysis() 
    {
        return analysis;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public List<ExamOption> getOptionList() 
    {
        return optionList;
    }

    public void setOptionList(List<ExamOption> optionList) 
    {
        this.optionList = optionList;
    }

    public List<String> getQuestionImageList() 
    {
        return questionImageList;
    }

    public void setQuestionImageList(List<String> questionImageList) 
    {
        this.questionImageList = questionImageList;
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

    public String getPositionName() 
    {
        return positionName;
    }

    public void setPositionName(String positionName) 
    {
        this.positionName = positionName;
    }

    public String getLevelName() 
    {
        return levelName;
    }

    public void setLevelName(String levelName) 
    {
        this.levelName = levelName;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("questionId", getQuestionId())
            .append("questionType", getQuestionType())
            .append("questionTitle", getQuestionTitle())
            .append("questionImages", getQuestionImages())
            .append("positionId", getPositionId())
            .append("levelId", getLevelId())
            .append("chapterId", getChapterId())
            .append("difficulty", getDifficulty())
            .append("score", getScore())
            .append("answer", getAnswer())
            .append("analysis", getAnalysis())
            .append("status", getStatus())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .append("remark", getRemark())
            .toString();
    }
}



