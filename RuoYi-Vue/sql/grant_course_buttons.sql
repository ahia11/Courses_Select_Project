-- 终极修复：确保 "课程管理" 下的操作按钮（新增、修改、删除、导出）存在且已授权
-- 问题：教务人员可能有菜单查看权，但缺少具体的按钮操作权（v-hasPermi 校验失败）

-- 1. 定义需要修复的权限列表
-- course:course:add   (新增)
-- course:course:edit  (修改)
-- course:course:remove (删除)
-- course:course:export (导出)

-- 2. 自动检查并创建缺失的按钮菜单 (如果它们不存在于数据库中)
INSERT INTO sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
SELECT '课程新增', m.menu_id, '2', '#', '', 1, 0, 'F', '0', '0', 'course:course:add', '#', 'admin', sysdate(), '', null, ''
FROM sys_menu m
WHERE m.menu_name LIKE '%课程管理%'
AND NOT EXISTS (SELECT 1 FROM sys_menu child WHERE child.perms = 'course:course:add')
LIMIT 1;

INSERT INTO sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
SELECT '课程修改', m.menu_id, '3', '#', '', 1, 0, 'F', '0', '0', 'course:course:edit', '#', 'admin', sysdate(), '', null, ''
FROM sys_menu m
WHERE m.menu_name LIKE '%课程管理%'
AND NOT EXISTS (SELECT 1 FROM sys_menu child WHERE child.perms = 'course:course:edit')
LIMIT 1;

INSERT INTO sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
SELECT '课程删除', m.menu_id, '4', '#', '', 1, 0, 'F', '0', '0', 'course:course:remove', '#', 'admin', sysdate(), '', null, ''
FROM sys_menu m
WHERE m.menu_name LIKE '%课程管理%'
AND NOT EXISTS (SELECT 1 FROM sys_menu child WHERE child.perms = 'course:course:remove')
LIMIT 1;

INSERT INTO sys_menu (menu_name, parent_id, order_num, path, component, is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, update_by, update_time, remark)
SELECT '课程导出', m.menu_id, '5', '#', '', 1, 0, 'F', '0', '0', 'course:course:export', '#', 'admin', sysdate(), '', null, ''
FROM sys_menu m
WHERE m.menu_name LIKE '%课程管理%'
AND NOT EXISTS (SELECT 1 FROM sys_menu child WHERE child.perms = 'course:course:export')
LIMIT 1;


-- 3. 批量授予权限给 'academic_affairs'
-- 将所有 'course:course:*' 相关的权限都赋予该角色
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT r.role_id, m.menu_id
FROM sys_role r
JOIN sys_menu m ON m.perms LIKE 'course:course:%'
WHERE r.role_key = 'academic_affairs'
  AND NOT EXISTS (
      SELECT 1 FROM sys_role_menu rm 
      WHERE rm.role_id = r.role_id AND rm.menu_id = m.menu_id
  );
