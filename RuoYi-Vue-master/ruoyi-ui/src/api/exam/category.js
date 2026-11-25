import request from '@/utils/request'

// 查询题库分类列表
export function listCategory(query) {
  return request({
    url: '/exam/category/list',
    method: 'get',
    params: query
  })
}

// 查询题库分类详细
export function getCategory(categoryId) {
  return request({
    url: '/exam/category/' + categoryId,
    method: 'get'
  })
}

// 新增题库分类
export function addCategory(data) {
  return request({
    url: '/exam/category',
    method: 'post',
    data: data
  })
}

// 修改题库分类
export function updateCategory(data) {
  return request({
    url: '/exam/category',
    method: 'put',
    data: data
  })
}

// 删除题库分类
export function delCategory(categoryId) {
  return request({
    url: '/exam/category/' + categoryId,
    method: 'delete'
  })
}
