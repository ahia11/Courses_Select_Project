package com.ruoyi.system.service.impl;

import java.util.List;
import java.math.BigDecimal;
import java.math.RoundingMode;
import com.ruoyi.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import com.ruoyi.system.mapper.ScoreMapper;
import com.ruoyi.system.domain.Score;
import com.ruoyi.system.service.IScoreService;

/**
 * 成绩信息Service业务层处理
 *
 * @author dearX
 * @date 2025-12-31
 */
@Service
public class ScoreServiceImpl implements IScoreService {
    @Autowired
    private ScoreMapper scoreMapper;

    /**
     * 查询成绩信息
     *
     * @param scoreId 成绩信息主键
     * @return 成绩信息
     */
    @Override
    public Score selectScoreByScoreId(Long scoreId) {
        return scoreMapper.selectScoreByScoreId(scoreId);
    }

    /**
     * 查询成绩信息列表
     *
     * @param score 成绩信息
     * @return 成绩信息
     */
    @Override
    public List<Score> selectScoreList(Score score) {
        return scoreMapper.selectScoreList(score);
    }

    /**
     * 通过选课ID查询成绩信息
     *
     * @param enrollmentId 选课ID
     * @return 成绩信息
     */
    @Override
    public Score selectScoreByEnrollmentId(Long enrollmentId) {
        return scoreMapper.selectScoreByEnrollmentId(enrollmentId);
    }

    /**
     * 通过学生ID查询成绩列表
     *
     * @param studentId 学生ID
     * @return 成绩信息集合
     */
    @Override
    public List<Score> selectScoreListByStudentId(Long studentId) {
        return scoreMapper.selectScoreListByStudentId(studentId);
    }

    /**
     * 通过课程ID查询成绩列表（包括未录入成绩的学生）
     *
     * @param courseId 课程ID
     * @return 成绩信息集合
     */
    @Override
    public List<Score> selectScoreListByCourseId(Long courseId) {
        List<Score> scoreList = scoreMapper.selectScoreListByCourseId(courseId);
        // 为没有成绩的学生设置默认权重
        for (Score score : scoreList) {
            if (score.getUsualWeight() == null) {
                score.setUsualWeight(BigDecimal.valueOf(30)); // 默认平时分比例30%
            }
            if (score.getFinalWeight() == null) {
                score.setFinalWeight(BigDecimal.valueOf(70)); // 默认期末比例70%
            }
        }
        return scoreList;
    }

    /**
     * 新增成绩信息
     *
     * @param score 成绩信息
     * @return 结果
     */
    @Override
    public int insertScore(Score score) {
        // 计算总成绩和等级
        Score calculatedScore = calculateTotalScoreAndGrade(score);
        calculatedScore.setRecordTime(DateUtils.getNowDate());
        return scoreMapper.insertScore(calculatedScore);
    }

    /**
     * 修改成绩信息
     *
     * @param score 成绩信息
     * @return 结果
     */
    @Override
    public int updateScore(Score score) {
        // 重新计算总成绩和等级
        Score calculatedScore = calculateTotalScoreAndGrade(score);
        return scoreMapper.updateScore(calculatedScore);
    }

    /**
     * 批量删除成绩信息
     *
     * @param scoreIds 需要删除的成绩信息主键集合
     * @return 结果
     */
    @Override
    public int deleteScoreByScoreIds(Long[] scoreIds) {
        return scoreMapper.deleteScoreByScoreIds(scoreIds);
    }

    /**
     * 删除成绩信息信息
     *
     * @param scoreId 成绩信息主键
     * @return 结果
     */
    @Override
    public int deleteScoreByScoreId(Long scoreId) {
        return scoreMapper.deleteScoreByScoreId(scoreId);
    }

    /**
     * 计算总成绩和等级
     *
     * @param score 成绩信息
     * @return 计算后的成绩信息
     */
    @Override
    public Score calculateTotalScoreAndGrade(Score score) {
        // 获取成绩权重
        BigDecimal usualWeight = score.getUsualWeight() != null ? score.getUsualWeight() : BigDecimal.ZERO;
        BigDecimal finalWeight = score.getFinalWeight() != null ? score.getFinalWeight() : BigDecimal.ZERO;

        // 获取成绩
        BigDecimal usualScore = score.getUsualScore() != null ? score.getUsualScore() : BigDecimal.ZERO;
        BigDecimal finalScore = score.getFinalScore() != null ? score.getFinalScore() : BigDecimal.ZERO;

        // 计算总成绩：平时成绩 * 平时权重 + 期末成绩 * 期末权重
        BigDecimal totalScore = usualScore.multiply(usualWeight.divide(BigDecimal.valueOf(100)))
                .add(finalScore.multiply(finalWeight.divide(BigDecimal.valueOf(100))));

        // 设置总成绩（保留一位小数）
        score.setTotalScore(totalScore.setScale(1, RoundingMode.HALF_UP));

        // 不设置等级（用户不需要等级评定）
        // score.setGrade(null);

        return score;
    }

    /**
     * 批量录入成绩
     *
     * @param scoreList 成绩信息列表
     * @return 结果
     */
    @Transactional
    @Override
    public int batchInsertScores(List<Score> scoreList) {
        int rows = 0;
        for (Score score : scoreList) {
            // 计算总成绩和等级
            Score calculatedScore = calculateTotalScoreAndGrade(score);
            calculatedScore.setRecordTime(DateUtils.getNowDate());
            rows += scoreMapper.insertScore(calculatedScore);
        }
        return rows;
    }

    @Transactional
    @Override
    public int batchSaveScores(List<Score> scoreList) {
        int rows = 0;
        for (Score score : scoreList) {
            // 计算总成绩和等级
            Score calculatedScore = calculateTotalScoreAndGrade(score);

            // 1. 尝试根据 EnrollmentID 查找
            Score existingScore = null;
            if (score.getEnrollmentId() != null) {
                existingScore = scoreMapper.selectScoreByEnrollmentId(score.getEnrollmentId());
            }

            // 2. 如果没找到，尝试根据 StudentID + CourseID 查找 (双重保险)
            if (existingScore == null && score.getStudentId() != null && score.getCourseId() != null) {
                Score queryParams = new Score();
                queryParams.setStudentId(score.getStudentId());
                queryParams.setCourseId(score.getCourseId());
                List<Score> duplicates = scoreMapper.selectScoreList(queryParams);
                if (duplicates != null && !duplicates.isEmpty()) {
                    existingScore = duplicates.get(0); // 取第一条作为现有记录
                }
            }

            if (existingScore != null) {
                // 更新现有记录
                calculatedScore.setScoreId(existingScore.getScoreId());
                rows += scoreMapper.updateScore(calculatedScore);
            } else {
                // 新增记录
                calculatedScore.setRecordTime(DateUtils.getNowDate());
                try {
                    rows += scoreMapper.insertScore(calculatedScore);
                } catch (org.springframework.dao.DuplicateKeyException e) {
                    // 3. 捕获并发导致的唯一键冲突，降级为更新
                    Score queryParams = new Score();
                    queryParams.setStudentId(score.getStudentId());
                    queryParams.setCourseId(score.getCourseId());
                    List<Score> retryList = scoreMapper.selectScoreList(queryParams);
                    if (retryList != null && !retryList.isEmpty()) {
                        Score retryScore = retryList.get(0);
                        calculatedScore.setScoreId(retryScore.getScoreId());
                        rows += scoreMapper.updateScore(calculatedScore);
                    }
                }
            }
        }
        return rows;
    }

    /**
     * 根据总成绩计算等级
     *
     * @param totalScore 总成绩
     * @return 等级
     */
    private String calculateGrade(BigDecimal totalScore) {
        if (totalScore.compareTo(BigDecimal.valueOf(95)) >= 0) {
            return "A+";
        } else if (totalScore.compareTo(BigDecimal.valueOf(90)) >= 0) {
            return "A";
        } else if (totalScore.compareTo(BigDecimal.valueOf(85)) >= 0) {
            return "A-";
        } else if (totalScore.compareTo(BigDecimal.valueOf(80)) >= 0) {
            return "B+";
        } else if (totalScore.compareTo(BigDecimal.valueOf(75)) >= 0) {
            return "B";
        } else if (totalScore.compareTo(BigDecimal.valueOf(70)) >= 0) {
            return "B-";
        } else if (totalScore.compareTo(BigDecimal.valueOf(65)) >= 0) {
            return "C+";
        } else if (totalScore.compareTo(BigDecimal.valueOf(60)) >= 0) {
            return "C";
        } else if (totalScore.compareTo(BigDecimal.valueOf(50)) >= 0) {
            return "D";
        } else {
            return "F";
        }
    }
}
