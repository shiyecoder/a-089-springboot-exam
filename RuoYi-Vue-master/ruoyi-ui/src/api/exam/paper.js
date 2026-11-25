import request from '@/utils/request'

// 查询试卷列表
export function listPaper(query) {
  return request({
    url: '/exam/paper/list',
    method: 'get',
    params: query
  })
}

// 查询试卷详细
export function getPaper(paperId) {
  return request({
    url: '/exam/paper/' + paperId,
    method: 'get'
  })
}

// 新增试卷
export function addPaper(data) {
  return request({
    url: '/exam/paper',
    method: 'post',
    data: data
  })
}

// 修改试卷
export function updatePaper(data) {
  return request({
    url: '/exam/paper',
    method: 'put',
    data: data
  })
}

// 删除试卷
export function delPaper(paperId) {
  return request({
    url: '/exam/paper/' + paperId,
    method: 'delete'
  })
}

// 发布试卷
export function publishPaper(paperId) {
  return request({
    url: '/exam/paper/publish/' + paperId,
    method: 'post'
  })
}

// 取消发布试卷
export function unpublishPaper(paperId) {
  return request({
    url: '/exam/paper/unpublish/' + paperId,
    method: 'post'
  })
}
