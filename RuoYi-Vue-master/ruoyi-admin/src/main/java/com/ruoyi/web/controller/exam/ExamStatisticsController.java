package com.ruoyi.web.controller.exam;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.ruoyi.common.core.page.TableDataInfo;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.system.domain.ExamRecord;
import com.ruoyi.system.domain.ExamPaper;
import com.ruoyi.system.domain.ExamAnswer;
import com.ruoyi.system.domain.ExamQuestion;
import com.ruoyi.system.service.IExamRecordService;
import com.ruoyi.system.service.IExamPaperService;
import com.ruoyi.system.service.IExamAnswerService;
import com.ruoyi.system.service.IExamQuestionService;

/**
 * 考试统计Controller（管理员端）
 *
 * @author ruoyi
 * @date 2025-01-01
 */
@RestController
@RequestMapping("/exam/statistics")
public class ExamStatisticsController extends BaseController
{
    @Autowired
    private IExamRecordService examRecordService;

    @Autowired
    private IExamPaperService examPaperService;

    @Autowired
    private IExamAnswerService examAnswerService;

    @Autowired
    private IExamQuestionService examQuestionService;

    /**
     * 获取考试统计看板数据
     */
    @PreAuthorize("@ss.hasPermi('exam:statistics:list')")
    @GetMapping("/dashboard")
    public AjaxResult dashboard()
    {
        ExamRecord examRecord = new ExamRecord();
        List<ExamRecord> allRecords = examRecordService.selectExamRecordList(examRecord);

        Map<String, Object> result = new HashMap<>();

        // 总考试次数
        result.put("totalExams", allRecords.size());

        // 总考生数（去重）
        long totalStudents = allRecords.stream()
            .map(ExamRecord::getUserId)
            .distinct()
            .count();
        result.put("totalStudents", totalStudents);

        // 已提交的考试
        List<ExamRecord> submittedRecords = allRecords.stream()
            .filter(r -> "2".equals(r.getStatus()) || "3".equals(r.getStatus()))
            .collect(java.util.stream.Collectors.toList());
        result.put("submittedExams", submittedRecords.size());

        // 已批阅的考试
        List<ExamRecord> reviewedRecords = allRecords.stream()
            .filter(r -> "3".equals(r.getStatus()))
            .collect(java.util.stream.Collectors.toList());
        result.put("reviewedExams", reviewedRecords.size());

        // 待批阅的考试
        result.put("pendingReviewExams", submittedRecords.size() - reviewedRecords.size());

        // 平均分
        if (!submittedRecords.isEmpty()) {
            BigDecimal totalScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            BigDecimal avgScore = totalScore.divide(
                BigDecimal.valueOf(submittedRecords.size()), 2, RoundingMode.HALF_UP);
            result.put("averageScore", avgScore);
        } else {
            result.put("averageScore", BigDecimal.ZERO);
        }

        // 及格率
        if (!submittedRecords.isEmpty()) {
            long passedCount = submittedRecords.stream()
                .filter(r -> "1".equals(r.getIsPassed()))
                .count();
            BigDecimal passRate = BigDecimal.valueOf(passedCount)
                .divide(BigDecimal.valueOf(submittedRecords.size()), 4, RoundingMode.HALF_UP)
                .multiply(BigDecimal.valueOf(100))
                .setScale(2, RoundingMode.HALF_UP);
            result.put("passRate", passRate);
        } else {
            result.put("passRate", BigDecimal.ZERO);
        }

        return success(result);
    }

    /**
     * 获取指定考试的统计信息
     */
    @PreAuthorize("@ss.hasPermi('exam:statistics:list')")
    @GetMapping("/paper/{paperId}")
    public AjaxResult paperStatistics(@PathVariable("paperId") Long paperId)
    {
        List<ExamRecord> records = examRecordService.selectExamRecordListByPaperId(paperId);

        // 只统计已提交的
        List<ExamRecord> submittedRecords = records.stream()
            .filter(r -> "2".equals(r.getStatus()) || "3".equals(r.getStatus()))
            .collect(java.util.stream.Collectors.toList());

        Map<String, Object> result = new HashMap<>();
        result.put("totalParticipants", records.size());
        result.put("submittedCount", submittedRecords.size());

        if (!submittedRecords.isEmpty()) {
            // 最高分
            BigDecimal maxScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .max(BigDecimal::compareTo)
                .orElse(BigDecimal.ZERO);
            result.put("maxScore", maxScore);

            // 最低分
            BigDecimal minScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .min(BigDecimal::compareTo)
                .orElse(BigDecimal.ZERO);
            result.put("minScore", minScore);

            // 平均分
            BigDecimal totalScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            BigDecimal avgScore = totalScore.divide(
                BigDecimal.valueOf(submittedRecords.size()), 2, RoundingMode.HALF_UP);
            result.put("averageScore", avgScore);

            // 及格人数
            long passedCount = submittedRecords.stream()
                .filter(r -> "1".equals(r.getIsPassed()))
                .count();
            result.put("passedCount", passedCount);

            // 及格率
            BigDecimal passRate = BigDecimal.valueOf(passedCount)
                .divide(BigDecimal.valueOf(submittedRecords.size()), 4, RoundingMode.HALF_UP)
                .multiply(BigDecimal.valueOf(100))
                .setScale(2, RoundingMode.HALF_UP);
            result.put("passRate", passRate);
        } else {
            result.put("maxScore", BigDecimal.ZERO);
            result.put("minScore", BigDecimal.ZERO);
            result.put("averageScore", BigDecimal.ZERO);
            result.put("passedCount", 0);
            result.put("passRate", BigDecimal.ZERO);
        }

        return success(result);
    }

    /**
     * 获取成绩分布统计
     */
    @PreAuthorize("@ss.hasPermi('exam:statistics:list')")
    @GetMapping("/scoreDistribution/{paperId}")
    public AjaxResult scoreDistribution(@PathVariable("paperId") Long paperId)
    {
        List<ExamRecord> records = examRecordService.selectExamRecordListByPaperId(paperId);

        List<ExamRecord> submittedRecords = records.stream()
            .filter(r -> ("2".equals(r.getStatus()) || "3".equals(r.getStatus()))
                && r.getFinalScore() != null)
            .collect(java.util.stream.Collectors.toList());

        Map<String, Integer> distribution = new HashMap<>();
        distribution.put("excellent", 0); // 90-100
        distribution.put("good", 0);      // 80-89
        distribution.put("medium", 0);    // 60-79
        distribution.put("poor", 0);       // 0-59

        for (ExamRecord record : submittedRecords) {
            BigDecimal score = record.getFinalScore();
            if (score.compareTo(BigDecimal.valueOf(90)) >= 0) {
                distribution.put("excellent", distribution.get("excellent") + 1);
            } else if (score.compareTo(BigDecimal.valueOf(80)) >= 0) {
                distribution.put("good", distribution.get("good") + 1);
            } else if (score.compareTo(BigDecimal.valueOf(60)) >= 0) {
                distribution.put("medium", distribution.get("medium") + 1);
            } else {
                distribution.put("poor", distribution.get("poor") + 1);
            }
        }

        return success(distribution);
    }

    /**
     * 获取所有试卷的成绩分布统计（汇总）
     */
    @PreAuthorize("@ss.hasPermi('exam:statistics:list')")
    @GetMapping("/scoreDistribution/all")
    public AjaxResult scoreDistributionAll()
    {
        ExamRecord examRecord = new ExamRecord();
        List<ExamRecord> allRecords = examRecordService.selectExamRecordList(examRecord);

        List<ExamRecord> submittedRecords = allRecords.stream()
            .filter(r -> ("2".equals(r.getStatus()) || "3".equals(r.getStatus()))
                && r.getFinalScore() != null)
            .collect(java.util.stream.Collectors.toList());

        Map<String, Integer> distribution = new HashMap<>();
        distribution.put("excellent", 0); // 90-100
        distribution.put("good", 0);      // 80-89
        distribution.put("medium", 0);    // 60-79
        distribution.put("poor", 0);       // 0-59

        for (ExamRecord record : submittedRecords) {
            BigDecimal score = record.getFinalScore();
            if (score.compareTo(BigDecimal.valueOf(90)) >= 0) {
                distribution.put("excellent", distribution.get("excellent") + 1);
            } else if (score.compareTo(BigDecimal.valueOf(80)) >= 0) {
                distribution.put("good", distribution.get("good") + 1);
            } else if (score.compareTo(BigDecimal.valueOf(60)) >= 0) {
                distribution.put("medium", distribution.get("medium") + 1);
            } else {
                distribution.put("poor", distribution.get("poor") + 1);
            }
        }

        return success(distribution);
    }

    /**
     * 获取题目正确率统计
     */
    @PreAuthorize("@ss.hasPermi('exam:statistics:list')")
    @GetMapping("/questionAccuracy")
    public AjaxResult questionAccuracy(Integer limit)
    {
        // 获取所有已提交的考试记录
        ExamRecord examRecord = new ExamRecord();
        examRecord.setStatus("2"); // 已提交
        List<ExamRecord> submittedRecords = examRecordService.selectExamRecordList(examRecord);
        examRecord.setStatus("3"); // 已批阅
        submittedRecords.addAll(examRecordService.selectExamRecordList(examRecord));

        // 统计每个题目的正确率
        Map<Long, Map<String, Object>> questionStats = new HashMap<>();

        for (ExamRecord record : submittedRecords) {
            List<ExamAnswer> answers = examAnswerService.selectExamAnswerListByRecordId(record.getRecordId());
            for (ExamAnswer answer : answers) {
                if (answer.getQuestion() == null) {
                    continue;
                }

                // 只统计理论题（简答题不计算正确率）
                String questionType = answer.getQuestion().getQuestionType();
                if ("4".equals(questionType)) {
                    continue;
                }

                Long questionId = answer.getQuestionId();
                questionStats.putIfAbsent(questionId, new HashMap<>());
                Map<String, Object> stats = questionStats.get(questionId);

                // 初始化
                if (!stats.containsKey("totalCount")) {
                    stats.put("totalCount", 0);
                    stats.put("correctCount", 0);
                    stats.put("questionId", questionId);
                    stats.put("questionTitle", answer.getQuestion().getQuestionTitle());
                }

                // 统计总数和正确数
                stats.put("totalCount", (Integer)stats.get("totalCount") + 1);
                if ("1".equals(answer.getIsCorrect())) {
                    stats.put("correctCount", (Integer)stats.get("correctCount") + 1);
                }
            }
        }

        // 计算正确率并排序
        List<Map<String, Object>> resultList = new java.util.ArrayList<>();
        for (Map<String, Object> stats : questionStats.values()) {
            int totalCount = (Integer)stats.get("totalCount");
            int correctCount = (Integer)stats.get("correctCount");
            double accuracy = totalCount > 0 ? (double)correctCount / totalCount * 100 : 0;
            stats.put("accuracy", Math.round(accuracy * 100.0) / 100.0);
            resultList.add(stats);
        }

        // 按正确率降序排序
        resultList.sort((a, b) -> {
            Double accuracyA = (Double)a.get("accuracy");
            Double accuracyB = (Double)b.get("accuracy");
            return accuracyB.compareTo(accuracyA);
        });

        // 限制返回数量
        if (limit != null && limit > 0) {
            resultList = resultList.stream()
                .limit(limit)
                .collect(java.util.stream.Collectors.toList());
        }

        return success(resultList);
    }

    /**
     * 获取学生个人统计信息（考生端）
     */
    @GetMapping("/student")
    public AjaxResult studentStatistics()
    {
        Long userId = SecurityUtils.getUserId();
        List<ExamRecord> myRecords = examRecordService.selectExamRecordListByUserId(userId);

        Map<String, Object> result = new HashMap<>();

        // 总参加考试次数
        result.put("totalExams", myRecords.size());

        // 已提交的考试
        List<ExamRecord> submittedRecords = myRecords.stream()
            .filter(r -> "2".equals(r.getStatus()) || "3".equals(r.getStatus()))
            .collect(java.util.stream.Collectors.toList());
        result.put("submittedExams", submittedRecords.size());

        // 进行中的考试
        long inProgressExams = myRecords.stream()
            .filter(r -> "1".equals(r.getStatus()))
            .count();
        result.put("inProgressExams", inProgressExams);

        // 已通过的考试
        long passedExams = submittedRecords.stream()
            .filter(r -> "1".equals(r.getIsPassed()))
            .count();
        result.put("passedExams", passedExams);

        // 平均分
        if (!submittedRecords.isEmpty()) {
            BigDecimal totalScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            BigDecimal avgScore = totalScore.divide(
                BigDecimal.valueOf(submittedRecords.size()), 2, RoundingMode.HALF_UP);
            result.put("averageScore", avgScore);

            // 最高分
            BigDecimal maxScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .max(BigDecimal::compareTo)
                .orElse(BigDecimal.ZERO);
            result.put("maxScore", maxScore);

            // 最低分
            BigDecimal minScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .min(BigDecimal::compareTo)
                .orElse(BigDecimal.ZERO);
            result.put("minScore", minScore);
        } else {
            result.put("averageScore", BigDecimal.ZERO);
            result.put("maxScore", BigDecimal.ZERO);
            result.put("minScore", BigDecimal.ZERO);
        }

        // 通过率
        if (!submittedRecords.isEmpty()) {
            BigDecimal passRate = BigDecimal.valueOf(passedExams)
                .divide(BigDecimal.valueOf(submittedRecords.size()), 4, RoundingMode.HALF_UP)
                .multiply(BigDecimal.valueOf(100))
                .setScale(2, RoundingMode.HALF_UP);
            result.put("passRate", passRate);
        } else {
            result.put("passRate", BigDecimal.ZERO);
        }

        // 最近5次考试记录
        List<Map<String, Object>> recentExams = myRecords.stream()
            .sorted((a, b) -> b.getCreateTime().compareTo(a.getCreateTime()))
            .limit(5)
            .map(r -> {
                Map<String, Object> exam = new HashMap<>();
                exam.put("recordId", r.getRecordId());
                exam.put("paperId", r.getPaperId());
                // 加载考试信息
                String paperName = "";
                if (r.getPaperId() != null) {
                    ExamPaper paper = examPaperService.selectExamPaperByPaperId(r.getPaperId());
                    if (paper != null) {
                        paperName = paper.getPaperName();
                    }
                }
                exam.put("paperName", paperName);
                exam.put("finalScore", r.getFinalScore());
                exam.put("status", r.getStatus());
                exam.put("isPassed", r.getIsPassed());
                exam.put("submitTime", r.getSubmitTime());
                return exam;
            })
            .collect(java.util.stream.Collectors.toList());
        result.put("recentExams", recentExams);

        return success(result);
    }

    /**
     * 获取所有考生统计信息（管理员端，可按考生筛选）
     */
    @PreAuthorize("@ss.hasPermi('exam:statistics:list')")
    @GetMapping("/allStudents")
    public AjaxResult allStudentsStatistics(Long userId)
    {
        ExamRecord examRecord = new ExamRecord();
        if (userId != null) {
            examRecord.setUserId(userId);
        }
        List<ExamRecord> allRecords = examRecordService.selectExamRecordList(examRecord);

        Map<String, Object> result = new HashMap<>();

        // 总考生数（去重）
        long totalStudents = allRecords.stream()
            .map(ExamRecord::getUserId)
            .distinct()
            .count();
        result.put("totalStudents", totalStudents);

        // 总考试次数
        result.put("totalExams", allRecords.size());

        // 已提交的考试
        List<ExamRecord> submittedRecords = allRecords.stream()
            .filter(r -> "2".equals(r.getStatus()) || "3".equals(r.getStatus()))
            .collect(java.util.stream.Collectors.toList());
        result.put("submittedExams", submittedRecords.size());

        // 平均分
        if (!submittedRecords.isEmpty()) {
            BigDecimal totalScore = submittedRecords.stream()
                .filter(r -> r.getFinalScore() != null)
                .map(ExamRecord::getFinalScore)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
            BigDecimal avgScore = totalScore.divide(
                BigDecimal.valueOf(submittedRecords.size()), 2, RoundingMode.HALF_UP);
            result.put("averageScore", avgScore);
        } else {
            result.put("averageScore", BigDecimal.ZERO);
        }

        // 及格率
        if (!submittedRecords.isEmpty()) {
            long passedCount = submittedRecords.stream()
                .filter(r -> "1".equals(r.getIsPassed()))
                .count();
            BigDecimal passRate = BigDecimal.valueOf(passedCount)
                .divide(BigDecimal.valueOf(submittedRecords.size()), 4, RoundingMode.HALF_UP)
                .multiply(BigDecimal.valueOf(100))
                .setScale(2, RoundingMode.HALF_UP);
            result.put("passRate", passRate);
        } else {
            result.put("passRate", BigDecimal.ZERO);
        }

        // 按考生统计
        Map<Long, Map<String, Object>> studentStats = new HashMap<>();
        for (ExamRecord record : allRecords) {
            Long uid = record.getUserId();
            studentStats.putIfAbsent(uid, new HashMap<>());
            Map<String, Object> stats = studentStats.get(uid);

            stats.put("userId", uid);
            stats.put("userName", record.getUserName() != null ? record.getUserName() : "");
            stats.put("nickName", record.getNickName() != null ? record.getNickName() : "");

            // 统计该考生的考试次数
            long examCount = allRecords.stream()
                .filter(r -> r.getUserId().equals(uid))
                .count();
            stats.put("examCount", examCount);

            // 统计该考生已提交的考试
            long submittedCount = allRecords.stream()
                .filter(r -> r.getUserId().equals(uid) && ("2".equals(r.getStatus()) || "3".equals(r.getStatus())))
                .count();
            stats.put("submittedCount", submittedCount);

            // 计算该考生的平均分
            List<ExamRecord> studentSubmitted = allRecords.stream()
                .filter(r -> r.getUserId().equals(uid) && ("2".equals(r.getStatus()) || "3".equals(r.getStatus())) && r.getFinalScore() != null)
                .collect(java.util.stream.Collectors.toList());
            if (!studentSubmitted.isEmpty()) {
                BigDecimal studentTotalScore = studentSubmitted.stream()
                    .map(ExamRecord::getFinalScore)
                    .reduce(BigDecimal.ZERO, BigDecimal::add);
                BigDecimal studentAvgScore = studentTotalScore.divide(
                    BigDecimal.valueOf(studentSubmitted.size()), 2, RoundingMode.HALF_UP);
                stats.put("averageScore", studentAvgScore);

                // 最高分
                BigDecimal studentMaxScore = studentSubmitted.stream()
                    .map(ExamRecord::getFinalScore)
                    .max(BigDecimal::compareTo)
                    .orElse(BigDecimal.ZERO);
                stats.put("maxScore", studentMaxScore);
            } else {
                stats.put("averageScore", BigDecimal.ZERO);
                stats.put("maxScore", BigDecimal.ZERO);
            }

            // 通过次数
            long passedCount = allRecords.stream()
                .filter(r -> r.getUserId().equals(uid) && "1".equals(r.getIsPassed()))
                .count();
            stats.put("passedCount", passedCount);
        }

        result.put("studentStats", new java.util.ArrayList<>(studentStats.values()));

        return success(result);
    }

    /**
     * 查询考试记录列表（用于统计页面）
     */
    @PreAuthorize("@ss.hasPermi('exam:statistics:list')")
    @GetMapping("/recordList")
    public TableDataInfo recordList(ExamRecord examRecord)
    {
        startPage();
        List<ExamRecord> list = examRecordService.selectExamRecordList(examRecord);
        return getDataTable(list);
    }
}


