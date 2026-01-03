package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.Teacher;

/**
 * 教师档案Mapper接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface TeacherMapper 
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
     * 删除教师档案
     * 
     * @param teacherId 教师档案主键
     * @return 结果
     */
    public int deleteTeacherByTeacherId(Long teacherId);

    /**
     * 批量删除教师档案
     * 
     * @param teacherIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteTeacherByTeacherIds(Long[] teacherIds);

    /**
     * 根据系统用户ID查询教师档案
     * 
     * @param sysUserId 系统用户ID
     * @return 教师档案
     */
    public Teacher selectTeacherBySysUserId(Long sysUserId);

    /**
     * 查询老师自己教授的课程列表
     * 
     * @param teacherName 教师姓名
     * @return 课程列表
     */
    public List<com.ruoyi.system.domain.Course> selectCoursesByTeacherName(String teacherName);

    /**
     * 查询老师所带课程的学生名单
     * 
     * @param teacherName 教师姓名
     * @return 选课记录列表
     */
    public List<com.ruoyi.system.domain.Enrollment> selectStudentsByTeacherName(String teacherName);
}
