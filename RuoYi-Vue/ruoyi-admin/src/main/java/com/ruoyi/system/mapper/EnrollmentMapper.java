package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.Enrollment;

/**
 * 学生选课记录Mapper接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface EnrollmentMapper 
{
    /**
     * 查询学生选课记录
     * 
     * @param enrollmentId 学生选课记录主键
     * @return 学生选课记录
     */
    public Enrollment selectEnrollmentByEnrollmentId(Long enrollmentId);

    /**
     * 查询学生选课记录列表
     * 
     * @param enrollment 学生选课记录
     * @return 学生选课记录集合
     */
    public List<Enrollment> selectEnrollmentList(Enrollment enrollment);

    /**
     * 新增学生选课记录
     * 
     * @param enrollment 学生选课记录
     * @return 结果
     */
    public int insertEnrollment(Enrollment enrollment);

    /**
     * 修改学生选课记录
     * 
     * @param enrollment 学生选课记录
     * @return 结果
     */
    public int updateEnrollment(Enrollment enrollment);

    /**
     * 删除学生选课记录
     * 
     * @param enrollmentId 学生选课记录主键
     * @return 结果
     */
    public int deleteEnrollmentByEnrollmentId(Long enrollmentId);

    /**
     * 批量删除学生选课记录
     * 
     * @param enrollmentIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteEnrollmentByEnrollmentIds(Long[] enrollmentIds);

    /**
     * 查询学生已选课程的排课时间（用于时间冲突检测）
     * 
     * @param studentId 学生ID
     * @return 排课时间列表
     */
    public List<com.ruoyi.system.domain.Schedule> selectStudentSchedules(Long studentId);

    /**
     * 查询学生已选课程的排课时间（包含课程名称，用于显示冲突信息）
     * 
     * @param studentId 学生ID
     * @return 排课时间列表（包含课程名称）
     */
    public List<com.ruoyi.system.domain.ScheduleWithCourse> selectStudentSchedulesWithCourse(Long studentId);

    /**
     * 查询当前学生的选课记录列表
     * 
     * @param studentId 学生ID
     * @return 选课记录列表
     */
    public List<Enrollment> selectEnrollmentListByStudentId(Long studentId);
}
