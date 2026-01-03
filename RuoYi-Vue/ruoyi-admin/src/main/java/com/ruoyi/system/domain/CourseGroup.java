package com.ruoyi.system.domain;

import java.util.List;

/**
 * 课程分组对象（按课程名称分组）
 *
 * @author dearX
 * @date 2025-12-31
 */
public class CourseGroup
{

    /** 课程名称 */
    private String courseName;

    /** 学分 */
    private Integer credit;

    /** 该课程的所有老师开课情况 */
    private List<Course> teachers;

    public CourseGroup() {
    }

    public CourseGroup(String courseName, Integer credit, List<Course> teachers) {
        this.courseName = courseName;
        this.credit = credit;
        this.teachers = teachers;
    }

    public String getCourseName() {
        return courseName;
    }

    public void setCourseName(String courseName) {
        this.courseName = courseName;
    }

    public Integer getCredit() {
        return credit;
    }

    public void setCredit(Integer credit) {
        this.credit = credit;
    }

    public List<Course> getTeachers() {
        return teachers;
    }

    public void setTeachers(List<Course> teachers) {
        this.teachers = teachers;
    }

    @Override
    public String toString() {
        return "CourseGroup{" +
                "courseName='" + courseName + '\'' +
                ", credit=" + credit +
                ", teachers=" + teachers +
                '}';
    }
}
