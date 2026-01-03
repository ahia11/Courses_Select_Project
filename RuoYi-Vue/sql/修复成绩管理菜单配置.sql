-- ============================================
-- 修复"成绩管理"菜单配置的SQL脚本
-- 问题分析：
-- 1. 菜单已存在（menu_id=2000, 2001），但权限标识不匹配
-- 2. 后端使用 course:score:* 权限，但菜单使用 score:score:* 权限
-- 3. 缺少部分按钮权限（查询、新增、修改、删除）
-- ============================================

-- 步骤1：更新主菜单（2000）配置
UPDATE sys_menu 
SET 
    path = '/score',  -- 修正：Vue Router要求路径必须以"/"开头
    component = NULL,
    menu_type = 'M',
    visible = '0',
    status = '0',
    icon = 'edit',
    update_by = 'admin',
    update_time = sysdate(),
    remark = '成绩管理菜单'
WHERE menu_id = 2000;

-- 步骤2：更新子菜单（2001）配置，修正权限标识和路径
UPDATE sys_menu 
SET 
    path = 'score',  -- 子菜单路径相对于父菜单，不需要前导斜杠
    component = 'score/score/index',
    menu_type = 'C',
    visible = '0',
    status = '0',
    perms = 'course:score:list',  -- 修正权限标识，匹配后端Controller
    icon = 'edit',
    update_by = 'admin',
    update_time = sysdate(),
    remark = '学生成绩菜单'
WHERE menu_id = 2001;

-- 步骤3：删除旧的按钮权限（如果存在错误的）
-- 注意：2008-2012是选课记录的按钮，parent_id错误地指向了2007，这些应该删除或移到正确位置
-- 这里只删除成绩管理相关的错误按钮
DELETE FROM sys_role_menu WHERE menu_id IN (
    SELECT menu_id FROM sys_menu 
    WHERE parent_id = 2001 
    AND perms NOT LIKE 'course:score:%'
    AND menu_id != 2007  -- 保留2007，稍后会修正
);
DELETE FROM sys_menu 
WHERE parent_id = 2001 
AND perms NOT LIKE 'course:score:%'
AND menu_id != 2007;  -- 保留2007，稍后会修正

-- 删除2007下面错误的子菜单（2008-2012应该是选课记录的按钮，不应该在成绩管理下）
DELETE FROM sys_role_menu WHERE menu_id IN (2008, 2009, 2010, 2011, 2012);
DELETE FROM sys_menu WHERE menu_id IN (2008, 2009, 2010, 2011, 2012);

-- 步骤4：检查并插入缺失的按钮权限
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
) 
SELECT 
    '成绩查询', 
    2001, 
    1, 
    '#', 
    '', 
    '1', 
    '0', 
    'F', 
    '0', 
    '0', 
    'course:score:query', 
    '#', 
    'admin', 
    sysdate(), 
    ''
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menu 
    WHERE parent_id = 2001 AND perms = 'course:score:query'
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
) 
SELECT 
    '成绩新增', 
    2001, 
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
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menu 
    WHERE parent_id = 2001 AND perms = 'course:score:add'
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
) 
SELECT 
    '成绩修改', 
    2001, 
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
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menu 
    WHERE parent_id = 2001 AND perms = 'course:score:edit'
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
) 
SELECT 
    '成绩删除', 
    2001, 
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
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menu 
    WHERE parent_id = 2001 AND perms = 'course:score:remove'
);

-- 更新导出按钮（如果已存在但权限不对）
-- 注意：2007的parent_id在数据中显示为2007，需要修正为2001
UPDATE sys_menu 
SET 
    parent_id = 2001,  -- 修正parent_id
    perms = 'course:score:export',
    order_num = 5,
    update_by = 'admin',
    update_time = sysdate()
WHERE menu_id = 2007;

-- 如果导出按钮不存在，则插入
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
) 
SELECT 
    '成绩导出', 
    2001, 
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
WHERE NOT EXISTS (
    SELECT 1 FROM sys_menu 
    WHERE parent_id = 2001 AND perms = 'course:score:export'
);

-- ============================================
-- 验证SQL：查询修复后的菜单配置
-- ============================================
SELECT 
    menu_id, 
    menu_name, 
    parent_id, 
    path, 
    component, 
    menu_type, 
    perms, 
    status, 
    visible,
    order_num
FROM sys_menu 
WHERE menu_id IN (2000, 2001) OR parent_id = 2001
ORDER BY parent_id, order_num;

-- ============================================
-- 注意事项：
-- 1. 执行此脚本后，需要在"系统管理" -> "角色管理"中为相应角色分配菜单权限
-- 2. 如果菜单仍不显示，请检查：
--    - 菜单的status是否为'0'（正常）
--    - 菜单的visible是否为'0'（显示）
--    - 当前用户角色是否已分配该菜单权限
-- 3. 如果前端页面不存在，需要创建 score/score/index.vue 文件
-- ============================================

