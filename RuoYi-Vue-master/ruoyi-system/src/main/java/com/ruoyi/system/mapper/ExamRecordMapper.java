package com.ruoyi.system.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Param;
import com.ruoyi.system.domain.ExamRecord;

/**
 * 考试记录Mapper接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface ExamRecordMapper 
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
    public ExamRecord selectExamRecordByPaperIdAndUserId(@Param("paperId") Long paperId, @Param("userId") Long userId);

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
     * 删除考试记录
     * 
     * @param recordId 考试记录主键
     * @return 结果
     */
    public int deleteExamRecordByRecordId(Long recordId);

    /**
     * 批量删除考试记录
     * 
     * @param recordIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteExamRecordByRecordIds(Long[] recordIds);
}







