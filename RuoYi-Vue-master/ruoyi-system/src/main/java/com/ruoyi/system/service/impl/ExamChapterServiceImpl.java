package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.domain.ExamChapter;
import com.ruoyi.system.mapper.ExamChapterMapper;
import com.ruoyi.system.service.IExamChapterService;

/**
 * 章节Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@Service
public class ExamChapterServiceImpl implements IExamChapterService 
{
    @Autowired
    private ExamChapterMapper examChapterMapper;

    /**
     * 查询章节
     * 
     * @param chapterId 章节主键
     * @return 章节
     */
    @Override
    public ExamChapter selectExamChapterByChapterId(Long chapterId)
    {
        return examChapterMapper.selectExamChapterByChapterId(chapterId);
    }

    /**
     * 查询章节列表
     * 
     * @param examChapter 章节
     * @return 章节
     */
    @Override
    public List<ExamChapter> selectExamChapterList(ExamChapter examChapter)
    {
        return examChapterMapper.selectExamChapterList(examChapter);
    }

    /**
     * 根据等级ID查询章节列表
     * 
     * @param levelId 等级ID
     * @return 章节集合
     */
    @Override
    public List<ExamChapter> selectExamChapterListByLevelId(Long levelId)
    {
        return examChapterMapper.selectExamChapterListByLevelId(levelId);
    }

    /**
     * 根据岗位ID查询章节列表
     * 
     * @param positionId 岗位ID
     * @return 章节集合
     */
    @Override
    public List<ExamChapter> selectExamChapterListByPositionId(Long positionId)
    {
        return examChapterMapper.selectExamChapterListByPositionId(positionId);
    }

    /**
     * 新增章节
     * 
     * @param examChapter 章节
     * @return 结果
     */
    @Override
    public int insertExamChapter(ExamChapter examChapter)
    {
        return examChapterMapper.insertExamChapter(examChapter);
    }

    /**
     * 修改章节
     * 
     * @param examChapter 章节
     * @return 结果
     */
    @Override
    public int updateExamChapter(ExamChapter examChapter)
    {
        return examChapterMapper.updateExamChapter(examChapter);
    }

    /**
     * 批量删除章节
     * 
     * @param chapterIds 需要删除的章节主键
     * @return 结果
     */
    @Override
    public int deleteExamChapterByChapterIds(Long[] chapterIds)
    {
        return examChapterMapper.deleteExamChapterByChapterIds(chapterIds);
    }

    /**
     * 删除章节信息
     * 
     * @param chapterId 章节主键
     * @return 结果
     */
    @Override
    public int deleteExamChapterByChapterId(Long chapterId)
    {
        return examChapterMapper.deleteExamChapterByChapterId(chapterId);
    }
}



