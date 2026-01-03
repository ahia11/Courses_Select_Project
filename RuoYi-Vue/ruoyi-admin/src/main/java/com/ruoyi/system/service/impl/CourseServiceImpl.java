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
import com.ruoyi.system.domain.CourseGroup;
import java.util.stream.Collectors;
import java.util.Map;
import java.util.LinkedHashMap;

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
     * 查询课程分组列表（按课程名称分组，菜单式显示）
     *
     * @param course 课程班级信息
     * @return 课程分组集合
     */
    @Override
    public List<CourseGroup> selectCourseGroupList(Course course)
    {
        // 获取所有课程
        List<Course> allCourses = courseMapper.selectCourseList(course);

        // 按课程名称分组
        Map<String, List<Course>> courseMap = allCourses.stream()
                .collect(Collectors.groupingBy(Course::getCourseName, LinkedHashMap::new, Collectors.toList()));

        // 转换为CourseGroup对象
        List<CourseGroup> courseGroups = new ArrayList<>();
        for (Map.Entry<String, List<Course>> entry : courseMap.entrySet()) {
            String courseName = entry.getKey();
            List<Course> teachers = entry.getValue();

            // 确保教师列表不为空
            if (teachers == null || teachers.isEmpty()) {
                continue;
            }

            // 从第一个课程中获取学分（假设同一课程名称的学分相同）
            Integer credit = teachers.get(0) != null ? teachers.get(0).getCredits() : 0;

            CourseGroup courseGroup = new CourseGroup(courseName, credit, teachers);
            courseGroups.add(courseGroup);
        }

        return courseGroups;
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
