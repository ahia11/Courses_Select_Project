-- 检查教师端"我的学生"功能的数据一致性
USE ry-vue;

-- 1. 检查教师档案中的教师
SELECT '教师档案' AS table_name, COUNT(*) AS count FROM biz_teacher;

-- 2. 检查课程表中的教师
SELECT '课程表教师' AS table_name, COUNT(DISTINCT teacher_name) AS distinct_teachers, COUNT(*) AS total_courses FROM biz_course;

-- 3. 检查选课记录
SELECT '选课记录' AS table_name, COUNT(*) AS count FROM biz_enrollment;

-- 4. 检查教师姓名匹配问题：教师档案中的教师是否在课程表中存在
SELECT
    t.teacher_name AS teacher_in_archive,
    c.teacher_name AS teacher_in_course,
    COUNT(c.course_id) AS course_count
FROM biz_teacher t
LEFT JOIN biz_course c ON t.teacher_name = c.teacher_name
GROUP BY t.teacher_name, c.teacher_name
ORDER BY t.teacher_name;

-- 5. 检查是否有选课记录关联到不存在的课程
SELECT '孤立的选课记录' AS issue, COUNT(*) AS count
FROM biz_enrollment e
LEFT JOIN biz_course c ON e.course_id = c.course_id
WHERE c.course_id IS NULL;

-- 6. 检查某个教师的完整数据（假设第一个教师）
SET @first_teacher = (SELECT teacher_name FROM biz_teacher LIMIT 1);

SELECT CONCAT('教师: ', @first_teacher) AS info;

-- 该教师的课程
SELECT '该教师的课程' AS info, course_id, course_name, teacher_name
FROM biz_course
WHERE teacher_name = @first_teacher;

-- 该教师的学生（通过课程关联）
SELECT '该教师的学生' AS info, e.enrollment_id, e.student_no, e.student_name, e.course_name, e.enroll_time
FROM biz_enrollment e
INNER JOIN biz_course c ON e.course_id = c.course_id
WHERE c.teacher_name = @first_teacher
ORDER BY e.enroll_time DESC;

-- 7. 统计每个教师的学生数量
SELECT
    c.teacher_name,
    COUNT(DISTINCT e.enrollment_id) AS student_count,
    COUNT(DISTINCT e.course_id) AS course_count
FROM biz_course c
LEFT JOIN biz_enrollment e ON c.course_id = e.course_id
GROUP BY c.teacher_name
ORDER BY student_count DESC;
