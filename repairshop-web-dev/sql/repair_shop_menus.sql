-- =============================================================================
-- 修车铺业务菜单（平铺顶级，无 repair_shop 父级目录）
-- 表：sys_menu / sys_role_menu（标准权限菜单模型）
-- 组件路径对应前端：src/views/repair_shop/*/index.vue
-- 执行后请用 admin 重新登录；非超管角色请在「角色管理」勾选菜单
-- =============================================================================

-- 0. 可选排查
-- SELECT menu_id, menu_name, parent_id, path, component, menu_type, order_num
-- FROM sys_menu
-- WHERE path IN (
--   'repairWorkbench','repairUser','repairer','station','repairOrder',
--   'repairPrice','repairRevenue','repairNotice','repairFeedback'
-- ) OR path = 'repair_shop' OR menu_name = '修车铺后台';

-- 1. 清理旧的 repair_shop 目录及子菜单（若曾插入过）
DELETE FROM sys_role_menu
WHERE menu_id IN (
  SELECT menu_id FROM (
    SELECT menu_id FROM sys_menu
    WHERE path = 'repair_shop'
       OR menu_name = '修车铺后台'
       OR component LIKE 'repair_shop/%'
       OR path IN (
         'repairWorkbench','repairUser','repairer','station','repairOrder',
         'repairPrice','repairRevenue','repairNotice','repairFeedback'
       )
  ) t
);

DELETE FROM sys_menu
WHERE path = 'repair_shop'
   OR menu_name = '修车铺后台'
   OR component LIKE 'repair_shop/%'
   OR path IN (
     'repairWorkbench','repairUser','repairer','station','repairOrder',
     'repairPrice','repairRevenue','repairNotice','repairFeedback'
   );

-- 2. 插入平铺顶级菜单（menu_type = C，parent_id = 0）
--    menu_id 使用 3001~3009，若冲突请改号
INSERT INTO sys_menu (
  menu_id, menu_name, parent_id, order_num, path, component, query, route_name,
  is_frame, is_cache, menu_type, visible, status, perms, icon, create_by, create_time, remark
) VALUES
(3001, '工作台',       0, 1, 'repairWorkbench', 'repair_shop/workbench/index', '', 'RepairWorkbench', 1, 0, 'C', '0', '0', 'repair:workbench:list',  'dashboard',      'admin', sysdate(), '修车铺-工作台'),
(3002, '用户管理',     0, 2, 'repairUser',      'repair_shop/user/index',      '', 'RepairUser',      1, 0, 'C', '0', '0', 'repair:user:list',       'team',           'admin', sysdate(), '修车铺-用户管理'),
(3003, '维修人员管理', 0, 3, 'repairer',        'repair_shop/repairer/index',  '', 'RepairRepairer',  1, 0, 'C', '0', '0', 'repair:repairer:list',   'tool',           'admin', sysdate(), '修车铺-维修人员'),
(3004, '维修点管理',   0, 4, 'station',         'repair_shop/station/index',   '', 'RepairStation',   1, 0, 'C', '0', '0', 'repair:station:list',    'environment',    'admin', sysdate(), '修车铺-维修点'),
(3005, '工单管理',     0, 5, 'repairOrder',     'repair_shop/order/index',     '', 'RepairOrder',     1, 0, 'C', '0', '0', 'repair:order:list',      'file-text',      'admin', sysdate(), '修车铺-工单'),
(3006, '价格与配件管理', 0, 6, 'repairPrice',   'repair_shop/price/index',     '', 'RepairPrice',     1, 0, 'C', '0', '0', 'repair:price:list',      'dollar',         'admin', sysdate(), '修车铺-价格配件'),
(3007, '收益明细',     0, 7, 'repairRevenue',   'repair_shop/revenue/index',   '', 'RepairRevenue',   1, 0, 'C', '0', '0', 'repair:revenue:list',    'money-collect',  'admin', sysdate(), '修车铺-收益'),
(3008, '公告管理',     0, 8, 'repairNotice',    'repair_shop/notice/index',    '', 'RepairNotice',    1, 0, 'C', '0', '0', 'repair:notice:list',     'notification',   'admin', sysdate(), '修车铺-公告'),
(3009, '评价与反馈',   0, 9, 'repairFeedback',  'repair_shop/feedback/index',  '', 'RepairFeedback',  1, 0, 'C', '0', '0', 'repair:feedback:list',   'star',           'admin', sysdate(), '修车铺-评价反馈');

-- 3. 授权给超级管理员（role_id = 1）
INSERT INTO sys_role_menu (role_id, menu_id)
SELECT 1, m.menu_id
FROM sys_menu m
WHERE m.menu_id BETWEEN 3001 AND 3009
  AND NOT EXISTS (
    SELECT 1 FROM sys_role_menu rm
    WHERE rm.role_id = 1 AND rm.menu_id = m.menu_id
  );

-- 4. 可选：抬高自增，避免后续手工 ID 冲突
-- ALTER TABLE sys_menu AUTO_INCREMENT = 3100;
