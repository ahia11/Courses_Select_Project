-- 为教务老师角色添加课程容量管理菜单
-- 假设"教务管理"菜单的menu_id为2000（需要根据实际情况调整）

-- 课程容量管理菜单
INSERT INTO sys_menu (menu_id, menu_name, parent_id, order_num, path, component, menu_type, visible, status, perms, icon, create_by, create_time, remark)
VALUES (2004, '课程容量管理', 2000, 4, 'courseCapacity', 'system/course/capacity', 'C', '0', '0', 'course:course:edit', 's-management', 'admin', sysdate(), '教务老师管理课程容量');

-- 为教务老师角色分配权限
-- 假设academic_affairs角色的role_id为对应的ID
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, 2004
FROM sys_role r
WHERE r.role_key = 'academic_affairs';

-- 验证配置
SELECT '菜单配置' AS check_type, m.menu_name, m.perms, m.component
FROM sys_menu m
WHERE m.menu_id = 2004;

SELECT '权限配置' AS check_type, r.role_name, m.menu_name
FROM sys_role r
JOIN sys_role_menu rm ON r.role_id = rm.role_id
JOIN sys_menu m ON rm.menu_id = m.menu_id
WHERE r.role_key = 'academic_affairs' AND m.menu_id = 2004;
