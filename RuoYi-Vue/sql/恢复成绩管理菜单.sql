-- ============================================
-- 恢复"成绩管理"菜单及其子菜单的SQL脚本（改进版）
-- 使用说明：
-- 1. 请先备份数据库
-- 2. 执行前请先执行"查询现有菜单.sql"查看现有菜单情况
-- 3. 如果menu_id=2000已被占用，请修改下面的@score_menu_id变量为其他值
-- 4. 执行后需要在"系统管理" -> "角色管理"中为相应角色分配菜单权限
-- ============================================

-- 步骤1：查询父菜单ID（请根据实际情况修改）
-- 如果"成绩管理"是顶级菜单，parent_id应该为0
-- 如果"成绩管理"是某个父菜单下的子菜单，请先查询父菜单ID
-- SELECT menu_id, menu_name, parent_id FROM sys_menu WHERE menu_name LIKE '%课程%' OR menu_name LIKE '%教务%';

-- 步骤2：设置父菜单ID（请根据实际情况修改，如果是顶级菜单则设为0）
SET @parent_menu_id = 0;  -- 请根据实际情况修改此值

-- 步骤3：设置成绩管理菜单ID（如果2000被占用，请修改为其他值，如2001、2002等）
-- 建议先执行查询SQL：SELECT MAX(menu_id) FROM sys_menu; 然后选择一个大于最大值的ID
SET @score_menu_id = 2000;  -- 如果2000已被占用，请修改此值

-- 步骤4：检查并删除已存在的成绩管理菜单（如果存在）
-- 删除旧的按钮权限
DELETE FROM sys_role_menu WHERE menu_id IN (
    SELECT menu_id FROM sys_menu WHERE parent_id = @score_menu_id
);
DELETE FROM sys_menu WHERE parent_id = @score_menu_id;

-- 删除主菜单（如果存在）
DELETE FROM sys_role_menu WHERE menu_id = @score_menu_id;
DELETE FROM sys_menu WHERE menu_id = @score_menu_id;

-- 步骤5：插入"成绩管理"主菜单
INSERT INTO sys_menu (
    menu_id, 
    menu_name, 
    parent_id, 
    order_num, 
    path, 
    component, 
    is_frame, 
    is_cache, 
    menu_type, 
    visible, 
    status, 
    perms, 
    icon, 
    create_by, 
    create_time, 
    remark
) VALUES (
    @score_menu_id,  -- menu_id
    '成绩管理', 
    @parent_menu_id,  -- parent_id
    4,  -- order_num，显示顺序
    'score',  -- path，路由路径
    'score/score/index',  -- component，组件路径（Vue3版本）
    '1',  -- is_frame，是否外链（1否）
    '0',  -- is_cache，是否缓存（0缓存）
    'C',  -- menu_type，菜单类型（C菜单）
    '0',  -- visible，显示状态（0显示）
    '0',  -- status，菜单状态（0正常）
    'course:score:list',  -- perms，权限标识
    'edit',  -- icon，菜单图标
    'admin',  -- create_by
    sysdate(),  -- create_time
    '成绩管理菜单'  -- remark
);

-- 步骤6：插入按钮权限（子菜单）
-- 查询按钮
INSERT INTO sys_menu (
    menu_name, 
    parent_id, 
    order_num, 
    path, 
    component, 
    is_frame, 
    is_cache, 
    menu_type, 
    visible, 
    status, 
    perms, 
    icon, 
    create_by, 
    create_time, 
    remark
) VALUES (
    '成绩查询', 
    @score_menu_id, 
    1, 
    '#', 
    '', 
    '1', 
    '0', 
    'F',  -- 按钮类型
    '0', 
    '0', 
    'course:score:query', 
    '#', 
    'admin', 
    sysdate(), 
    ''
);

-- 新增按钮
INSERT INTO sys_menu (
    menu_name, 
    parent_id, 
    order_num, 
    path, 
    component, 
    is_frame, 
    is_cache, 
    menu_type, 
    visible, 
    status, 
    perms, 
    icon, 
    create_by, 
    create_time, 
    remark
) VALUES (
    '成绩新增', 
    @score_menu_id, 
    2, 
    '#', 
    '', 
    '1', 
    '0', 
    'F', 
    '0', 
    '0', 
    'course:score:add', 
    '#', 
    'admin', 
    sysdate(), 
    ''
);

-- 修改按钮
INSERT INTO sys_menu (
    menu_name, 
    parent_id, 
    order_num, 
    path, 
    component, 
    is_frame, 
    is_cache, 
    menu_type, 
    visible, 
    status, 
    perms, 
    icon, 
    create_by, 
    create_time, 
    remark
) VALUES (
    '成绩修改', 
    @score_menu_id, 
    3, 
    '#', 
    '', 
    '1', 
    '0', 
    'F', 
    '0', 
    '0', 
    'course:score:edit', 
    '#', 
    'admin', 
    sysdate(), 
    ''
);

-- 删除按钮
INSERT INTO sys_menu (
    menu_name, 
    parent_id, 
    order_num, 
    path, 
    component, 
    is_frame, 
    is_cache, 
    menu_type, 
    visible, 
    status, 
    perms, 
    icon, 
    create_by, 
    create_time, 
    remark
) VALUES (
    '成绩删除', 
    @score_menu_id, 
    4, 
    '#', 
    '', 
    '1', 
    '0', 
    'F', 
    '0', 
    '0', 
    'course:score:remove', 
    '#', 
    'admin', 
    sysdate(), 
    ''
);

-- 导出按钮
INSERT INTO sys_menu (
    menu_name, 
    parent_id, 
    order_num, 
    path, 
    component, 
    is_frame, 
    is_cache, 
    menu_type, 
    visible, 
    status, 
    perms, 
    icon, 
    create_by, 
    create_time, 
    remark
) VALUES (
    '成绩导出', 
    @score_menu_id, 
    5, 
    '#', 
    '', 
    '1', 
    '0', 
    'F', 
    '0', 
    '0', 
    'course:score:export', 
    '#', 
    'admin', 
    sysdate(), 
    ''
);

-- ============================================
-- 步骤7：为管理员角色分配菜单权限（可选）
-- 如果需要自动为管理员角色分配权限，请取消下面的注释并执行
-- ============================================
-- 查询管理员角色ID
-- SELECT role_id, role_name FROM sys_role WHERE role_key = 'admin';

-- 假设管理员角色ID为1（请根据实际情况修改）
-- SET @admin_role_id = 1;

-- 为管理员角色分配主菜单权限
-- INSERT INTO sys_role_menu (role_id, menu_id) 
-- VALUES (@admin_role_id, @score_menu_id);

-- 为管理员角色分配所有按钮权限
-- INSERT INTO sys_role_menu (role_id, menu_id) 
-- SELECT @admin_role_id, menu_id FROM sys_menu WHERE parent_id = @score_menu_id;

-- ============================================
-- 步骤8：验证SQL - 查询刚创建的菜单
-- ============================================
SELECT menu_id, menu_name, parent_id, path, component, menu_type, perms, status, visible
FROM sys_menu 
WHERE menu_id = @score_menu_id OR parent_id = @score_menu_id
ORDER BY parent_id, order_num;

