import request from '@/utils/request'

// 查询试题列表
export function listQuestion(query) {
  return request({
    url: '/exam/question/list',
    method: 'get',
    params: query
  })
}

// 根据等级ID查询试题列表
export function listQuestionByLevel(levelId) {
  return request({
    url: '/exam/question/listByLevel/' + levelId,
    method: 'get'
  })
}

// 根据岗位ID查询试题列表
export function listQuestionByPosition(positionId) {
  return request({
    url: '/exam/question/listByPosition/' + positionId,
    method: 'get'
  })
}

// 根据章节ID查询试题列表
export function listQuestionByChapter(chapterId) {
  return request({
    url: '/exam/question/listByChapter/' + chapterId,
    method: 'get'
  })
}

// 随机查询试题列表
export function randomQuestion(query) {
  return request({
    url: '/exam/question/random',
    method: 'get',
    params: query
  })
}

// 查询试题详细
export function getQuestion(questionId) {
  return request({
    url: '/exam/question/' + questionId,
    method: 'get'
  })
}

// 新增试题
export function addQuestion(data) {
  return request({
    url: '/exam/question',
    method: 'post',
    data: data
  })
}

// 修改试题
export function updateQuestion(data) {
  return request({
    url: '/exam/question',
    method: 'put',
    data: data
  })
}

// 删除试题
export function delQuestion(questionId) {
  return request({
    url: '/exam/question/' + questionId,
    method: 'delete'
  })
}

// 导出试题
export function exportQuestion(query) {
  return request({
    url: '/exam/question/export',
    method: 'post',
    params: query
  })
}



