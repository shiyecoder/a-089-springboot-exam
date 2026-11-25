package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamCategory;

/**
 * 题库分类Service接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface IExamCategoryService 
{
    /**
     * 查询题库分类
     * 
     * @param categoryId 题库分类主键
     * @return 题库分类
     */
    public ExamCategory selectExamCategoryByCategoryId(Long categoryId);

    /**
     * 查询题库分类列表
     * 
     * @param examCategory 题库分类
     * @return 题库分类集合
     */
    public List<ExamCategory> selectExamCategoryList(ExamCategory examCategory);

    /**
     * 根据类型查询分类列表
     * 
     * @param categoryType 分类类型
     * @return 题库分类集合
     */
    public List<ExamCategory> selectExamCategoryListByType(String categoryType);

    /**
     * 新增题库分类
     * 
     * @param examCategory 题库分类
     * @return 结果
     */
    public int insertExamCategory(ExamCategory examCategory);

    /**
     * 修改题库分类
     * 
     * @param examCategory 题库分类
     * @return 结果
     */
    public int updateExamCategory(ExamCategory examCategory);

    /**
     * 批量删除题库分类
     * 
     * @param categoryIds 需要删除的题库分类主键集合
     * @return 结果
     */
    public int deleteExamCategoryByCategoryIds(Long[] categoryIds);

    /**
     * 删除题库分类信息
     * 
     * @param categoryId 题库分类主键
     * @return 结果
     */
    public int deleteExamCategoryByCategoryId(Long categoryId);
}









