import request from '@/utils/request'

// 查询教师档案列表
export function listTeacher(query) {
  return request({
    url: '/teacher/teacher/list',
    method: 'get',
    params: query
  })
}

// 查询教师档案详细
export function getTeacher(teacherId) {
  return request({
    url: '/teacher/teacher/' + teacherId,
    method: 'get'
  })
}

// 新增教师档案
export function addTeacher(data) {
  return request({
    url: '/teacher/teacher',
    method: 'post',
    data: data
  })
}

// 修改教师档案
export function updateTeacher(data) {
  return request({
    url: '/teacher/teacher',
    method: 'put',
    data: data
  })
}

// 删除教师档案
export function delTeacher(teacherId) {
  return request({
    url: '/teacher/teacher/' + teacherId,
    method: 'delete'
  })
}

// 查询当前老师自己教授的课程列表
export function listMyCourses(query) {
  return request({
    url: '/teacher/teacher/myCourses',
    method: 'get',
    params: query
  })
}

// 查询当前老师所带课程的学生名单
export function listMyStudents(query) {
  return request({
    url: '/teacher/teacher/myStudents',
    method: 'get',
    params: query
  })
}

// 查询当前老师的课表
export function getMySchedule() {
  return request({
    url: '/teacher/teacher/mySchedule',
    method: 'get'
  })
}