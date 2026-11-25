import request from '@/utils/request'

// 查询等级列表
export function listLevel(query) {
  return request({
    url: '/exam/level/list',
    method: 'get',
    params: query
  })
}

// 根据岗位ID查询等级列表（不分页，用于下拉框）
export function listLevelByPosition(positionId) {
  return request({
    url: '/exam/level/listByPosition/' + positionId,
    method: 'get'
  })
}

// 查询所有启用的等级列表（不分页，用于下拉框）
export function listLevelAll() {
  return request({
    url: '/exam/level/listAll',
    method: 'get'
  })
}

// 查询等级详细
export function getLevel(levelId) {
  return request({
    url: '/exam/level/' + levelId,
    method: 'get'
  })
}

// 新增等级
export function addLevel(data) {
  return request({
    url: '/exam/level',
    method: 'post',
    data: data
  })
}

// 修改等级
export function updateLevel(data) {
  return request({
    url: '/exam/level',
    method: 'put',
    data: data
  })
}

// 删除等级
export function delLevel(levelId) {
  return request({
    url: '/exam/level/' + levelId,
    method: 'delete'
  })
}







