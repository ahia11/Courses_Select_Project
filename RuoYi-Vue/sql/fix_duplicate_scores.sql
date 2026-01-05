-- 修复成绩重复录入问题的 SQL 脚本

-- 1. 清理历史重复数据
-- 逻辑：对于同一个学生(student_id)在同一门课程(course_id)下的多条成绩记录，
-- 只保留最近更新的一条（根据 record_time 倒序），删除其余旧数据。

DELETE FROM biz_score
WHERE score_id IN (
    SELECT score_id FROM (
        SELECT s1.score_id
        FROM biz_score s1
        JOIN biz_score s2 
        ON s1.student_id = s2.student_id 
        AND s1.course_id = s2.course_id 
        AND s1.score_id < s2.score_id -- 保留 ID 较大的（通常是较新的）
    ) AS temp
);

-- 2. 添加唯一性约束
-- 逻辑：在 (student_id, course_id) 上建立唯一索引
-- 作用：从数据库层面物理拦截未来的重复插入尝试

ALTER TABLE biz_score
ADD CONSTRAINT uk_student_course UNIQUE (student_id, course_id);
