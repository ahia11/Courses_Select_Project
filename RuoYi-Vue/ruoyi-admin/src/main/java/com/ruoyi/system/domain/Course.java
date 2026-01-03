package com.ruoyi.system.domain;

import java.util.List;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 课程班级信息对象 biz_course
 * 
 * @author dearX
 * @date 2025-12-24
 */
public class Course extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 课程ID */
    private Long courseId;

    /** 课程代码 */
    @Excel(name = "课程代码")
    private String courseCode;

    /** 课程名称 */
    @Excel(name = "课程名称")
    private String courseName;

    /** 班级编号 */
    @Excel(name = "班级编号")
    private String classNo;

    /** 授课教师 */
    @Excel(name = "授课教师")
    private String teacherName;

    /** 课程容量 */
    @Excel(name = "课程容量")
    private Integer capacity;

    /** 已选人数 */
    @Excel(name = "已选人数")
    private Integer enrolledNum;

    /** 课程状态(0=可选,1=已满) */
    @Excel(name = "课程状态(0=可选,1=已满)")
    private String status;

    /** 学分 */
    @Excel(name = "学分")
    private Integer credits;

    /** 排课时间信息 */
    private List<Schedule> scheduleList;

    public void setCourseId(Long courseId) 
    {
        this.courseId = courseId;
    }

    public Long getCourseId() 
    {
        return courseId;
    }

    public void setCourseCode(String courseCode) 
    {
        this.courseCode = courseCode;
    }

    public String getCourseCode() 
    {
        return courseCode;
    }

    public void setCourseName(String courseName) 
    {
        this.courseName = courseName;
    }

    public String getCourseName() 
    {
        return courseName;
    }

    public void setClassNo(String classNo) 
    {
        this.classNo = classNo;
    }

    public String getClassNo() 
    {
        return classNo;
    }

    public void setTeacherName(String teacherName) 
    {
        this.teacherName = teacherName;
    }

    public String getTeacherName() 
    {
        return teacherName;
    }

    public void setCapacity(Integer capacity) 
    {
        this.capacity = capacity;
    }

    public Integer getCapacity() 
    {
        return capacity;
    }

    public void setEnrolledNum(Integer enrolledNum) 
    {
        this.enrolledNum = enrolledNum;
    }

    public Integer getEnrolledNum() 
    {
        return enrolledNum;
    }

    public void setStatus(String status) 
    {
        this.status = status;
    }

    public String getStatus() 
    {
        return status;
    }

    public void setCredits(Integer credits) 
    {
        this.credits = credits;
    }

    public Integer getCredits() 
    {
        return credits;
    }

    public List<Schedule> getScheduleList()
    {
        return scheduleList;
    }

    public void setScheduleList(List<Schedule> scheduleList)
    {
        this.scheduleList = scheduleList;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("courseId", getCourseId())
            .append("courseCode", getCourseCode())
            .append("courseName", getCourseName())
            .append("classNo", getClassNo())
            .append("teacherName", getTeacherName())
            .append("capacity", getCapacity())
            .append("enrolledNum", getEnrolledNum())
            .append("status", getStatus())
            .append("credits", getCredits())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("scheduleList", getScheduleList())
            .toString();
    }
}
