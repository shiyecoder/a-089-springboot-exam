package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.domain.ExamPosition;
import com.ruoyi.system.mapper.ExamPositionMapper;
import com.ruoyi.system.service.IExamPositionService;

/**
 * 岗位Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-13
 */
@Service
public class ExamPositionServiceImpl implements IExamPositionService 
{
    @Autowired
    private ExamPositionMapper examPositionMapper;

    /**
     * 查询岗位
     * 
     * @param positionId 岗位主键
     * @return 岗位
     */
    @Override
    public ExamPosition selectExamPositionByPositionId(Long positionId)
    {
        return examPositionMapper.selectExamPositionByPositionId(positionId);
    }

    /**
     * 查询岗位列表
     * 
     * @param examPosition 岗位
     * @return 岗位
     */
    @Override
    public List<ExamPosition> selectExamPositionList(ExamPosition examPosition)
    {
        return examPositionMapper.selectExamPositionList(examPosition);
    }

    /**
     * 查询所有启用的岗位列表
     * 
     * @return 岗位集合
     */
    @Override
    public List<ExamPosition> selectExamPositionListAll()
    {
        return examPositionMapper.selectExamPositionListAll();
    }

    /**
     * 新增岗位
     * 
     * @param examPosition 岗位
     * @return 结果
     */
    @Override
    public int insertExamPosition(ExamPosition examPosition)
    {
        return examPositionMapper.insertExamPosition(examPosition);
    }

    /**
     * 修改岗位
     * 
     * @param examPosition 岗位
     * @return 结果
     */
    @Override
    public int updateExamPosition(ExamPosition examPosition)
    {
        return examPositionMapper.updateExamPosition(examPosition);
    }

    /**
     * 批量删除岗位
     * 
     * @param positionIds 需要删除的岗位主键
     * @return 结果
     */
    @Override
    public int deleteExamPositionByPositionIds(Long[] positionIds)
    {
        return examPositionMapper.deleteExamPositionByPositionIds(positionIds);
    }

    /**
     * 删除岗位信息
     * 
     * @param positionId 岗位主键
     * @return 结果
     */
    @Override
    public int deleteExamPositionByPositionId(Long positionId)
    {
        return examPositionMapper.deleteExamPositionByPositionId(positionId);
    }
}







