-- 修复教务人员点击"修改"时报 Access Denied (针对 /course/course/{id} 接口)
-- 原因：后端 getInfo 接口要求 course:course:query 权限，但该权限可能未创建或未授权

-- 1. 确保 "课程详情查询" 权限存在
INSERT INTO sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
SELECT '课程详情', m.menu_id, '6', '#', '', 1, 0, 'F', '0', '0', 'course:course:query', '#', 'admin', sysdate(), '', null, ''
FROM sys_menu m
WHERE m.menu_name LIKE '%课程管理%'
AND NOT EXISTS (
    SELECT 1 FROM sys_menu child WHERE child.perms = 'course:course:query'
)
LIMIT 1;

-- 2. 将 course:course:query 授权给 academic_affairs
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, m.menu_id
FROM sys_role r
JOIN sys_menu m ON m.perms = 'course:course:query'
WHERE r.role_key = 'academic_affairs'
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu rm 
      WHERE rm.role_id = r.role_id AND rm.menu_id = m.menu_id
  );
