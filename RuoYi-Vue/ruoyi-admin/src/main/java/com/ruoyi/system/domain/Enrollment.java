package com.ruoyi.system.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 学生选课记录对象 biz_enrollment
 * 
 * @author dearX
 * @date 2025-12-24
 */
public class Enrollment extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 选课记录ID */
    private Long enrollmentId;

    /** 学生ID */
    private Long studentId;

    /** 课程ID */
    private Long courseId;

    /** 冗余学号 */
    @Excel(name = "冗余学号")
    private String studentNo;

    /** 冗余姓名 */
    @Excel(name = "冗余姓名")
    private String studentName;

    /** 冗余课名 */
    @Excel(name = "冗余课名")
    private String courseName;

    /** 任课教师 */
    @Excel(name = "任课教师")
    private String teacherName;

    /** 学分 */
    @Excel(name = "学分")
    private Integer credits;

    /** 选课时间 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "选课时间", width = 30, dateFormat = "yyyy-MM-dd")
    private Date enrollTime;

    public void setEnrollmentId(Long enrollmentId) 
    {
        this.enrollmentId = enrollmentId;
    }

    public Long getEnrollmentId() 
    {
        return enrollmentId;
    }

    public void setStudentId(Long studentId) 
    {
        this.studentId = studentId;
    }

    public Long getStudentId() 
    {
        return studentId;
    }

    public void setCourseId(Long courseId) 
    {
        this.courseId = courseId;
    }

    public Long getCourseId() 
    {
        return courseId;
    }

    public void setStudentNo(String studentNo) 
    {
        this.studentNo = studentNo;
    }

    public String getStudentNo() 
    {
        return studentNo;
    }

    public void setStudentName(String studentName) 
    {
        this.studentName = studentName;
    }

    public String getStudentName() 
    {
        return studentName;
    }

    public void setCourseName(String courseName) 
    {
        this.courseName = courseName;
    }

    public String getCourseName()
    {
        return courseName;
    }

    public void setTeacherName(String teacherName)
    {
        this.teacherName = teacherName;
    }

    public String getTeacherName()
    {
        return teacherName;
    }

    public void setCredits(Integer credits)
    {
        this.credits = credits;
    }

    public Integer getCredits()
    {
        return credits;
    }

    public void setEnrollTime(Date enrollTime) 
    {
        this.enrollTime = enrollTime;
    }

    public Date getEnrollTime() 
    {
        return enrollTime;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("enrollmentId", getEnrollmentId())
            .append("studentId", getStudentId())
            .append("courseId", getCourseId())
            .append("studentNo", getStudentNo())
            .append("studentName", getStudentName())
            .append("courseName", getCourseName())
            .append("teacherName", getTeacherName())
            .append("credits", getCredits())
            .append("enrollTime", getEnrollTime())
            .toString();
    }
}
