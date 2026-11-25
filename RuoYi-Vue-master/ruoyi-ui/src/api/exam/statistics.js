import request from '@/utils/request'

// 获取考试统计看板数据
export function getExamStatistics(query) {
  return request({
    url: '/exam/statistics/dashboard',
    method: 'get',
    params: query
  })
}

// 获取成绩分布（汇总所有试卷）
export function getScoreDistribution(query) {
  return request({
    url: '/exam/statistics/scoreDistribution/all',
    method: 'get',
    params: query
  })
}

// 获取题目正确率
export function getQuestionAccuracy(query) {
  return request({
    url: '/exam/statistics/questionAccuracy',
    method: 'get',
    params: query
  })
}

// 获取学生个人统计信息
export function getStudentStatistics() {
  return request({
    url: '/exam/statistics/student',
    method: 'get'
  })
}

// 获取所有考生统计信息（管理员端）
export function getAllStudentsStatistics(userId) {
  return request({
    url: '/exam/statistics/allStudents',
    method: 'get',
    params: { userId }
  })
}

// 查询考试记录列表（用于统计页面）
export function getRecordList(query) {
  return request({
    url: '/exam/statistics/recordList',
    method: 'get',
    params: query
  })
}
