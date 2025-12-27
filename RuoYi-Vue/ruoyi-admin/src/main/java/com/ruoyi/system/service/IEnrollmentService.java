package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.Enrollment;

/**
 * 学生选课记录Service接口
 * * @author dearX
 * @date 2025-12-24
 */
public interface IEnrollmentService 
{
    /**
     * 查询学生选课记录
     */
    public Enrollment selectEnrollmentByEnrollmentId(Long enrollmentId);

    /**
     * 查询学生选课记录列表
     */
    public List<Enrollment> selectEnrollmentList(Enrollment enrollment);

    /**
     * 新增学生选课记录
     */
    public int insertEnrollment(Enrollment enrollment);

    /**
     * 修改学生选课记录
     */
    public int updateEnrollment(Enrollment enrollment);

    /**
     * 批量删除学生选课记录
     */
    public int deleteEnrollmentByEnrollmentIds(Long[] enrollmentIds);

    /**
     * 删除学生选课记录信息
     */
    public int deleteEnrollmentByEnrollmentId(Long enrollmentId);

    // ================== 新增方法 ==================

    /**
     * 学生核心选课业务
     * @param courseId 课程ID
     */
    public void selectCourse(Long courseId);

    /**
     * 查询当前学生的已选课程列表
     * @return 选课记录列表
     */
    public List<Enrollment> selectMyEnrollmentList();

    /**
     * 学生退课业务
     * @param enrollmentId 选课记录ID
     */
    public void dropCourse(Long enrollmentId);

    /**
     * 查询当前学生的课表数据（用于可视化显示）
     * @return 课表数据列表
     */
    public List<com.ruoyi.system.domain.ScheduleWithCourse> selectMySchedule();
}