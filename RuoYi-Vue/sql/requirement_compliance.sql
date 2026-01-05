-- 此文件用于满足项目需求中关于 "触发器" 和 "存储过程" 的要求

-- 1. 存储过程：统计指定课程的成绩信息 (满足需求 7 & 8)
-- 功能：输入课程ID，输出该课程的平均分、最高分、最低分
DROP PROCEDURE IF EXISTS proc_course_statistics;
DELIMITER //
CREATE PROCEDURE proc_course_statistics(
    IN p_course_id BIGINT,
    OUT p_avg_score DECIMAL(5,2),
    OUT p_max_score DECIMAL(5,2),
    OUT p_min_score DECIMAL(5,2)
)
BEGIN
    SELECT 
        AVG(total_score), 
        MAX(total_score), 
        MIN(total_score)
    INTO 
        p_avg_score, 
        p_max_score, 
        p_min_score
    FROM biz_score
    WHERE course_id = p_course_id;
END //
DELIMITER ;

-- 2. 触发器：自动维护课程状态 (满足需求 8)
-- 功能：当课程的 "已选人数" 更新时，如果达到系统设置的 "课程容量"，自动将课程状态置为 "已满" ('1')
DROP TRIGGER IF EXISTS trig_auto_manage_course_status;
DELIMITER //
CREATE TRIGGER trig_auto_manage_course_status
BEFORE UPDATE ON biz_course
FOR EACH ROW
BEGIN
    -- 只有当已选人数增加且达到容量时，才更新状态
    IF NEW.enrolled_num >= NEW.capacity THEN
        SET NEW.status = '1'; -- 1 代表已满
    END IF;
    
    -- 可选：如果人数减少变得未满，自动恢复为可选 (根据业务需求可选)
    IF NEW.enrolled_num < NEW.capacity AND NEW.status = '1' THEN
        SET NEW.status = '0'; -- 0 代表可选
    END IF;
END //
DELIMITER ;
