-- 终极修复：确保 course:course:list 权限存在并被授予
-- 1. 尝试修正现有 "课程管理" 菜单的权限标识（如果它没有标识或标识错误）
UPDATE sys_menu 
SET perms = 'course:course:list' 
WHERE menu_name LIKE '%课程管理%' 
  AND (perms IS NULL OR perms = '');

-- 2. 如果没有任何菜单包含此权限，则直接为 "课程管理" 下创建一个"查询"按钮
INSERT INTO sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
SELECT '课程查询', m.menu_id, '1', '#', '', 1, 0, 'F', '0', '0', 'course:course:list', '#', 'admin', sysdate(), '', null, ''
FROM sys_menu m
WHERE m.menu_name LIKE '%课程管理%'
AND NOT EXISTS (
    SELECT 1 FROM sys_menu child WHERE child.perms = 'course:course:list'
)
LIMIT 1;

-- 3. 再次强力绑定权限给 academic_affairs
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, m.menu_id
FROM sys_role r
JOIN sys_menu m ON m.perms = 'course:course:list'
WHERE r.role_key = 'academic_affairs'
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu rm 
      WHERE rm.role_id = r.role_id AND rm.menu_id = m.menu_id
  );
