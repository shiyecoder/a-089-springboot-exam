import request from '@/utils/request'

// 查询错题集列表（管理员端，需要权限）
export function listWrongQuestion(query) {
  return request({
    url: '/exam/wrongQuestion/list',
    method: 'get',
    params: query
  })
}

// 查询当前用户的错题集列表（考生端，无需权限）
export function listMyWrongQuestion(query) {
  return request({
    url: '/exam/wrongQuestion/myList',
    method: 'get',
    params: query
  })
}

// 删除错题（管理员端，需要权限）
export function delWrongQuestion(wrongId) {
  return request({
    url: '/exam/wrongQuestion/remove/' + wrongId,
    method: 'post'
  })
}

// 删除当前用户的错题（考生端，无需权限）
export function delMyWrongQuestion(wrongId) {
  return request({
    url: '/exam/wrongQuestion/delete/' + wrongId,
    method: 'post'
  })
}

// 清空错题集（考生端，无需权限）
export function clearWrongQuestion() {
  return request({
    url: '/exam/wrongQuestion/clear',
    method: 'post'
  })
}

// 添加错题到错题集（考生端，无需权限）
export function addWrongQuestion(data) {
  return request({
    url: '/exam/wrongQuestion/add',
    method: 'post',
    data: data
  })
}
