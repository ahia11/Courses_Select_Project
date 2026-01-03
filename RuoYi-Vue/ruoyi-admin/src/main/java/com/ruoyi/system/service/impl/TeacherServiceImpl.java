package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.exception.ServiceException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.system.mapper.TeacherMapper;
import com.ruoyi.system.mapper.CourseMapper;
import com.ruoyi.system.domain.Teacher;
import com.ruoyi.system.service.ITeacherService;

/**
 * 教师档案Service业务层处理
 * 
 * @author dearX
 * @date 2025-12-24
 */
@Service
public class TeacherServiceImpl implements ITeacherService 
{
    @Autowired
    private TeacherMapper teacherMapper;

    @Autowired
    private CourseMapper courseMapper;

    /**
     * 查询教师档案
     * 
     * @param teacherId 教师档案主键
     * @return 教师档案
     */
    @Override
    public Teacher selectTeacherByTeacherId(Long teacherId)
    {
        return teacherMapper.selectTeacherByTeacherId(teacherId);
    }

    /**
     * 查询教师档案列表
     * 
     * @param teacher 教师档案
     * @return 教师档案
     */
    @Override
    public List<Teacher> selectTeacherList(Teacher teacher)
    {
        return teacherMapper.selectTeacherList(teacher);
    }

    /**
     * 新增教师档案
     * 
     * @param teacher 教师档案
     * @return 结果
     */
    @Override
    public int insertTeacher(Teacher teacher)
    {
        teacher.setCreateTime(DateUtils.getNowDate());
        return teacherMapper.insertTeacher(teacher);
    }

    /**
     * 修改教师档案
     * 
     * @param teacher 教师档案
     * @return 结果
     */
    @Override
    public int updateTeacher(Teacher teacher)
    {
        teacher.setUpdateTime(DateUtils.getNowDate());
        return teacherMapper.updateTeacher(teacher);
    }

    /**
     * 批量删除教师档案
     * 
     * @param teacherIds 需要删除的教师档案主键
     * @return 结果
     */
    @Override
    public int deleteTeacherByTeacherIds(Long[] teacherIds)
    {
        return teacherMapper.deleteTeacherByTeacherIds(teacherIds);
    }

    /**
     * 删除教师档案信息
     * 
     * @param teacherId 教师档案主键
     * @return 结果
     */
    @Override
    public int deleteTeacherByTeacherId(Long teacherId)
    {
        return teacherMapper.deleteTeacherByTeacherId(teacherId);
    }

    /**
     * 查询当前老师自己教授的课程列表
     */
    @Override
    public List<com.ruoyi.system.domain.Course> selectMyCourses()
    {
        Long sysUserId = SecurityUtils.getUserId();
        Teacher teacher = teacherMapper.selectTeacherBySysUserId(sysUserId);
        if (teacher == null) {
            throw new ServiceException("当前账号未绑定教师档案！");
        }
        return teacherMapper.selectCoursesByTeacherName(teacher.getTeacherName());
    }

    /**
     * 查询当前老师所带课程的学生名单
     */
    @Override
    public List<com.ruoyi.system.domain.Enrollment> selectMyStudents()
    {
        Long sysUserId = SecurityUtils.getUserId();
        Teacher teacher = teacherMapper.selectTeacherBySysUserId(sysUserId);
        if (teacher == null) {
            throw new ServiceException("当前账号未绑定教师档案！");
        }
        return teacherMapper.selectStudentsByTeacherName(teacher.getTeacherName());
    }

    /**
     * 查询当前老师的课表数据（用于可视化显示）
     */
    @Override
    public List<com.ruoyi.system.domain.ScheduleWithCourse> selectMySchedule()
    {
        Long sysUserId = SecurityUtils.getUserId();
        Teacher teacher = teacherMapper.selectTeacherBySysUserId(sysUserId);
        if (teacher == null) {
            throw new ServiceException("当前账号未绑定教师档案！");
        }
        // 查询老师教授的课程
        List<com.ruoyi.system.domain.Course> courses = teacherMapper.selectCoursesByTeacherName(teacher.getTeacherName());
        // 查询这些课程的排课信息
        List<com.ruoyi.system.domain.ScheduleWithCourse> scheduleList = new java.util.ArrayList<>();
        for (com.ruoyi.system.domain.Course course : courses) {
            com.ruoyi.system.domain.Course courseWithSchedule = courseMapper.selectCourseByCourseId(course.getCourseId());
            if (courseWithSchedule != null && courseWithSchedule.getScheduleList() != null) {
                for (com.ruoyi.system.domain.Schedule schedule : courseWithSchedule.getScheduleList()) {
                    com.ruoyi.system.domain.ScheduleWithCourse scheduleWithCourse = new com.ruoyi.system.domain.ScheduleWithCourse();
                    scheduleWithCourse.setScheduleId(schedule.getScheduleId());
                    scheduleWithCourse.setCourseId(schedule.getCourseId());
                    scheduleWithCourse.setDayOfWeek(schedule.getDayOfWeek());
                    scheduleWithCourse.setSection(schedule.getSection());
                    scheduleWithCourse.setWeekRange(schedule.getWeekRange());
                    scheduleWithCourse.setCourseName(course.getCourseName());
                    scheduleWithCourse.setTeacherName(course.getTeacherName());
                    scheduleWithCourse.setClassNo(course.getClassNo());
                    scheduleList.add(scheduleWithCourse);
                }
            }
        }
        return scheduleList;
    }
}
