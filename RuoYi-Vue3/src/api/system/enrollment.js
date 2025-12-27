import request from '@/utils/request'

// 学生选课接口
export function selectCourse(data) {
  return request({
    url: '/enrollment/enrollment/select',
    method: 'post',
    data: data
  })
}

// 查询当前学生的已选课程
export function listMyCourses(query) {
  return request({
    url: '/enrollment/enrollment/myCourses',
    method: 'get',
    params: query
  })
}

// 学生退课接口
export function dropCourse(enrollmentId) {
  return request({
    url: '/enrollment/enrollment/drop/' + enrollmentId,
    method: 'delete'
  })
}

// 查询当前学生的课表
export function getMySchedule() {
  return request({
    url: '/enrollment/enrollment/mySchedule',
    method: 'get'
  })
}