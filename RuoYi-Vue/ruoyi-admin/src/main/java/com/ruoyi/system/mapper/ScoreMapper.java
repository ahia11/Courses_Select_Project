package com.ruoyi.system.mapper;

import java.util.List;
import com.ruoyi.system.domain.Score;

/**
 * 成绩信息Mapper接口
 *
 * @author dearX
 * @date 2025-12-31
 */
public interface ScoreMapper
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
     * 删除成绩信息
     *
     * @param scoreId 成绩信息主键
     * @return 结果
     */
    public int deleteScoreByScoreId(Long scoreId);

    /**
     * 批量删除成绩信息
     *
     * @param scoreIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteScoreByScoreIds(Long[] scoreIds);

    /**
     * 通过选课ID删除成绩信息
     *
     * @param enrollmentId 选课ID
     * @return 结果
     */
    public int deleteScoreByEnrollmentId(Long enrollmentId);

    /**
     * 根据课程ID和教师姓名查询成绩列表
     *
     * @param params 参数Map(包含courseId和teacherName)
     * @return 成绩信息集合
     */
    public List<Score> selectScoresByCourseAndTeacher(java.util.Map<String, Object> params);

    /**
     * 批量插入成绩信息
     *
     * @param scoreList 成绩信息列表
     * @return 结果
     */
    public int batchInsertScores(List<Score> scoreList);
}










