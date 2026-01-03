package com.ruoyi.system.service.impl;

import java.util.List;
import com.ruoyi.common.utils.DateUtils;
import com.ruoyi.common.utils.SecurityUtils;
import com.ruoyi.common.exception.ServiceException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.ruoyi.system.mapper.EnrollmentMapper;
import com.ruoyi.system.domain.Enrollment;
import com.ruoyi.system.service.IEnrollmentService;

// 引入相关的 Mapper 和 Domain
import com.ruoyi.system.mapper.StudentMapper;
import com.ruoyi.system.domain.Student;
import com.ruoyi.system.mapper.CourseMapper;
import com.ruoyi.system.domain.Course;
import com.ruoyi.system.domain.Schedule;
import com.ruoyi.system.domain.ScheduleWithCourse;

/**
 * 学生选课记录Service业务层处理
 * * @author dearX
 * @date 2025-12-24
 */
@Service
public class EnrollmentServiceImpl implements IEnrollmentService 
{
    @Autowired
    private EnrollmentMapper enrollmentMapper;

    @Autowired
    private StudentMapper studentMapper;

    @Autowired
    private CourseMapper courseMapper;

    /**
     * 查询学生选课记录
     */
    @Override
    public Enrollment selectEnrollmentByEnrollmentId(Long enrollmentId)
    {
        return enrollmentMapper.selectEnrollmentByEnrollmentId(enrollmentId);
    }

    /**
     * 查询学生选课记录列表
     */
    @Override
    public List<Enrollment> selectEnrollmentList(Enrollment enrollment)
    {
        return enrollmentMapper.selectEnrollmentList(enrollment);
    }

    /**
     * 新增学生选课记录
     */
    @Override
    public int insertEnrollment(Enrollment enrollment)
    {
        enrollment.setCreateTime(DateUtils.getNowDate());
        return enrollmentMapper.insertEnrollment(enrollment);
    }

    /**
     * 修改学生选课记录
     */
    @Override
    public int updateEnrollment(Enrollment enrollment)
    {
        return enrollmentMapper.updateEnrollment(enrollment);
    }

    /**
     * 批量删除学生选课记录
     */
    @Override
    public int deleteEnrollmentByEnrollmentIds(Long[] enrollmentIds)
    {
        return enrollmentMapper.deleteEnrollmentByEnrollmentIds(enrollmentIds);
    }

    /**
     * 删除学生选课记录信息
     */
    @Override
    public int deleteEnrollmentByEnrollmentId(Long enrollmentId)
    {
        return enrollmentMapper.deleteEnrollmentByEnrollmentId(enrollmentId);
    }

    // ================== 核心选课逻辑 ==================

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void selectCourse(Long courseId) {
        // 1. 获取当前登录系统用户ID
        Long sysUserId = SecurityUtils.getUserId();
        if (sysUserId == null) {
            throw new ServiceException("用户未登录，请先登录！");
        }

        // 2. 查询对应的学生档案
        Student student = studentMapper.selectStudentBySysUserId(sysUserId);

        // 3. 身份校验
        if (student == null) {
            throw new ServiceException("当前账号未绑定学生档案，无法选课！请先联系管理员绑定学生信息。");
        }
        // 双重校验：确保查出来的学生确实是当前登录用户
        if (!sysUserId.equals(student.getSysUserId())) {
            throw new ServiceException("身份校验异常，请联系管理员！");
        }

        // 4. 课程校验
        Course course = courseMapper.selectCourseByCourseId(courseId);
        if (course == null) {
            throw new ServiceException("课程不存在");
        }
        // status '0' 表示可选，'1' 表示已满
        if (!"0".equals(course.getStatus())) {
            throw new ServiceException("该课程暂未开放选课或已满");
        }

        // 5. 重复选课校验
        Enrollment params = new Enrollment();
        params.setStudentId(student.getStudentId());
        params.setCourseId(courseId);
        List<Enrollment> list = enrollmentMapper.selectEnrollmentList(params);
        if (list.size() > 0) {
            throw new ServiceException("您已选修过该课程，请勿重复选择！");
        }

        // 5.1 相同课程名称互斥性校验（不能选择同一个课程的不同老师班级）
        List<Enrollment> enrolledCourses = enrollmentMapper.selectEnrollmentListByStudentId(student.getStudentId());
        for (Enrollment enrolled : enrolledCourses) {
            // 检查课程名称相同但老师不同的情况
            if (course.getCourseName() != null && course.getCourseName().equals(enrolled.getCourseName())
                && course.getTeacherName() != null && !course.getTeacherName().equals(enrolled.getTeacherName())) {
                throw new ServiceException(String.format("您已选择《%s》课程（%s老师），不能再选择同一课程的其他老师班级！",
                    course.getCourseName(), enrolled.getTeacherName()));
            }
        }

        // 6. 时间冲突检测（使用包含课程名称的查询，以便显示详细错误信息）
        // 对于童颜老师的课程，跳过时间冲突检测
        if (!"童颜".equals(course.getTeacherName())) {
        List<ScheduleWithCourse> existingSchedules = enrollmentMapper.selectStudentSchedulesWithCourse(student.getStudentId());
        List<Schedule> newCourseSchedules = course.getScheduleList();
        if (newCourseSchedules != null && !newCourseSchedules.isEmpty()) {
            for (Schedule newSchedule : newCourseSchedules) {
                for (ScheduleWithCourse existingSchedule : existingSchedules) {
                    // 检测时间冲突：同一星期、同一节次、周次范围重叠
                    // dayOfWeek和section现在是String类型，直接比较字符串
                    if (newSchedule.getDayOfWeek() != null && existingSchedule.getDayOfWeek() != null
                        && newSchedule.getDayOfWeek().equals(existingSchedule.getDayOfWeek()) 
                        && newSchedule.getSection() != null && existingSchedule.getSection() != null
                        && newSchedule.getSection().equals(existingSchedule.getSection())) {
                        // 检测周次范围是否重叠（weekRange现在是String类型，如"1-8周周"）
                        if (hasWeekRangeOverlap(newSchedule.getWeekRange(), existingSchedule.getWeekRange())) {
                            // 构建详细的错误信息
                            String conflictTime = String.format("%s %s %s", 
                                existingSchedule.getDayOfWeek() != null ? existingSchedule.getDayOfWeek() : "",
                                existingSchedule.getSection() != null ? existingSchedule.getSection() : "",
                                existingSchedule.getWeekRange() != null ? existingSchedule.getWeekRange() : "");
                            String conflictCourse = existingSchedule.getCourseName() != null ? existingSchedule.getCourseName() : "未知课程";
                            throw new ServiceException(String.format("选课失败：该课程与已选课程《%s》时间冲突！冲突时间段：%s", 
                                conflictCourse, conflictTime.trim()));
                            }
                        }
                    }
                }
            }
        }

        // 7. 扣减库存 (原子操作，需要在 CourseMapper 中实现)
        int rows = courseMapper.incrementEnrollmentCount(courseId);
        if (rows <= 0) {
            throw new ServiceException("手慢了，课程名额已满！");
        }

        // 8. 插入选课记录（填充冗余字段）
        Enrollment enrollment = new Enrollment();
        enrollment.setCourseId(courseId);
        enrollment.setStudentId(student.getStudentId());
        enrollment.setStudentNo(student.getStudentNo());
        enrollment.setStudentName(student.getStudentName());
        enrollment.setCourseName(course.getCourseName());
        enrollment.setEnrollTime(DateUtils.getNowDate());
        
        enrollmentMapper.insertEnrollment(enrollment);
    }

    /**
     * 查询当前学生的已选课程列表
     */
    @Override
    public List<Enrollment> selectMyEnrollmentList() {
        Long sysUserId = SecurityUtils.getUserId();
        Student student = studentMapper.selectStudentBySysUserId(sysUserId);
        if (student == null) {
            throw new ServiceException("当前账号未绑定学生档案！");
        }
        return enrollmentMapper.selectEnrollmentListByStudentId(student.getStudentId());
    }

    /**
     * 学生退课业务（管理员可以退任何人的课，学生只能退自己的课）
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void dropCourse(Long enrollmentId) {
        // 1. 获取当前登录系统用户ID
        Long sysUserId = SecurityUtils.getUserId();
        
        // 2. 查询选课记录
        Enrollment enrollment = enrollmentMapper.selectEnrollmentByEnrollmentId(enrollmentId);
        if (enrollment == null) {
            throw new ServiceException("选课记录不存在");
        }
        
        // 3. 权限校验
        // 检查是否是管理员（admin角色）或教务老师（academic_affairs角色）
        boolean isAdmin = SecurityUtils.isAdmin(sysUserId);
        boolean isAcademicAffairs = SecurityUtils.hasRole("academic_affairs");

        if (!isAdmin && !isAcademicAffairs) {
            // 非管理员和非教务老师用户：必须绑定学生档案且只能退自己的课
            Student student = studentMapper.selectStudentBySysUserId(sysUserId);
            if (student == null) {
                throw new ServiceException("当前账号未绑定学生档案，无法退课！");
            }

            // 只能退自己的课
        if (!student.getStudentId().equals(enrollment.getStudentId())) {
            throw new ServiceException("无权操作他人的选课记录！");
            }
        }
        // 管理员和教务老师可以退任何人的课，无需额外校验
        
        // 5. 删除选课记录
        int deleteRows = enrollmentMapper.deleteEnrollmentByEnrollmentId(enrollmentId);
        if (deleteRows <= 0) {
            throw new ServiceException("退课失败");
        }
        
        // 6. 减少课程已选人数（原子操作，自动更新状态）
        int updateRows = courseMapper.decrementEnrollmentCount(enrollment.getCourseId());
        if (updateRows <= 0) {
            throw new ServiceException("更新课程信息失败");
        }
    }

    /**
     * 查询当前学生的课表数据（用于可视化显示）
     */
    @Override
    public List<ScheduleWithCourse> selectMySchedule() {
        Long sysUserId = SecurityUtils.getUserId();
        Student student = studentMapper.selectStudentBySysUserId(sysUserId);
        if (student == null) {
            throw new ServiceException("当前账号未绑定学生档案！");
        }
        return enrollmentMapper.selectStudentSchedulesWithCourse(student.getStudentId());
    }

    /**
     * 检测两个周次范围是否重叠
     * @param range1 周次范围1（格式：如"1-8周周"、"9-16周周"、"2-16周(双)周"）
     * @param range2 周次范围2
     * @return true表示有重叠，false表示无重叠
     */
    private boolean hasWeekRangeOverlap(String range1, String range2) {
        if (range1 == null || range2 == null || range1.isEmpty() || range2.isEmpty()) {
            // 如果任一范围为空，认为可能重叠（保守策略）
            return true;
        }
        
        // 提取周次范围的起始和结束周
        int[] weeks1 = parseWeekRange(range1);
        int[] weeks2 = parseWeekRange(range2);
        
        if (weeks1 == null || weeks2 == null) {
            // 解析失败，保守策略认为可能重叠
            return true;
        }
        
        // 判断两个范围是否重叠
        // 重叠条件：range1的开始 <= range2的结束 且 range1的结束 >= range2的开始
        return weeks1[0] <= weeks2[1] && weeks1[1] >= weeks2[0];
    }

    /**
     * 解析周次范围字符串，提取起始周和结束周
     * @param range 周次范围字符串（格式：如"1-8周周"、"9-16周周"、"2-16周(双)周"）
     * @return [起始周, 结束周]，解析失败返回null
     */
    private int[] parseWeekRange(String range) {
        if (range == null || range.isEmpty()) {
            return null;
        }
        
        try {
            // 提取数字部分，如"1-8周周" -> "1-8"
            String numbers = range.replaceAll("[^0-9-]", "").trim();
            if (numbers.isEmpty() || !numbers.contains("-")) {
                return null;
            }
            
            String[] parts = numbers.split("-");
            if (parts.length != 2) {
                return null;
            }
            
            int start = Integer.parseInt(parts[0].trim());
            int end = Integer.parseInt(parts[1].trim());
            
            return new int[]{start, end};
        } catch (Exception e) {
            return null;
        }
    }
}