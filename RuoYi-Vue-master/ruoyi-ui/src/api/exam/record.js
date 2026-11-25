import request from '@/utils/request'

// 查询考试记录列表
export function listRecord(query) {
  return request({
    url: '/exam/record/list',
    method: 'get',
    params: query
  })
}

// 查询考试记录详细
export function getRecord(recordId) {
  return request({
    url: '/exam/record/' + recordId,
    method: 'get'
  })
}

// 删除考试记录
export function delRecord(recordId) {
  return request({
    url: '/exam/record/' + recordId,
    method: 'delete'
  })
}
