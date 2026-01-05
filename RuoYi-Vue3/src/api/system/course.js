import request from '@/utils/request'

// 查询课程列表
export function listCourse(query) {
  return request({
    url: '/course/course/list',
    method: 'get',
    params: query
  })
}


// 查询课程详细
export function getCourse(courseId) {
  return request({
    url: '/course/course/' + courseId,
    method: 'get'
  })
}


// 新增课程
export function addCourse(data) {
  return request({
    url: '/course/course',
    method: 'post',
    data: data
  })
}

// 修改课程
export function updateCourse(data) {
  return request({
    url: '/course/course',
    method: 'put',
    data: data
  })
}

// 删除课程
export function delCourse(courseId) {
  return request({
    url: '/course/course/' + courseId,
    method: 'delete'
  })
}

// 查询选课市场（学生选课用）
export function listCourseMarket(query) {
  return request({
    url: '/course/course/market',
    method: 'get',
    params: query
  })
}

// 查询选课市场分组（菜单式显示）
export function listCourseMarketGrouped(query) {
  return request({
    url: '/course/course/market-grouped',
    method: 'get',
    params: query
  })
}