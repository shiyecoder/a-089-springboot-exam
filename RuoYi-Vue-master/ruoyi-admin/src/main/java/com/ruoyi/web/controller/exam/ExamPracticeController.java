package com.ruoyi.web.controller.exam;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.domain.ExamWrongQuestion;
import com.ruoyi.system.service.IExamQuestionService;
import com.ruoyi.system.service.IExamWrongQuestionService;

/**
 * 题库练习Controller（考生端）
 * 
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/practice")
public class ExamPracticeController extends BaseController
{
    @Autowired
    private IExamQuestionService examQuestionService;

    @Autowired
    private IExamWrongQuestionService examWrongQuestionService;

    /**
     * 顺序练习（按顺序获取题目）
     */
    @GetMapping("/sequential")
    public AjaxResult sequentialPractice(
        @RequestParam(required = false) Long positionId,
        @RequestParam(required = false) Long levelId,
        @RequestParam(required = false) Long chapterId,
        @RequestParam(required = false) String questionType,
        @RequestParam(defaultValue = "1") Integer pageNum,
        @RequestParam(defaultValue = "10") Integer pageSize)
    {
        ExamQuestion examQuestion = new ExamQuestion();
        examQuestion.setPositionId(positionId);
        examQuestion.setLevelId(levelId);
        examQuestion.setChapterId(chapterId);
        examQuestion.setQuestionType(questionType);
        examQuestion.setStatus("0"); // 只查询正常状态的题目

        List<ExamQuestion> list = examQuestionService.selectExamQuestionList(examQuestion);
        
        // 分页处理
        int start = (pageNum - 1) * pageSize;
        int end = Math.min(start + pageSize, list.size());
        if (start >= list.size()) {
            return success(new java.util.ArrayList<>());
        }
        List<ExamQuestion> pageList = list.subList(start, end);

        return success(pageList);
    }

    /**
     * 随机练习（随机获取题目）
     */
    @GetMapping("/random")
    public AjaxResult randomPractice(
        @RequestParam(required = false) Long positionId,
        @RequestParam(required = false) Long levelId,
        @RequestParam(required = false) Long chapterId,
        @RequestParam(required = false) String questionType,
        @RequestParam(defaultValue = "10") Integer limit)
    {
        ExamQuestion examQuestion = new ExamQuestion();
        examQuestion.setPositionId(positionId);
        examQuestion.setLevelId(levelId);
        examQuestion.setChapterId(chapterId);
        examQuestion.setQuestionType(questionType);
        examQuestion.setStatus("0");

        List<ExamQuestion> list = examQuestionService.selectExamQuestionListRandom(examQuestion, limit);
        return success(list);
    }

    /**
     * 章节练习（按章节获取题目）
     */
    @GetMapping("/chapter/{chapterId}")
    public AjaxResult chapterPractice(
        @PathVariable("chapterId") Long chapterId,
        @RequestParam(defaultValue = "1") Integer pageNum,
        @RequestParam(defaultValue = "10") Integer pageSize)
    {
        List<ExamQuestion> list = examQuestionService.selectExamQuestionListByChapterId(chapterId);
        
        // 分页处理
        int start = (pageNum - 1) * pageSize;
        int end = Math.min(start + pageSize, list.size());
        if (start >= list.size()) {
            return success(new java.util.ArrayList<>());
        }
        List<ExamQuestion> pageList = list.subList(start, end);

        return success(pageList);
    }

    /**
     * 错题集练习
     */
    @GetMapping("/wrongQuestion")
    public AjaxResult wrongQuestionPractice(
        @RequestParam(defaultValue = "1") Integer pageNum,
        @RequestParam(defaultValue = "10") Integer pageSize)
    {
        Long userId = SecurityUtils.getUserId();
        List<ExamWrongQuestion> wrongList = examWrongQuestionService.selectExamWrongQuestionListByUserId(userId);
        
        // 过滤已掌握的
        wrongList.removeIf(wq -> "1".equals(wq.getIsMastered()));
        
        // 分页处理
        int start = (pageNum - 1) * pageSize;
        int end = Math.min(start + pageSize, wrongList.size());
        if (start >= wrongList.size()) {
            return success(new java.util.ArrayList<>());
        }
        List<ExamWrongQuestion> pageList = wrongList.subList(start, end);

        return success(pageList);
    }

    /**
     * 开始练习
     */
    @PostMapping("/start")
    public AjaxResult startPractice(@RequestBody java.util.Map<String, Object> params)
    {
        Long positionId = params.get("positionId") != null ? Long.valueOf(params.get("positionId").toString()) : null;
        Long levelId = params.get("levelId") != null ? Long.valueOf(params.get("levelId").toString()) : null;
        Long chapterId = params.get("chapterId") != null ? Long.valueOf(params.get("chapterId").toString()) : null;
        String practiceType = params.get("practiceType") != null ? params.get("practiceType").toString() : "theory";
        String mode = params.get("mode") != null ? params.get("mode").toString() : "sequential";
        Integer questionCount = params.get("questionCount") != null ? Integer.valueOf(params.get("questionCount").toString()) : 20;
        
        ExamQuestion examQuestion = new ExamQuestion();
        examQuestion.setPositionId(positionId);
        examQuestion.setLevelId(levelId);
        examQuestion.setChapterId(chapterId);
        examQuestion.setStatus("0"); // 只查询正常状态的题目
        
        // 根据练习类型过滤题型
        if ("theory".equals(practiceType)) {
            // 理论练习：只包含单选、多选、判断题
            // 不设置questionType，查询所有类型，前端可以过滤
        } else if ("skill".equals(practiceType)) {
            // 技能训练：只包含简答题
            examQuestion.setQuestionType("4");
        }
        
        List<ExamQuestion> questionList;
        
        if ("random".equals(mode)) {
            // 随机练习
            questionList = examQuestionService.selectExamQuestionListRandom(examQuestion, questionCount);
        } else {
            // 顺序练习
            List<ExamQuestion> allQuestions = examQuestionService.selectExamQuestionList(examQuestion);
            // 限制题目数量
            int limit = Math.min(questionCount, allQuestions.size());
            questionList = allQuestions.subList(0, limit);
        }
        
        // 生成一个临时的practiceId（使用时间戳+随机数）
        String practiceId = "practice_" + System.currentTimeMillis() + "_" + (int)(Math.random() * 1000);
        
        java.util.Map<String, Object> result = new java.util.HashMap<>();
        result.put("practiceId", practiceId);
        result.put("questionList", questionList);
        
        return success(result);
    }

    /**
     * 获取练习题目
     */
    @GetMapping("/questions/{practiceId}")
    public AjaxResult getPracticeQuestions(@PathVariable("practiceId") String practiceId)
    {
        // 由于practiceId是临时生成的，这里无法从数据库获取
        // 实际应该在前端保存题目列表，或者使用session/cache
        // 为了兼容现有前端代码，返回空列表
        return success(new java.util.ArrayList<>());
    }

    /**
     * 检查答案（实时判断对错）
     */
    @PostMapping("/checkAnswer")
    public AjaxResult checkAnswer(@RequestBody ExamQuestion question)
    {
        if (question.getQuestionId() == null) {
            return error("试题ID不能为空");
        }

        ExamQuestion fullQuestion = examQuestionService.selectExamQuestionByQuestionId(question.getQuestionId());
        if (fullQuestion == null) {
            return error("试题不存在");
        }

        // 判断答案是否正确（只判断理论题）
        String questionType = fullQuestion.getQuestionType();
        boolean isCorrect = false;
        String userAnswer = null;
        
        // 从请求中获取用户答案（需要前端传递）
        if (question.getOptionList() != null && !question.getOptionList().isEmpty()) {
            // 如果是选择题，从选项列表中提取答案
            java.util.List<String> selectedOptions = new java.util.ArrayList<>();
            for (com.ruoyi.system.domain.ExamOption option : question.getOptionList()) {
                if ("1".equals(option.getIsCorrect())) {
                    selectedOptions.add(option.getOptionId().toString());
                }
            }
            userAnswer = com.alibaba.fastjson2.JSON.toJSONString(selectedOptions);
        } else {
            // 其他情况，尝试从answer字段获取
            userAnswer = question.getAnswer();
        }
        
        if ("1".equals(questionType) || "2".equals(questionType) || "3".equals(questionType)) {
            // 理论题：判断用户答案是否正确
            isCorrect = checkAnswerCorrect(fullQuestion, userAnswer);
            
            // 如果答错，添加到错题集
            if (!isCorrect && userAnswer != null) {
                Long userId = SecurityUtils.getUserId();
                examWrongQuestionService.addWrongQuestion(userId, question.getQuestionId(), userAnswer);
            }
        } else if ("4".equals(questionType)) {
            // 简答题：不判断对错，只显示正确答案
            isCorrect = true; // 简答题不判断对错
        }

        java.util.Map<String, Object> result = new java.util.HashMap<>();
        result.put("isCorrect", isCorrect);
        result.put("correctAnswer", fullQuestion.getAnswer());
        result.put("analysis", fullQuestion.getAnalysis());

        return success(result);
    }

    /**
     * 检查答案是否正确
     */
    private boolean checkAnswerCorrect(ExamQuestion question, String userAnswer)
    {
        if (userAnswer == null || question.getAnswer() == null) {
            return false;
        }

        String questionType = question.getQuestionType();
        
        if ("1".equals(questionType)) {
            // 单选题：答案完全匹配
            return question.getAnswer().trim().equals(userAnswer.trim());
        } else if ("2".equals(questionType)) {
            // 多选题：答案集合完全匹配（顺序无关）
            try {
                List<String> correctAnswers = com.alibaba.fastjson2.JSON.parseArray(question.getAnswer(), String.class);
                List<String> userAnswers = com.alibaba.fastjson2.JSON.parseArray(userAnswer, String.class);
                
                if (correctAnswers.size() != userAnswers.size()) {
                    return false;
                }
                
                java.util.Set<String> correctSet = new java.util.HashSet<>(correctAnswers);
                java.util.Set<String> userSet = new java.util.HashSet<>(userAnswers);
                return correctSet.equals(userSet);
            } catch (Exception e) {
                return false;
            }
        } else if ("3".equals(questionType)) {
            // 判断题：答案完全匹配
            return question.getAnswer().trim().equals(userAnswer.trim());
        }
        
        return false;
    }

    /**
     * 获取练习结果
     * 注意：由于practiceId是临时生成的，实际数据应该由前端保存
     * 这里返回一个提示，建议前端使用sessionStorage保存练习数据
     */
    @GetMapping("/result/{practiceId}")
    public AjaxResult getPracticeResult(@PathVariable("practiceId") String practiceId)
    {
        // 由于practiceId是临时生成的，无法从数据库获取
        // 实际应该由前端在提交练习时保存答案数据到sessionStorage
        // 然后在结果页面从sessionStorage读取
        return error("练习结果数据应由前端保存，请使用sessionStorage存储练习数据");
    }
}

