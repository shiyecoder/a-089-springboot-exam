import request from '@/utils/request'

// 开始练习
export function startPractice(data) {
  return request({
    url: '/exam/practice/start',
    method: 'post',
    data: data
  })
}

// 获取练习题目
export function getPracticeQuestions(practiceId) {
  return request({
    url: '/exam/practice/questions/' + practiceId,
    method: 'get'
  })
}

// 提交练习答案
export function submitPracticeAnswer(data) {
  return request({
    url: '/exam/practice/answer',
    method: 'post',
    data: data
  })
}

// 获取练习结果
export function getPracticeResult(practiceId) {
  return request({
    url: '/exam/practice/result/' + practiceId,
    method: 'get'
  })
}
