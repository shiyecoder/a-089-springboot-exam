package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamLevel;

/**
 * 等级Service接口
 * 
 * @author ruoyi
 * @date 2025-01-13
 */
public interface IExamLevelService 
{
    /**
     * 查询等级
     * 
     * @param levelId 等级主键
     * @return 等级
     */
    public ExamLevel selectExamLevelByLevelId(Long levelId);

    /**
     * 查询等级列表
     * 
     * @param examLevel 等级
     * @return 等级集合
     */
    public List<ExamLevel> selectExamLevelList(ExamLevel examLevel);

    /**
     * 根据岗位ID查询等级列表
     * 
     * @param positionId 岗位ID
     * @return 等级集合
     */
    public List<ExamLevel> selectExamLevelListByPositionId(Long positionId);

    /**
     * 查询所有启用的等级列表
     * 
     * @return 等级集合
     */
    public List<ExamLevel> selectExamLevelListAll();

    /**
     * 新增等级
     * 
     * @param examLevel 等级
     * @return 结果
     */
    public int insertExamLevel(ExamLevel examLevel);

    /**
     * 修改等级
     * 
     * @param examLevel 等级
     * @return 结果
     */
    public int updateExamLevel(ExamLevel examLevel);

    /**
     * 批量删除等级
     * 
     * @param levelIds 需要删除的等级主键集合
     * @return 结果
     */
    public int deleteExamLevelByLevelIds(Long[] levelIds);

    /**
     * 删除等级信息
     * 
     * @param levelId 等级主键
     * @return 结果
     */
    public int deleteExamLevelByLevelId(Long levelId);
}







