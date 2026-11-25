package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamPaper;

/**
 * 考试Service接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface IExamPaperService 
{
    /**
     * 查询考试
     * 
     * @param paperId 考试主键
     * @return 考试
     */
    public ExamPaper selectExamPaperByPaperId(Long paperId);

    /**
     * 查询考试列表
     * 
     * @param examPaper 考试
     * @return 考试集合
     */
    public List<ExamPaper> selectExamPaperList(ExamPaper examPaper);

    /**
     * 查询可参加的考试列表（公开或密码，且未开始或进行中）
     * 
     * @param examPaper 考试
     * @return 考试集合
     */
    public List<ExamPaper> selectAvailableExamPaperList(ExamPaper examPaper);

    /**
     * 新增考试
     * 
     * @param examPaper 考试
     * @return 结果
     */
    public int insertExamPaper(ExamPaper examPaper);

    /**
     * 修改考试
     * 
     * @param examPaper 考试
     * @return 结果
     */
    public int updateExamPaper(ExamPaper examPaper);

    /**
     * 批量删除考试
     * 
     * @param paperIds 需要删除的考试主键集合
     * @return 结果
     */
    public int deleteExamPaperByPaperIds(Long[] paperIds);

    /**
     * 删除考试信息
     * 
     * @param paperId 考试主键
     * @return 结果
     */
    public int deleteExamPaperByPaperId(Long paperId);

    /**
     * 发布考试
     * 
     * @param paperId 考试主键
     * @return 结果
     */
    public int publishExamPaper(Long paperId);

    /**
     * 取消发布考试
     * 
     * @param paperId 考试主键
     * @return 结果
     */
    public int unpublishExamPaper(Long paperId);
}





