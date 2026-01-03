package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.Teacher;

/**
 * 教师档案Service接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface ITeacherService 
{
    /**
     * 查询教师档案
     * 
     * @param teacherId 教师档案主键
     * @return 教师档案
     */
    public Teacher selectTeacherByTeacherId(Long teacherId);

    /**
     * 查询教师档案列表
     * 
     * @param teacher 教师档案
     * @return 教师档案集合
     */
    public List<Teacher> selectTeacherList(Teacher teacher);

    /**
     * 新增教师档案
     * 
     * @param teacher 教师档案
     * @return 结果
     */
    public int insertTeacher(Teacher teacher);

    /**
     * 修改教师档案
     * 
     * @param teacher 教师档案
     * @return 结果
     */
    public int updateTeacher(Teacher teacher);

    /**
     * 批量删除教师档案
     * 
     * @param teacherIds 需要删除的教师档案主键集合
     * @return 结果
     */
    public int deleteTeacherByTeacherIds(Long[] teacherIds);

    /**
     * 删除教师档案信息
     * 
     * @param teacherId 教师档案主键
     * @return 结果
     */
    public int deleteTeacherByTeacherId(Long teacherId);

    /**
     * 查询当前老师自己教授的课程列表
     * 
     * @return 课程列表
     */
    public List<com.ruoyi.system.domain.Course> selectMyCourses();

    /**
     * 查询当前老师所带课程的学生名单
     * 
     * @return 选课记录列表
     */
    public List<com.ruoyi.system.domain.Enrollment> selectMyStudents();

    /**
     * 查询当前老师的课表数据（用于可视化显示）
     * 
     * @return 课表数据列表
     */
    public List<com.ruoyi.system.domain.ScheduleWithCourse> selectMySchedule();
}
