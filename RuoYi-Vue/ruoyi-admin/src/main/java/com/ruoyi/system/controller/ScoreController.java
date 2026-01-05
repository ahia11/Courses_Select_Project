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
import com.ruoyi.system.domain.Score;
import com.ruoyi.system.service.IScoreService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;
import com.ruoyi.system.domain.Student;
import com.ruoyi.system.service.IStudentService;

/**
 * 成绩信息Controller
 *
 * @author dearX
 * @date 2025-12-31
 */
@RestController
@RequestMapping("/course/score")
public class ScoreController extends BaseController {
    @Autowired
    private IScoreService scoreService;

    @Autowired
    private IStudentService studentService;

    /**
     * 查询成绩信息列表
     */
    @PreAuthorize("@ss.hasPermi('course:score:list')")
    @GetMapping("/list")
    public TableDataInfo list(Score score) {
        startPage();
        List<Score> list = scoreService.selectScoreList(score);
        return getDataTable(list);
    }

    /**
     * 导出成绩信息列表
     */
    @PreAuthorize("@ss.hasPermi('course:score:export')")
    @Log(title = "成绩信息", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, Score score) {
        List<Score> list = scoreService.selectScoreList(score);
        ExcelUtil<Score> util = new ExcelUtil<Score>(Score.class);
        util.exportExcel(response, list, "成绩信息数据");
    }

    /**
     * 获取成绩信息详细信息
     */
    @PreAuthorize("@ss.hasPermi('course:score:query')")
    @GetMapping(value = "/{scoreId}")
    public AjaxResult getInfo(@PathVariable("scoreId") Long scoreId) {
        return AjaxResult.success(scoreService.selectScoreByScoreId(scoreId));
    }

    /**
     * 新增成绩信息
     */
    @PreAuthorize("@ss.hasPermi('course:score:add')")
    @Log(title = "成绩信息", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody Score score) {
        return toAjax(scoreService.insertScore(score));
    }

    /**
     * 修改成绩信息
     */
    @PreAuthorize("@ss.hasPermi('course:score:edit')")
    @Log(title = "成绩信息", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody Score score) {
        return toAjax(scoreService.updateScore(score));
    }

    /**
     * 删除成绩信息
     */
    @PreAuthorize("@ss.hasPermi('course:score:remove')")
    @Log(title = "成绩信息", businessType = BusinessType.DELETE)
    @DeleteMapping("/{scoreIds}")
    public AjaxResult remove(@PathVariable Long[] scoreIds) {
        return toAjax(scoreService.deleteScoreByScoreIds(scoreIds));
    }

    /**
     * 根据选课ID获取成绩信息
     */
    @PreAuthorize("@ss.hasPermi('course:score:query')")
    @GetMapping("/enrollment/{enrollmentId}")
    public AjaxResult getScoreByEnrollmentId(@PathVariable("enrollmentId") Long enrollmentId) {
        return AjaxResult.success(scoreService.selectScoreByEnrollmentId(enrollmentId));
    }

    /**
     * 根据学生ID获取成绩列表
     */
    @PreAuthorize("@ss.hasPermi('course:score:list')")
    @GetMapping("/student/{studentId}")
    public AjaxResult getScoreListByStudentId(@PathVariable("studentId") Long studentId) {
        List<Score> list = scoreService.selectScoreListByStudentId(studentId);
        return AjaxResult.success(list);
    }

    /**
     * 根据课程ID获取成绩列表
     */
    @PreAuthorize("@ss.hasPermi('course:score:list')")
    @GetMapping("/course/{courseId}")
    public AjaxResult getScoreListByCourseId(@PathVariable("courseId") Long courseId) {
        List<Score> list = scoreService.selectScoreListByCourseId(courseId);
        return AjaxResult.success(list);
    }

    /**
     * 计算总成绩和等级
     */
    @PostMapping("/calculate")
    public AjaxResult calculateScore(@RequestBody Score score) {
        Score calculatedScore = scoreService.calculateTotalScoreAndGrade(score);
        return AjaxResult.success(calculatedScore);
    }

    /**
     * 批量保存成绩信息
     */
    @PreAuthorize("@ss.hasPermi('course:score:edit')")
    @Log(title = "成绩信息", businessType = BusinessType.UPDATE)
    @PostMapping("/batch")
    public AjaxResult batchSave(@RequestBody List<Score> scoreList) {
        return toAjax(scoreService.batchSaveScores(scoreList));
    }

    /**
     * 获取我的成绩列表
     */
    @GetMapping("/my-scores")
    public AjaxResult getMyScores() {
        Long userId = getUserId();
        Student student = studentService.selectStudentBySysUserId(userId);
        if (student == null) {
            return AjaxResult.error("当前用户未绑定学生档案");
        }
        return AjaxResult.success(scoreService.selectScoreListByStudentId(student.getStudentId()));
    }
}
