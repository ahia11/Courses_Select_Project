import request from '@/utils/request'

// 查询课程班级信息列表
export function listCourse(query) {
  return request({
    url: '/course/course/list',
    method: 'get',
    params: query
  })
}

// 查询课程班级信息详细
export function getCourse(courseId) {
  return request({
    url: '/course/course/' + courseId,
    method: 'get'
  })
}

// 新增课程班级信息
export function addCourse(data) {
  return request({
    url: '/course/course',
    method: 'post',
    data: data
  })
}

// 修改课程班级信息
export function updateCourse(data) {
  return request({
    url: '/course/course',
    method: 'put',
    data: data
  })
}

// 删除课程班级信息
export function delCourse(courseId) {
  return request({
    url: '/course/course/' + courseId,
    method: 'delete'
  })
}

// 查询可选课程列表（学生选课市场）
export function listCourseMarket(query) {
  return request({
    url: '/course/course/market',
    method: 'get',
    params: query
  })
}

// 查询课程分组列表（菜单式显示）
export function listCourseMarketGrouped(query) {
  return request({
    url: '/course/course/market-grouped',
    method: 'get',
    params: query
  })
}