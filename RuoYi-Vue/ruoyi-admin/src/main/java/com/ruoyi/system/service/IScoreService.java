package com.ruoyi.system.service;

import java.util.List;
import com.ruoyi.system.domain.Score;

/**
 * 成绩信息Service接口
 *
 * @author dearX
 * @date 2025-12-31
 */
public interface IScoreService
{
    /**
     * 查询成绩信息
     *
     * @param scoreId 成绩信息主键
     * @return 成绩信息
     */
    public Score selectScoreByScoreId(Long scoreId);

    /**
     * 查询成绩信息列表
     *
     * @param score 成绩信息
     * @return 成绩信息集合
     */
    public List<Score> selectScoreList(Score score);

    /**
     * 通过选课ID查询成绩信息
     *
     * @param enrollmentId 选课ID
     * @return 成绩信息
     */
    public Score selectScoreByEnrollmentId(Long enrollmentId);

    /**
     * 通过学生ID查询成绩列表
     *
     * @param studentId 学生ID
     * @return 成绩信息集合
     */
    public List<Score> selectScoreListByStudentId(Long studentId);

    /**
     * 通过课程ID查询成绩列表
     *
     * @param courseId 课程ID
     * @return 成绩信息集合
     */
    public List<Score> selectScoreListByCourseId(Long courseId);

    /**
     * 新增成绩信息
     *
     * @param score 成绩信息
     * @return 结果
     */
    public int insertScore(Score score);

    /**
     * 修改成绩信息
     *
     * @param score 成绩信息
     * @return 结果
     */
    public int updateScore(Score score);

    /**
     * 批量删除成绩信息
     *
     * @param scoreIds 需要删除的成绩信息主键集合
     * @return 结果
     */
    public int deleteScoreByScoreIds(Long[] scoreIds);

    /**
     * 删除成绩信息信息
     *
     * @param scoreId 成绩信息主键
     * @return 结果
     */
    public int deleteScoreByScoreId(Long scoreId);

    /**
     * 计算总成绩和等级
     *
     * @param score 成绩信息
     * @return 计算后的成绩信息
     */
    public Score calculateTotalScoreAndGrade(Score score);

    /**
     * 批量录入成绩
     *
     * @param scoreList 成绩信息列表
     * @return 结果
     */
    public int batchInsertScores(List<Score> scoreList);

    /**
     * 批量保存成绩（新增或更新）
     *
     * @param scoreList 成绩信息列表
     * @return 结果
     */
    public int batchSaveScores(List<Score> scoreList);
}










