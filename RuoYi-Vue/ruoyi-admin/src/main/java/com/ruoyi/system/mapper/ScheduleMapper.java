package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.Schedule;

/**
 * 排课时间Mapper接口
 * 
 * @author dearX
 * @date 2025-12-24
 */
public interface ScheduleMapper 
{
    /**
     * 查询排课时间
     * 
     * @param scheduleId 排课时间主键
     * @return 排课时间
     */
    public Schedule selectScheduleByScheduleId(Long scheduleId);

    /**
     * 查询排课时间列表
     * 
     * @param schedule 排课时间
     * @return 排课时间集合
     */
    public List<Schedule> selectScheduleList(Schedule schedule);

    /**
     * 新增排课时间
     * 
     * @param schedule 排课时间
     * @return 结果
     */
    public int insertSchedule(Schedule schedule);

    /**
     * 修改排课时间
     * 
     * @param schedule 排课时间
     * @return 结果
     */
    public int updateSchedule(Schedule schedule);

    /**
     * 删除排课时间
     * 
     * @param scheduleId 排课时间主键
     * @return 结果
     */
    public int deleteScheduleByScheduleId(Long scheduleId);

    /**
     * 批量删除排课时间
     * 
     * @param scheduleIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteScheduleByScheduleIds(Long[] scheduleIds);
}
