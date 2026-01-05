package com.ruoyi.system.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.system.domain.Course;
import com.ruoyi.system.service.ICourseService;
import com.ruoyi.system.domain.CourseGroup;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 课程班级信息Controller
 * 
 * @author dearX
 * @date 2025-12-24
 */
@RestController
@RequestMapping("/course/course")
public class CourseController extends BaseController
{
    @Autowired
    private ICourseService courseService;

    /**
     * 查询课程班级信息列表（管理员权限）
     */
    @PreAuthorize("@ss.hasPermi('course:course:list')")
    @GetMapping("/list")
    public TableDataInfo list(Course course)
    {
        startPage();
        List<Course> list = courseService.selectCourseList(course);
        return getDataTable(list);
    }

    /**
     * 查询可选课程列表（学生选课市场，允许已登录用户访问）
     */
    @PreAuthorize("isAuthenticated()")
    @GetMapping("/market")
    public TableDataInfo market(Course course)
    {
        startPage();
        // 查询所有状态的课程，让前端根据人数和状态决定是否可以选择
        // 注释掉强制设置status='0'的逻辑
        // if (course.getStatus() == null) {
        //     course.setStatus("0");
        // }
        List<Course> list = courseService.selectCourseList(course);
        return getDataTable(list);
    }

    /**
     * 查询课程分组列表（菜单式显示，允许已登录用户访问）
     */
    @PreAuthorize("isAuthenticated()")
    @GetMapping("/market-grouped")
    public AjaxResult marketGrouped(Course course)
    {
        List<CourseGroup> list = courseService.selectCourseGroupList(course);
        return AjaxResult.success(list);
    }

    /**
     * 导出课程班级信息列表
     */
    @PreAuthorize("@ss.hasPermi('course:course:export')")
    @Log(title = "课程班级信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Course course)
    {
        List<Course> list = courseService.selectCourseList(course);
        ExcelUtil<Course> util = new ExcelUtil<Course>(Course.class);
        util.exportExcel(response, list, "课程班级信息数据");
    }

    /**
     * 获取课程班级信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('course:course:query')")
    @GetMapping(value = "/{courseId}")
    public AjaxResult getInfo(@PathVariable("courseId") Long courseId)
    {
        return success(courseService.selectCourseByCourseId(courseId));
    }

    /**
     * 新增课程班级信息
     */
    @PreAuthorize("@ss.hasPermi('course:course:add')")
    @Log(title = "课程班级信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Course course)
    {
        return toAjax(courseService.insertCourse(course));
    }

    /**
     * 修改课程班级信息
     */
    @PreAuthorize("@ss.hasPermi('course:course:edit')")
    @Log(title = "课程班级信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Course course)
    {
        return toAjax(courseService.updateCourse(course));
    }

    /**
     * 删除课程班级信息
     */
    @PreAuthorize("@ss.hasPermi('course:course:remove')")
    @Log(title = "课程班级信息", businessType = BusinessType.DELETE)
	@DeleteMapping("/{courseIds}")
    public AjaxResult remove(@PathVariable Long[] courseIds)
    {
        return toAjax(courseService.deleteCourseByCourseIds(courseIds));
    }

}
