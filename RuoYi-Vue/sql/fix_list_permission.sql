-- 修复 "academic_affairs" 无法查询课程列表 (Access Denied) 的问题
-- 原因：角色可能只拥有菜单查看权限，但缺失了后端接口要求的 `course:course:list` 按钮/资源权限

-- 1. 精确查找权限标识为 'course:course:list' 的菜单ID，并发给教务人员
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, m.menu_id
FROM sys_role r
JOIN sys_menu m ON m.perms = 'course:course:list'
WHERE r.role_key = 'academic_affairs'
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu rm 
      WHERE rm.role_id = r.role_id AND rm.menu_id = m.menu_id
  );

-- 2. 为了保险起见，同时也赋予 'system:course:list' (如果旧版本代码混用) 
-- 以及 'course:course:query' (查询详情权限)
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, m.menu_id
FROM sys_role r
JOIN sys_menu m ON m.perms IN ('system:course:list', 'course:course:query')
WHERE r.role_key = 'academic_affairs'
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu rm 
      WHERE rm.role_id = r.role_id AND rm.menu_id = m.menu_id
  );
