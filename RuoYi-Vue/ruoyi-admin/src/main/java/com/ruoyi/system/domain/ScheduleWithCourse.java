package com.ruoyi.system.domain;

/**
 * 排课时间对象（包含课程名称，用于时间冲突检测时的错误提示）
 * 
 * @author dearX
 * @date 2025-12-24
 */
public class ScheduleWithCourse extends Schedule
{
    private static final long serialVersionUID = 1L;

    /** 课程名称 */
    private String courseName;
    /** 任课教师 */
    private String teacherName;
    /** 班级编号 */
    private String classNo;

    public String getCourseName() 
    {
        return courseName;
    }

    public void setCourseName(String courseName) 
    {
        this.courseName = courseName;
    }

    public String getTeacherName() {
        return teacherName;
    }

    public void setTeacherName(String teacherName) {
        this.teacherName = teacherName;
    }

    public String getClassNo() {
        return classNo;
    }

    public void setClassNo(String classNo) {
        this.classNo = classNo;
    }
}

