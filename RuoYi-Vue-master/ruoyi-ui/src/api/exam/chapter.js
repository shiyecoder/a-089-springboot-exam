import request from '@/utils/request'

// 查询章节列表（管理员端，需要权限）
export function listChapter(query) {
  return request({
    url: '/exam/chapter/list',
    method: 'get',
    params: query
  })
}

// 查询所有章节列表（考生端，无需权限）
export function listAllChapter(query) {
  return request({
    url: '/exam/chapter/all',
    method: 'get',
    params: query
  })
}

// 根据等级ID查询章节列表
export function listChapterByLevel(levelId) {
  return request({
    url: '/exam/chapter/listByLevel/' + levelId,
    method: 'get'
  })
}

// 根据岗位ID查询章节列表
export function listChapterByPosition(positionId) {
  return request({
    url: '/exam/chapter/listByPosition/' + positionId,
    method: 'get'
  })
}

// 查询章节详细
export function getChapter(chapterId) {
  return request({
    url: '/exam/chapter/' + chapterId,
    method: 'get'
  })
}

// 新增章节
export function addChapter(data) {
  return request({
    url: '/exam/chapter',
    method: 'post',
    data: data
  })
}

// 修改章节
export function updateChapter(data) {
  return request({
    url: '/exam/chapter',
    method: 'put',
    data: data
  })
}

// 删除章节
export function delChapter(chapterId) {
  return request({
    url: '/exam/chapter/' + chapterId,
    method: 'delete'
  })
}
