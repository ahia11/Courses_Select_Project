package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.Course;
import com.ruoyi.system.domain.Schedule;

/**
 * 课程班级信息Mapper接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface CourseMapper 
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
     * 删除课程班级信息
     * 
     * @param courseId 课程班级信息主键
     * @return 结果
     */
    public int deleteCourseByCourseId(Long courseId);

    /**
     * 批量删除课程班级信息
     * 
     * @param courseIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteCourseByCourseIds(Long[] courseIds);

    /**
     * 批量删除排课时间
     * 
     * @param courseIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteScheduleByCourseIds(Long[] courseIds);
    
    /**
     * 批量新增排课时间
     * 
     * @param scheduleList 排课时间列表
     * @return 结果
     */
    public int batchSchedule(List<Schedule> scheduleList);
    

    /**
     * 通过课程班级信息主键删除排课时间信息
     * 
     * @param courseId 课程班级信息ID
     * @return 结果
     */
    public int deleteScheduleByCourseId(Long courseId);

    // 添加这个接口方法
    public int incrementEnrollmentCount(Long courseId);

    /**
     * 减少课程已选人数（退课时使用）
     * 
     * @param courseId 课程ID
     * @return 结果
     */
    public int decrementEnrollmentCount(Long courseId);
}
