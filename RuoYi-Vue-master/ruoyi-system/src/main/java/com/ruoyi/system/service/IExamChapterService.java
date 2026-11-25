package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.ExamChapter;

/**
 * 章节Service接口
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
public interface IExamChapterService 
{
    /**
     * 查询章节
     * 
     * @param chapterId 章节主键
     * @return 章节
     */
    public ExamChapter selectExamChapterByChapterId(Long chapterId);

    /**
     * 查询章节列表
     * 
     * @param examChapter 章节
     * @return 章节集合
     */
    public List<ExamChapter> selectExamChapterList(ExamChapter examChapter);

    /**
     * 根据等级ID查询章节列表
     * 
     * @param levelId 等级ID
     * @return 章节集合
     */
    public List<ExamChapter> selectExamChapterListByLevelId(Long levelId);

    /**
     * 根据岗位ID查询章节列表
     * 
     * @param positionId 岗位ID
     * @return 章节集合
     */
    public List<ExamChapter> selectExamChapterListByPositionId(Long positionId);

    /**
     * 新增章节
     * 
     * @param examChapter 章节
     * @return 结果
     */
    public int insertExamChapter(ExamChapter examChapter);

    /**
     * 修改章节
     * 
     * @param examChapter 章节
     * @return 结果
     */
    public int updateExamChapter(ExamChapter examChapter);

    /**
     * 批量删除章节
     * 
     * @param chapterIds 需要删除的章节主键集合
     * @return 结果
     */
    public int deleteExamChapterByChapterIds(Long[] chapterIds);

    /**
     * 删除章节信息
     * 
     * @param chapterId 章节主键
     * @return 结果
     */
    public int deleteExamChapterByChapterId(Long chapterId);
}



