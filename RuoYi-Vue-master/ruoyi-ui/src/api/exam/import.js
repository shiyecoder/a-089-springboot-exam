import request from '@/utils/request'

// 导入试题数据
export function importData(data) {
  return request({
    url: '/exam/import/importData',
    method: 'post',
    data: data
  })
}

// 下载导入模板
export function importTemplate() {
  return request({
    url: '/exam/import/importTemplate',
    method: 'post',
    responseType: 'blob'
  })
}









