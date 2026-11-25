package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.domain.ExamLevel;
import com.ruoyi.system.mapper.ExamLevelMapper;
import com.ruoyi.system.service.IExamLevelService;

/**
 * 等级Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-13
 */
@Service
public class ExamLevelServiceImpl implements IExamLevelService 
{
    @Autowired
    private ExamLevelMapper examLevelMapper;

    /**
     * 查询等级
     * 
     * @param levelId 等级主键
     * @return 等级
     */
    @Override
    public ExamLevel selectExamLevelByLevelId(Long levelId)
    {
        return examLevelMapper.selectExamLevelByLevelId(levelId);
    }

    /**
     * 查询等级列表
     * 
     * @param examLevel 等级
     * @return 等级
     */
    @Override
    public List<ExamLevel> selectExamLevelList(ExamLevel examLevel)
    {
        return examLevelMapper.selectExamLevelList(examLevel);
    }

    /**
     * 根据岗位ID查询等级列表
     * 
     * @param positionId 岗位ID
     * @return 等级集合
     */
    @Override
    public List<ExamLevel> selectExamLevelListByPositionId(Long positionId)
    {
        return examLevelMapper.selectExamLevelListByPositionId(positionId);
    }

    /**
     * 查询所有启用的等级列表
     * 
     * @return 等级集合
     */
    @Override
    public List<ExamLevel> selectExamLevelListAll()
    {
        return examLevelMapper.selectExamLevelListAll();
    }

    /**
     * 新增等级
     * 
     * @param examLevel 等级
     * @return 结果
     */
    @Override
    public int insertExamLevel(ExamLevel examLevel)
    {
        return examLevelMapper.insertExamLevel(examLevel);
    }

    /**
     * 修改等级
     * 
     * @param examLevel 等级
     * @return 结果
     */
    @Override
    public int updateExamLevel(ExamLevel examLevel)
    {
        return examLevelMapper.updateExamLevel(examLevel);
    }

    /**
     * 批量删除等级
     * 
     * @param levelIds 需要删除的等级主键
     * @return 结果
     */
    @Override
    public int deleteExamLevelByLevelIds(Long[] levelIds)
    {
        return examLevelMapper.deleteExamLevelByLevelIds(levelIds);
    }

    /**
     * 删除等级信息
     * 
     * @param levelId 等级主键
     * @return 结果
     */
    @Override
    public int deleteExamLevelByLevelId(Long levelId)
    {
        return examLevelMapper.deleteExamLevelByLevelId(levelId);
    }
}







