package com.ruoyi.system.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.alibaba.fastjson2.JSON;
import com.ruoyi.common.utils.StringUtils;
import com.ruoyi.system.domain.ExamOption;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.domain.ExamLevel;
import com.ruoyi.system.domain.ExamPosition;
import com.ruoyi.system.domain.ExamChapter;
import com.ruoyi.system.mapper.ExamOptionMapper;
import com.ruoyi.system.mapper.ExamQuestionMapper;
import com.ruoyi.system.mapper.ExamLevelMapper;
import com.ruoyi.system.mapper.ExamPositionMapper;
import com.ruoyi.system.mapper.ExamChapterMapper;
import com.ruoyi.system.service.IExamQuestionService;

/**
 * 试题Service业务层处理
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@Service
public class ExamQuestionServiceImpl implements IExamQuestionService 
{
    @Autowired
    private ExamQuestionMapper examQuestionMapper;

    @Autowired
    private ExamOptionMapper examOptionMapper;

    @Autowired
    private ExamLevelMapper examLevelMapper;

    @Autowired
    private ExamPositionMapper examPositionMapper;

    @Autowired
    private ExamChapterMapper examChapterMapper;

    /**
     * 查询试题
     * 
     * @param questionId 试题主键
     * @return 试题
     */
    @Override
    public ExamQuestion selectExamQuestionByQuestionId(Long questionId)
    {
        ExamQuestion question = examQuestionMapper.selectExamQuestionByQuestionId(questionId);
        if (question != null) {
            // 查询选项列表
            List<ExamOption> optionList = examOptionMapper.selectExamOptionListByQuestionId(questionId);
            question.setOptionList(optionList);
            
            // 解析题目配图JSON
            if (StringUtils.isNotEmpty(question.getQuestionImages())) {
                try {
                    List<String> imageList = JSON.parseArray(question.getQuestionImages(), String.class);
                    question.setQuestionImageList(imageList);
                } catch (Exception e) {
                    // 解析失败，忽略
                }
            }
            
            // 设置岗位和等级信息
            if (question.getLevelId() != null) {
                ExamLevel level = examLevelMapper.selectExamLevelByLevelId(question.getLevelId());
                if (level != null) {
                    question.setLevelName(level.getLevelName());
                    question.setLevel(level.getLevelName());
                }
            }
            
            if (question.getPositionId() != null) {
                ExamPosition position = examPositionMapper.selectExamPositionByPositionId(question.getPositionId());
                if (position != null) {
                    question.setPositionName(position.getPositionName());
                    question.setPosition(position.getPositionName());
                }
            }
            
            // 如果positionId或levelId为空，尝试从章节获取
            if ((question.getPositionId() == null || question.getLevelId() == null) && question.getChapterId() != null) {
                ExamChapter chapter = examChapterMapper.selectExamChapterByChapterId(question.getChapterId());
                if (chapter != null) {
                    if (question.getPositionId() == null && chapter.getPositionId() != null) {
                        ExamPosition position = examPositionMapper.selectExamPositionByPositionId(chapter.getPositionId());
                        if (position != null) {
                            question.setPositionName(position.getPositionName());
                            question.setPosition(position.getPositionName());
                        }
                    }
                    if (question.getLevelId() == null && chapter.getLevelId() != null) {
                        ExamLevel level = examLevelMapper.selectExamLevelByLevelId(chapter.getLevelId());
                        if (level != null) {
                            question.setLevelName(level.getLevelName());
                            question.setLevel(level.getLevelName());
                        }
                    }
                }
            }
        }
        return question;
    }

    /**
     * 查询试题列表
     * 
     * @param examQuestion 试题
     * @return 试题
     */
    @Override
    public List<ExamQuestion> selectExamQuestionList(ExamQuestion examQuestion)
    {
        List<ExamQuestion> list = examQuestionMapper.selectExamQuestionList(examQuestion);
        // 为每个试题加载选项列表
        for (ExamQuestion question : list) {
            List<ExamOption> optionList = examOptionMapper.selectExamOptionListByQuestionId(question.getQuestionId());
            question.setOptionList(optionList);
        }
        return list;
    }

    /**
     * 根据等级ID查询试题列表
     * 
     * @param levelId 等级ID
     * @return 试题集合
     */
    @Override
    public List<ExamQuestion> selectExamQuestionListByLevelId(Long levelId)
    {
        return examQuestionMapper.selectExamQuestionListByLevelId(levelId);
    }

    /**
     * 根据岗位ID查询试题列表
     * 
     * @param positionId 岗位ID
     * @return 试题集合
     */
    @Override
    public List<ExamQuestion> selectExamQuestionListByPositionId(Long positionId)
    {
        return examQuestionMapper.selectExamQuestionListByPositionId(positionId);
    }

    /**
     * 根据章节ID查询试题列表
     * 
     * @param chapterId 章节ID
     * @return 试题集合
     */
    @Override
    public List<ExamQuestion> selectExamQuestionListByChapterId(Long chapterId)
    {
        ExamQuestion examQuestion = new ExamQuestion();
        examQuestion.setChapterId(chapterId);
        return selectExamQuestionList(examQuestion);
    }

    /**
     * 随机查询试题列表（用于随机练习）
     * 
     * @param examQuestion 试题
     * @param limit 数量限制
     * @return 试题集合
     */
    @Override
    public List<ExamQuestion> selectExamQuestionListRandom(ExamQuestion examQuestion, Integer limit)
    {
        List<ExamQuestion> list = examQuestionMapper.selectExamQuestionListRandom(examQuestion, limit);
        // 为每个试题加载选项列表
        for (ExamQuestion question : list) {
            List<ExamOption> optionList = examOptionMapper.selectExamOptionListByQuestionId(question.getQuestionId());
            question.setOptionList(optionList);
        }
        return list;
    }

    /**
     * 新增试题
     * 
     * @param examQuestion 试题
     * @return 结果
     */
    @Override
    @Transactional
    public int insertExamQuestion(ExamQuestion examQuestion)
    {
        // 处理题目配图JSON
        if (examQuestion.getQuestionImageList() != null && !examQuestion.getQuestionImageList().isEmpty()) {
            examQuestion.setQuestionImages(JSON.toJSONString(examQuestion.getQuestionImageList()));
        }
        
        // 如果positionId或levelId为空，根据chapterId设置
        if (examQuestion.getChapterId() != null) {
            ExamChapter chapter = examChapterMapper.selectExamChapterByChapterId(examQuestion.getChapterId());
            if (chapter != null) {
                if (examQuestion.getPositionId() == null) {
                    examQuestion.setPositionId(chapter.getPositionId());
                }
                if (examQuestion.getLevelId() == null) {
                    examQuestion.setLevelId(chapter.getLevelId());
                }
            }
        }
        
        int rows = examQuestionMapper.insertExamQuestion(examQuestion);
        
        // 插入选项
        if (examQuestion.getOptionList() != null && !examQuestion.getOptionList().isEmpty()) {
            for (ExamOption option : examQuestion.getOptionList()) {
                option.setQuestionId(examQuestion.getQuestionId());
            }
            examOptionMapper.batchInsertExamOption(examQuestion.getOptionList());
        }
        
        return rows;
    }

    /**
     * 修改试题
     * 
     * @param examQuestion 试题
     * @return 结果
     */
    @Override
    @Transactional
    public int updateExamQuestion(ExamQuestion examQuestion)
    {
        // 处理题目配图JSON
        if (examQuestion.getQuestionImageList() != null && !examQuestion.getQuestionImageList().isEmpty()) {
            examQuestion.setQuestionImages(JSON.toJSONString(examQuestion.getQuestionImageList()));
        }
        
        // 如果positionId或levelId为空，根据chapterId设置
        if (examQuestion.getChapterId() != null) {
            ExamChapter chapter = examChapterMapper.selectExamChapterByChapterId(examQuestion.getChapterId());
            if (chapter != null) {
                if (examQuestion.getPositionId() == null) {
                    examQuestion.setPositionId(chapter.getPositionId());
                }
                if (examQuestion.getLevelId() == null) {
                    examQuestion.setLevelId(chapter.getLevelId());
                }
            }
        }
        
        // 删除旧选项，插入新选项
        if (examQuestion.getOptionList() != null) {
            examOptionMapper.deleteExamOptionByQuestionId(examQuestion.getQuestionId());
            if (!examQuestion.getOptionList().isEmpty()) {
                for (ExamOption option : examQuestion.getOptionList()) {
                    option.setQuestionId(examQuestion.getQuestionId());
                }
                examOptionMapper.batchInsertExamOption(examQuestion.getOptionList());
            }
        }
        
        return examQuestionMapper.updateExamQuestion(examQuestion);
    }

    /**
     * 批量删除试题
     * 
     * @param questionIds 需要删除的试题主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteExamQuestionByQuestionIds(Long[] questionIds)
    {
        // 删除选项
        for (Long questionId : questionIds) {
            examOptionMapper.deleteExamOptionByQuestionId(questionId);
        }
        return examQuestionMapper.deleteExamQuestionByQuestionIds(questionIds);
    }

    /**
     * 删除试题信息
     * 
     * @param questionId 试题主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteExamQuestionByQuestionId(Long questionId)
    {
        // 删除选项
        examOptionMapper.deleteExamOptionByQuestionId(questionId);
        return examQuestionMapper.deleteExamQuestionByQuestionId(questionId);
    }
}



