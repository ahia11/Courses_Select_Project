import request from '@/utils/request'

// 查询排课时间列表
export function listSchedule(query) {
  return request({
    url: '/schedule/schedule/list',
    method: 'get',
    params: query
  })
}

// 查询排课时间详细
export function getSchedule(scheduleId) {
  return request({
    url: '/schedule/schedule/' + scheduleId,
    method: 'get'
  })
}

// 新增排课时间
export function addSchedule(data) {
  return request({
    url: '/schedule/schedule',
    method: 'post',
    data: data
  })
}

// 修改排课时间
export function updateSchedule(data) {
  return request({
    url: '/schedule/schedule',
    method: 'put',
    data: data
  })
}

// 删除排课时间
export function delSchedule(scheduleId) {
  return request({
    url: '/schedule/schedule/' + scheduleId,
    method: 'delete'
  })
}
