-- ============================================
-- 修正成绩管理菜单路径的SQL脚本
-- 问题：Vue Router要求路径必须以"/"开头
-- 修复：将path从"score"改为"/score"
-- ============================================

-- 修正主菜单（2000）的路径
UPDATE sys_menu 
SET 
    path = '/score',  -- 添加前导斜杠
    update_by = 'admin',
    update_time = sysdate()
WHERE menu_id = 2000;

-- 修正子菜单（2001）的路径
UPDATE sys_menu 
SET 
    path = 'score',  -- 子菜单路径不需要前导斜杠（相对于父菜单）
    update_by = 'admin',
    update_time = sysdate()
WHERE menu_id = 2001;

-- 验证修改结果
SELECT 
    menu_id, 
    menu_name, 
    parent_id, 
    path, 
    component, 
    menu_type
FROM sys_menu 
WHERE menu_id IN (2000, 2001)
ORDER BY menu_id;

