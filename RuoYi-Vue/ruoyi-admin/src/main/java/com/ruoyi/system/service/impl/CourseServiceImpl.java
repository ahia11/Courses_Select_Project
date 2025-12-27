package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import com.ruoyi.common.utils.StringUtils;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.domain.Schedule;
import com.ruoyi.system.mapper.CourseMapper;
import com.ruoyi.system.domain.Course;
import com.ruoyi.system.service.ICourseService;

/**
 * 课程班级信息Service业务层处理
 * 
 * @author dearX
 * @date 2025-12-24
 */
@Service
public class CourseServiceImpl implements ICourseService 
{
    @Autowired
    private CourseMapper courseMapper;

    /**
     * 查询课程班级信息
     * 
     * @param courseId 课程班级信息主键
     * @return 课程班级信息
     */
    @Override
    public Course selectCourseByCourseId(Long courseId)
    {
        return courseMapper.selectCourseByCourseId(courseId);
    }

    /**
     * 查询课程班级信息列表
     * 
     * @param course 课程班级信息
     * @return 课程班级信息
     */
    @Override
    public List<Course> selectCourseList(Course course)
    {
        return courseMapper.selectCourseList(course);
    }

    /**
     * 新增课程班级信息
     * 
     * @param course 课程班级信息
     * @return 结果
     */
    @Transactional
    @Override
    public int insertCourse(Course course)
    {
        course.setCreateTime(DateUtils.getNowDate());
        int rows = courseMapper.insertCourse(course);
        insertSchedule(course);
        return rows;
    }

    /**
     * 修改课程班级信息
     * 
     * @param course 课程班级信息
     * @return 结果
     */
    @Transactional
    @Override
    public int updateCourse(Course course)
    {
        courseMapper.deleteScheduleByCourseId(course.getCourseId());
        insertSchedule(course);
        return courseMapper.updateCourse(course);
    }

    /**
     * 批量删除课程班级信息
     * 
     * @param courseIds 需要删除的课程班级信息主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteCourseByCourseIds(Long[] courseIds)
    {
        courseMapper.deleteScheduleByCourseIds(courseIds);
        return courseMapper.deleteCourseByCourseIds(courseIds);
    }

    /**
     * 删除课程班级信息信息
     * 
     * @param courseId 课程班级信息主键
     * @return 结果
     */
    @Transactional
    @Override
    public int deleteCourseByCourseId(Long courseId)
    {
        courseMapper.deleteScheduleByCourseId(courseId);
        return courseMapper.deleteCourseByCourseId(courseId);
    }

    /**
     * 新增排课时间信息
     * 
     * @param course 课程班级信息对象
     */
    public void insertSchedule(Course course)
    {
        List<Schedule> scheduleList = course.getScheduleList();
        Long courseId = course.getCourseId();
        if (StringUtils.isNotNull(scheduleList))
        {
            List<Schedule> list = new ArrayList<Schedule>();
            for (Schedule schedule : scheduleList)
            {
                schedule.setCourseId(courseId);
                list.add(schedule);
            }
            if (list.size() > 0)
            {
                courseMapper.batchSchedule(list);
            }
        }
    }
}
