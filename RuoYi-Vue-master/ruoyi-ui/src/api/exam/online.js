import request from '@/utils/request'

// 开始考试
export function startExam(paperId) {
  return request({
    url: '/exam/online/start/' + paperId,
    method: 'post'
  })
}

// 获取题目列表
export function getQuestions(recordId) {
  return request({
    url: '/exam/online/questions/' + recordId,
    method: 'get'
  })
}

// 保存答案
export function saveAnswer(data) {
  return request({
    url: '/exam/online/saveAnswer',
    method: 'post',
    data: data
  })
}

// 批量保存答案
export function batchSaveAnswer(data) {
  return request({
    url: '/exam/online/batchSaveAnswer',
    method: 'post',
    data: data
  })
}

// 提交试卷
export function submitExam(recordId) {
  return request({
    url: '/exam/online/submit/' + recordId,
    method: 'post'
  })
}

// 获取考试结果
export function getResult(recordId) {
  return request({
    url: '/exam/online/result/' + recordId,
    method: 'get'
  })
}

// 获取可参加的考试列表
export function getAvailableExams(query) {
  return request({
    url: '/exam/online/availableList',
    method: 'get',
    params: query
  })
}

// 获取考试记录列表
export function getExamRecords(query) {
  return request({
    url: '/exam/online/records',
    method: 'get',
    params: query
  })
}

// 检查用户是否已参加考试
export function checkExamRecord(paperId) {
  return request({
    url: '/exam/online/checkRecord/' + paperId,
    method: 'get'
  })
}
