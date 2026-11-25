package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.domain.ExamCategory;
import com.ruoyi.system.mapper.ExamCategoryMapper;
import com.ruoyi.system.service.IExamCategoryService;

/**
 * 题库分类Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@Service
public class ExamCategoryServiceImpl implements IExamCategoryService 
{
    @Autowired
    private ExamCategoryMapper examCategoryMapper;

    /**
     * 查询题库分类
     * 
     * @param categoryId 题库分类主键
     * @return 题库分类
     */
    @Override
    public ExamCategory selectExamCategoryByCategoryId(Long categoryId)
    {
        return examCategoryMapper.selectExamCategoryByCategoryId(categoryId);
    }

    /**
     * 查询题库分类列表
     * 
     * @param examCategory 题库分类
     * @return 题库分类
     */
    @Override
    public List<ExamCategory> selectExamCategoryList(ExamCategory examCategory)
    {
        return examCategoryMapper.selectExamCategoryList(examCategory);
    }

    /**
     * 根据类型查询分类列表
     * 
     * @param categoryType 分类类型
     * @return 题库分类集合
     */
    @Override
    public List<ExamCategory> selectExamCategoryListByType(String categoryType)
    {
        return examCategoryMapper.selectExamCategoryListByType(categoryType);
    }

    /**
     * 新增题库分类
     * 
     * @param examCategory 题库分类
     * @return 结果
     */
    @Override
    public int insertExamCategory(ExamCategory examCategory)
    {
        return examCategoryMapper.insertExamCategory(examCategory);
    }

    /**
     * 修改题库分类
     * 
     * @param examCategory 题库分类
     * @return 结果
     */
    @Override
    public int updateExamCategory(ExamCategory examCategory)
    {
        return examCategoryMapper.updateExamCategory(examCategory);
    }

    /**
     * 批量删除题库分类
     * 
     * @param categoryIds 需要删除的题库分类主键
     * @return 结果
     */
    @Override
    public int deleteExamCategoryByCategoryIds(Long[] categoryIds)
    {
        return examCategoryMapper.deleteExamCategoryByCategoryIds(categoryIds);
    }

    /**
     * 删除题库分类信息
     * 
     * @param categoryId 题库分类主键
     * @return 结果
     */
    @Override
    public int deleteExamCategoryByCategoryId(Long categoryId)
    {
        return examCategoryMapper.deleteExamCategoryByCategoryId(categoryId);
    }
}









