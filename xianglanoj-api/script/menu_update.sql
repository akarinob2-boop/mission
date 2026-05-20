-- 合并比赛和作业-练习为"活动"菜单
-- 合并管理员权限，删除校长、教师等冗余角色
-- 为学生角色添加必要的菜单权限
-- 执行日期: 2026-05-21

-- 1. 隐藏原有的"比赛"菜单
UPDATE `sys_menu` SET `is_hidden` = 'T' WHERE `id` = 'a3c34b69f7be4e3299a2dfce6bf98bf4';

-- 2. 隐藏原有的"作业-练习"菜单
UPDATE `sys_menu` SET `is_hidden` = 'T' WHERE `id` = 'c62a45cc9d3c4fa69c240fde6ae05b70';

-- 3. 添加新的"活动"菜单 (如果不存在)
INSERT INTO `sys_menu` (`id`, `pid`, `path`, `name`, `title`, `type`, `icon`, `component`, `redirect`, `sort`, `deep`, `menu_type_cd`, `permissions`, `is_hidden`, `has_children`, `is_link`, `is_full`, `is_affix`, `is_keep_alive`, `create_time`, `update_time`, `create_id`, `update_id`, `del_flag`, `delete_id`, `delete_time`, `use_data_scope`, `tenant_id`)
VALUES
('e1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6', '0', '/oj/topic/topic', 'oj-activity', '活动', 'Common', 'Connection', '/oj/topic/topic/index', '', 800, 1, '1002002', 'topic.query_table', 'F', 'T', 'F', 'F', 'F', 'F', NOW(), NOW(), 1, 1, 'F', NULL, NULL, 'F', 'GLOWXQ')
ON DUPLICATE KEY UPDATE `title` = '活动', `icon` = 'Connection';

-- 4. 删除冗余角色相关的权限分配
DELETE FROM `sys_role_menu` WHERE `role_id` IN (6, 8);  -- 教师、校长

-- 5. 删除冗余角色
DELETE FROM `sys_role` WHERE `id` IN (6, 8) AND `role_name` IN ('教师', '校长');

-- 6. 将校长、教师的用户角色改为管理员
UPDATE `sys_user_role` SET `role_id` = 1 WHERE `role_id` IN (6, 8);

-- 7. 为学生角色添加必要的菜单权限
-- 先删除学生角色的旧权限（如果有）
DELETE FROM `sys_role_menu` WHERE `role_id` = 4;

-- 添加学生角色的菜单权限
INSERT INTO `sys_role_menu` (`menu_id`, `role_id`, `tenant_id`) VALUES
-- 首页
('8ece44129e8047e7b492ab42d32aff8e', 4, 'GLOWXQ'),
-- 题目
('92a7fe55d18d49888974e6b1909332a0', 4, 'GLOWXQ'),
-- 活动（合并后的菜单）
('e1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6', 4, 'GLOWXQ'),
-- 班级
('2c4749c308084dfd8ce3906c5cdeda23', 4, 'GLOWXQ'),
-- 课程
('58d47947a01342e5b5e62447d1b9feb1', 4, 'GLOWXQ'),
-- 测评
('b7ff08a48e6343c3be6696f3512c15e9', 4, 'GLOWXQ'),
-- GlowC
('6977359ec55c40aa80b908fdd323148f', 4, 'GLOWXQ'),
-- 编程游戏
('85fc576bc9094be5a85cc773fcd7a236', 4, 'GLOWXQ'),
-- 代码
('e0291f59e82a42ffb7899e4b6174cf94', 4, 'GLOWXQ'),
-- 代码记录
('41b54cf19c584995bfdc08acf411e18d', 4, 'GLOWXQ'),
-- 代码监控
('8d89a35c15f74f9dbec6397098b15c05', 4, 'GLOWXQ');

-- 注意：执行此脚本后，原有的校长和教师用户将变为管理员角色
-- 学生角色现在可以访问所有Common类型的菜单
