package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamPosition;

/**
 * 岗位Service接口
 * 
 * @author ruoyi
 * @date 2025-01-13
 */
public interface IExamPositionService 
{
    /**
     * 查询岗位
     * 
     * @param positionId 岗位主键
     * @return 岗位
     */
    public ExamPosition selectExamPositionByPositionId(Long positionId);

    /**
     * 查询岗位列表
     * 
     * @param examPosition 岗位
     * @return 岗位集合
     */
    public List<ExamPosition> selectExamPositionList(ExamPosition examPosition);

    /**
     * 查询所有启用的岗位列表
     * 
     * @return 岗位集合
     */
    public List<ExamPosition> selectExamPositionListAll();

    /**
     * 新增岗位
     * 
     * @param examPosition 岗位
     * @return 结果
     */
    public int insertExamPosition(ExamPosition examPosition);

    /**
     * 修改岗位
     * 
     * @param examPosition 岗位
     * @return 结果
     */
    public int updateExamPosition(ExamPosition examPosition);

    /**
     * 批量删除岗位
     * 
     * @param positionIds 需要删除的岗位主键集合
     * @return 结果
     */
    public int deleteExamPositionByPositionIds(Long[] positionIds);

    /**
     * 删除岗位信息
     * 
     * @param positionId 岗位主键
     * @return 结果
     */
    public int deleteExamPositionByPositionId(Long positionId);
}







