package com.ruoyi.system.domain;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;

/**
 * 选项对象 exam_option
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public class ExamOption
{
    private static final long serialVersionUID = 1L;

    /** 选项ID */
    private Long optionId;

    /** 试题ID */
    private Long questionId;

    /** 选项标签（A/B/C/D等） */
    private String optionLabel;

    /** 选项内容 */
    private String optionContent;

    /** 选项配图（单图） */
    private String optionImage;

    /** 是否正确答案（0否 1是） */
    private String isCorrect;

    /** 显示顺序 */
    private Integer orderNum;

    public void setOptionId(Long optionId) 
    {
        this.optionId = optionId;
    }

    public Long getOptionId() 
    {
        return optionId;
    }

    @NotNull(message = "试题ID不能为空")
    public void setQuestionId(Long questionId) 
    {
        this.questionId = questionId;
    }

    public Long getQuestionId() 
    {
        return questionId;
    }

    @NotBlank(message = "选项标签不能为空")
    public void setOptionLabel(String optionLabel) 
    {
        this.optionLabel = optionLabel;
    }

    public String getOptionLabel() 
    {
        return optionLabel;
    }

    @NotBlank(message = "选项内容不能为空")
    public void setOptionContent(String optionContent) 
    {
        this.optionContent = optionContent;
    }

    public String getOptionContent() 
    {
        return optionContent;
    }

    public void setOptionImage(String optionImage) 
    {
        this.optionImage = optionImage;
    }

    public String getOptionImage() 
    {
        return optionImage;
    }

    public void setIsCorrect(String isCorrect) 
    {
        this.isCorrect = isCorrect;
    }

    public String getIsCorrect() 
    {
        return isCorrect;
    }

    public void setOrderNum(Integer orderNum) 
    {
        this.orderNum = orderNum;
    }

    public Integer getOrderNum() 
    {
        return orderNum;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("optionId", getOptionId())
            .append("questionId", getQuestionId())
            .append("optionLabel", getOptionLabel())
            .append("optionContent", getOptionContent())
            .append("optionImage", getOptionImage())
            .append("isCorrect", getIsCorrect())
            .append("orderNum", getOrderNum())
            .toString();
    }
}









