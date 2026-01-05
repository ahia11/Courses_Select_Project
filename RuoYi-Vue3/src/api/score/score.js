import request from '@/utils/request'

// 查询成绩信息列表
export function listScore(query) {
  return request({
    url: '/course/score/list',
    method: 'get',
    params: query
  })
}

// 查询成绩信息详细
export function getScore(scoreId) {
  return request({
    url: '/course/score/' + scoreId,
    method: 'get'
  })
}

// 新增成绩信息
export function addScore(data) {
  return request({
    url: '/course/score',
    method: 'post',
    data: data
  })
}

// 修改成绩信息
export function updateScore(data) {
  return request({
    url: '/course/score',
    method: 'put',
    data: data
  })
}

// 删除成绩信息
export function delScore(scoreId) {
  return request({
    url: '/course/score/' + scoreId,
    method: 'delete'
  })
}

// 导出成绩信息
export function exportScore(query) {
  return request({
    url: '/course/score/export',
    method: 'post',
    params: query
  })
}

// 根据选课ID获取成绩信息
export function getScoreByEnrollmentId(enrollmentId) {
  return request({
    url: '/course/score/enrollment/' + enrollmentId,
    method: 'get'
  })
}

// 根据学生ID获取成绩列表
export function getScoreListByStudentId(studentId) {
  return request({
    url: '/course/score/student/' + studentId,
    method: 'get'
  })
}

// 根据课程ID获取成绩列表
export function getScoreListByCourseId(courseId) {
  return request({
    url: '/course/score/course/' + courseId,
    method: 'get'
  })
}

// 计算总成绩和等级
export function calculateScore(data) {
  return request({
    url: '/course/score/calculate',
    method: 'post',
    data: data
  })
}

// 批量保存成绩
export function batchSaveScores(data) {
  return request({
    url: '/course/score/batch',
    method: 'post',
    data: data
  })
}

// 获取我的成绩列表
export function getMyScores() {
  return request({
    url: '/course/score/my-scores',
    method: 'get'
  })
}






