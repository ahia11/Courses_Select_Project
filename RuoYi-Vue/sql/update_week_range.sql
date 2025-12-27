-- 更新周次范围格式：将"x-x周周"改为"x-x周"
-- 执行前请先备份数据库！

-- 方法1：直接替换（推荐）
UPDATE biz_schedule 
SET week_range = REPLACE(week_range, '周周', '周')
WHERE week_range LIKE '%周周%';

-- 方法2：更精确的替换（处理各种格式）
UPDATE biz_schedule 
SET week_range = CASE 
    WHEN week_range LIKE '%周周' THEN REPLACE(week_range, '周周', '周')
    WHEN week_range LIKE '%周(双)周' THEN REPLACE(week_range, '周(双)周', '周(双)')
    ELSE week_range
END
WHERE week_range LIKE '%周%';

-- 验证更新结果
SELECT week_range, COUNT(*) as count 
FROM biz_schedule 
GROUP BY week_range 
ORDER BY count DESC;

