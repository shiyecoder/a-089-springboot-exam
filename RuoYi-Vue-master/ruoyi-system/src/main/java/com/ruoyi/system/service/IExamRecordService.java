package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamRecord;

/**
 * 考试记录Service接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface IExamRecordService 
{
    /**
     * 查询考试记录
     * 
     * @param recordId 考试记录主键
     * @return 考试记录
     */
    public ExamRecord selectExamRecordByRecordId(Long recordId);

    /**
     * 查询考试记录列表
     * 
     * @param examRecord 考试记录
     * @return 考试记录集合
     */
    public List<ExamRecord> selectExamRecordList(ExamRecord examRecord);

    /**
     * 根据考试ID和用户ID查询考试记录
     * 
     * @param paperId 考试ID
     * @param userId 用户ID
     * @return 考试记录
     */
    public ExamRecord selectExamRecordByPaperIdAndUserId(Long paperId, Long userId);

    /**
     * 根据用户ID查询考试记录列表
     * 
     * @param userId 用户ID
     * @return 考试记录集合
     */
    public List<ExamRecord> selectExamRecordListByUserId(Long userId);

    /**
     * 根据考试ID查询考试记录列表
     * 
     * @param paperId 考试ID
     * @return 考试记录集合
     */
    public List<ExamRecord> selectExamRecordListByPaperId(Long paperId);

    /**
     * 开始考试（创建考试记录）
     * 
     * @param paperId 考试ID
     * @param userId 用户ID
     * @return 考试记录
     */
    public ExamRecord startExam(Long paperId, Long userId);

    /**
     * 提交试卷
     * 
     * @param recordId 考试记录ID
     * @return 结果
     */
    public int submitExam(Long recordId);

    /**
     * 新增考试记录
     * 
     * @param examRecord 考试记录
     * @return 结果
     */
    public int insertExamRecord(ExamRecord examRecord);

    /**
     * 修改考试记录
     * 
     * @param examRecord 考试记录
     * @return 结果
     */
    public int updateExamRecord(ExamRecord examRecord);

    /**
     * 批量删除考试记录
     * 
     * @param recordIds 需要删除的考试记录主键集合
     * @return 结果
     */
    public int deleteExamRecordByRecordIds(Long[] recordIds);

    /**
     * 删除考试记录信息
     * 
     * @param recordId 考试记录主键
     * @return 结果
     */
    public int deleteExamRecordByRecordId(Long recordId);
}









