package com.ruoyi.system.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 排课时间对象 biz_schedule
 * 
 * @author dearX
 * @date 2025-12-24
 */
public class Schedule extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 排课ID */
    private Long scheduleId;

    /** 关联课程ID */
    private Long courseId;

    /** 星期几（存储格式：星期一、星期二等） */
    @Excel(name = "星期几")
    private String dayOfWeek;

    /** 节次（存储格式：7-8节、1-2节等） */
    @Excel(name = "节次")
    private String section;

    /** 周次范围（存储格式：1-8周周、9-16周周等） */
    @Excel(name = "周次范围")
    private String weekRange;

    public void setScheduleId(Long scheduleId) 
    {
        this.scheduleId = scheduleId;
    }

    public Long getScheduleId() 
    {
        return scheduleId;
    }
    public void setCourseId(Long courseId) 
    {
        this.courseId = courseId;
    }

    public Long getCourseId() 
    {
        return courseId;
    }
    public void setDayOfWeek(String dayOfWeek) 
    {
        this.dayOfWeek = dayOfWeek;
    }

    public String getDayOfWeek() 
    {
        return dayOfWeek;
    }
    public void setSection(String section) 
    {
        this.section = section;
    }

    public String getSection() 
    {
        return section;
    }
    public void setWeekRange(String weekRange) 
    {
        this.weekRange = weekRange;
    }

    public String getWeekRange() 
    {
        return weekRange;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("scheduleId", getScheduleId())
            .append("courseId", getCourseId())
            .append("dayOfWeek", getDayOfWeek())
            .append("section", getSection())
            .append("weekRange", getWeekRange())
            .toString();
    }
}
