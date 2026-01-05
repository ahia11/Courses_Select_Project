-- ============================================
-- 删除"成绩管理"菜单及其子菜单的SQL脚本
-- 使用说明：
-- 1. 请先备份数据库
-- 2. 执行前请先确认"成绩管理"菜单的menu_id
-- 3. 按顺序执行以下SQL语句
-- ============================================

-- 步骤1：查询"成绩管理"菜单的menu_id和子菜单信息
-- 执行此查询以确认菜单ID（假设菜单名称为"成绩管理"）
SELECT menu_id, menu_name, parent_id, order_num, path, component, menu_type 
FROM sys_menu 
WHERE menu_name LIKE '%成绩%' OR path LIKE '%score%'
ORDER BY parent_id, order_num;

-- 步骤2：查询该菜单已分配给哪些角色
-- 将下面的 MENU_ID 替换为步骤1查询出的"成绩管理"主菜单ID
-- SELECT rm.role_id, r.role_name, rm.menu_id, m.menu_name
-- FROM sys_role_menu rm
-- LEFT JOIN sys_role r ON rm.role_id = r.role_id
-- LEFT JOIN sys_menu m ON rm.menu_id = m.menu_id
-- WHERE rm.menu_id IN (
--     SELECT menu_id FROM sys_menu 
--     WHERE menu_name LIKE '%成绩%' OR path LIKE '%score%'
-- );

-- 步骤3：删除角色菜单关联（取消角色分配）
-- 将下面的 MENU_ID 替换为步骤1查询出的所有成绩管理相关菜单ID（包括子菜单）
-- DELETE FROM sys_role_menu 
-- WHERE menu_id IN (
--     SELECT menu_id FROM sys_menu 
--     WHERE menu_name LIKE '%成绩%' OR path LIKE '%score%'
-- );

-- 步骤4：删除子菜单（按钮权限）
-- 将下面的 PARENT_MENU_ID 替换为步骤1查询出的"成绩管理"主菜单ID
-- DELETE FROM sys_menu 
-- WHERE parent_id = PARENT_MENU_ID;

-- 步骤5：删除主菜单
-- 将下面的 MENU_ID 替换为步骤1查询出的"成绩管理"主菜单ID
-- DELETE FROM sys_menu 
-- WHERE menu_id = MENU_ID;

-- ============================================
-- 安全删除方案（推荐）：使用事务，确保数据一致性
-- ============================================
-- START TRANSACTION;
-- 
-- -- 假设"成绩管理"主菜单ID为 2000（请根据实际情况修改）
-- SET @score_menu_id = 2000;
-- 
-- -- 删除角色菜单关联
-- DELETE FROM sys_role_menu 
-- WHERE menu_id IN (
--     SELECT menu_id FROM sys_menu 
--     WHERE menu_id = @score_menu_id 
--     OR parent_id = @score_menu_id
-- );
-- 
-- -- 删除子菜单
-- DELETE FROM sys_menu 
-- WHERE parent_id = @score_menu_id;
-- 
-- -- 删除主菜单
-- DELETE FROM sys_menu 
-- WHERE menu_id = @score_menu_id;
-- 
-- COMMIT;
-- ============================================











