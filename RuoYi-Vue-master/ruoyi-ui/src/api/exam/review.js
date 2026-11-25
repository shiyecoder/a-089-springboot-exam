import request from '@/utils/request'

// 查询待批阅列表
export function listPendingReview(query) {
  return request({
    url: '/exam/review/list',
    method: 'get',
    params: query
  })
}

// 查询待批阅答案列表
export function getAnswerList(recordId) {
  return request({
    url: '/exam/review/answerList/' + recordId,
    method: 'get'
  })
}

// 批阅简答题
export function reviewAnswer(data) {
  return request({
    url: '/exam/review/review',
    method: 'post',
    data: data
  })
}

// 批量批阅
export function batchReview(answerList) {
  return request({
    url: '/exam/review/batchReview',
    method: 'post',
    data: answerList
  })
}
