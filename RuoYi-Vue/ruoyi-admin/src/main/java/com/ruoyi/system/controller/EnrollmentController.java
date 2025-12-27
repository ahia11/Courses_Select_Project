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
import com.ruoyi.common.exception.ServiceException;
import com.ruoyi.system.domain.Enrollment;
import com.ruoyi.system.service.IEnrollmentService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 学生选课记录Controller
 * 
 * @author dearX
 * @date 2025-12-24
 */
@RestController
@RequestMapping("/enrollment/enrollment")
public class EnrollmentController extends BaseController
{
    @Autowired
    private IEnrollmentService enrollmentService;

    /**
     * 查询学生选课记录列表
     */
    @PreAuthorize("@ss.hasPermi('enrollment:enrollment:list')")
    @GetMapping("/list")
    public TableDataInfo list(Enrollment enrollment)
    {
        startPage();
        List<Enrollment> list = enrollmentService.selectEnrollmentList(enrollment);
        return getDataTable(list);
    }

    /**
     * 导出学生选课记录列表
     */
    @PreAuthorize("@ss.hasPermi('enrollment:enrollment:export')")
    @Log(title = "学生选课记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Enrollment enrollment)
    {
        List<Enrollment> list = enrollmentService.selectEnrollmentList(enrollment);
        ExcelUtil<Enrollment> util = new ExcelUtil<Enrollment>(Enrollment.class);
        util.exportExcel(response, list, "学生选课记录数据");
    }

    /**
     * 获取学生选课记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('enrollment:enrollment:query')")
    @GetMapping(value = "/{enrollmentId}")
    public AjaxResult getInfo(@PathVariable("enrollmentId") Long enrollmentId)
    {
        return success(enrollmentService.selectEnrollmentByEnrollmentId(enrollmentId));
    }

    /**
     * 新增学生选课记录
     */
    @PreAuthorize("@ss.hasPermi('enrollment:enrollment:add')")
    @Log(title = "学生选课记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Enrollment enrollment)
    {
        return toAjax(enrollmentService.insertEnrollment(enrollment));
    }

    /**
     * 修改学生选课记录
     */
    @PreAuthorize("@ss.hasPermi('enrollment:enrollment:edit')")
    @Log(title = "学生选课记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Enrollment enrollment)
    {
        return toAjax(enrollmentService.updateEnrollment(enrollment));
    }

    /**
     * 删除学生选课记录
     */
    @PreAuthorize("@ss.hasPermi('enrollment:enrollment:remove')")
    @Log(title = "学生选课记录", businessType = BusinessType.DELETE)
	@DeleteMapping("/{enrollmentIds}")
    public AjaxResult remove(@PathVariable Long[] enrollmentIds)
    {
        return toAjax(enrollmentService.deleteEnrollmentByEnrollmentIds(enrollmentIds));
    }

    /**
    * 学生选课操作（允许已登录用户访问，内部会校验学生身份）
    */
    @PreAuthorize("isAuthenticated()")
    @PostMapping("/select")
    public AjaxResult select(@RequestBody Enrollment enrollment)
    {
        try {
            if (enrollment.getCourseId() == null) {
                return error("课程ID不能为空");
            }
            enrollmentService.selectCourse(enrollment.getCourseId());
            return success("选课成功");
        } catch (ServiceException e) {
            return error(e.getMessage());
        } catch (Exception e) {
            return error("选课失败：" + e.getMessage());
        }
    }

    /**
     * 查询当前学生的已选课程（允许已登录用户访问，内部会校验学生身份）
     */
    @PreAuthorize("isAuthenticated()")
    @GetMapping("/myCourses")
    public TableDataInfo myCourses()
    {
        startPage();
        List<Enrollment> list = enrollmentService.selectMyEnrollmentList();
        return getDataTable(list);
    }

    /**
     * 学生退课操作（允许已登录用户访问，内部会校验学生身份和权限）
     */
    @PreAuthorize("isAuthenticated()")
    @Log(title = "学生退课", businessType = BusinessType.DELETE)
    @DeleteMapping("/drop/{enrollmentId}")
    public AjaxResult dropCourse(@PathVariable("enrollmentId") Long enrollmentId)
    {
        enrollmentService.dropCourse(enrollmentId);
        return success("退课成功");
    }

    /**
     * 查询当前学生的课表（允许已登录用户访问，内部会校验学生身份）
     */
    @PreAuthorize("isAuthenticated()")
    @GetMapping("/mySchedule")
    public AjaxResult mySchedule()
    {
        List<com.ruoyi.system.domain.ScheduleWithCourse> list = enrollmentService.selectMySchedule();
        return success(list);
    }
}
