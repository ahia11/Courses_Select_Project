package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.Course;
import com.ruoyi.system.domain.CourseGroup;

/**
 * 课程班级信息Service接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface ICourseService 
{
    /**
     * 查询课程班级信息
     * 
     * @param courseId 课程班级信息主键
     * @return 课程班级信息
     */
    public Course selectCourseByCourseId(Long courseId);

    /**
     * 查询课程班级信息列表
     *
     * @param course 课程班级信息
     * @return 课程班级信息集合
     */
    public List<Course> selectCourseList(Course course);

    /**
     * 查询课程分组列表（按课程名称分组，菜单式显示）
     *
     * @param course 课程班级信息
     * @return 课程分组集合
     */
    public List<CourseGroup> selectCourseGroupList(Course course);

    /**
     * 新增课程班级信息
     * 
     * @param course 课程班级信息
     * @return 结果
     */
    public int insertCourse(Course course);

    /**
     * 修改课程班级信息
     * 
     * @param course 课程班级信息
     * @return 结果
     */
    public int updateCourse(Course course);

    /**
     * 批量删除课程班级信息
     * 
     * @param courseIds 需要删除的课程班级信息主键集合
     * @return 结果
     */
    public int deleteCourseByCourseIds(Long[] courseIds);

    /**
     * 删除课程班级信息信息
     * 
     * @param courseId 课程班级信息主键
     * @return 结果
     */
    public int deleteCourseByCourseId(Long courseId);
}
