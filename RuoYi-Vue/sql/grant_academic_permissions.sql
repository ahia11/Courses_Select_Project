-- 修复 "academic_affairs" (教务人员) 无法看到 "课程管理" 菜单的问题

-- 1. 查找教务人员的角色ID和课程管理的菜单ID，并插入关联表
-- 使用子查询确保数据动态获取，避免硬编码 ID

INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, m.menu_id
FROM sys_role r
JOIN sys_menu m ON m.menu_name like '%课程管理%'  -- 匹配课程管理菜单
WHERE r.role_key = 'academic_affairs'
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu rm 
      WHERE rm.role_id = r.role_id AND rm.menu_id = m.menu_id
  );

-- 2. 同时授予 "课程管理" 下的所有子菜单/按钮权限 (如新增、修改、删除)
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, child.menu_id
FROM sys_role r
JOIN sys_menu parent ON parent.menu_name like '%课程管理%'
JOIN sys_menu child ON child.parent_id = parent.menu_id
WHERE r.role_key = 'academic_affairs'
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu rm 
      WHERE rm.role_id = r.role_id AND rm.menu_id = child.menu_id
  );
