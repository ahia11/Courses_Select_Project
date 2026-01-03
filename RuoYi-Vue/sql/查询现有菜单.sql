-- ============================================
-- 查询现有菜单信息
-- 执行此SQL以查看当前菜单情况
-- ============================================

-- 查询menu_id=2000的菜单信息
SELECT menu_id, menu_name, parent_id, path, component, menu_type, perms, status, visible 
FROM sys_menu 
WHERE menu_id = 2000;

-- 查询所有包含"成绩"的菜单
SELECT menu_id, menu_name, parent_id, path, component, menu_type, perms, status, visible 
FROM sys_menu 
WHERE menu_name LIKE '%成绩%' OR path LIKE '%score%'
ORDER BY menu_id;

-- 查询最大的menu_id（用于确定新的menu_id）
SELECT MAX(menu_id) as max_menu_id FROM sys_menu;

-- 查询所有菜单ID，查找可用的ID（建议使用2000-3000之间的空闲ID）
SELECT menu_id FROM sys_menu WHERE menu_id BETWEEN 2000 AND 3000 ORDER BY menu_id;



