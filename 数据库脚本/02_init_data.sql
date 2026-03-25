-- ========================================
-- 勘察云系统测试数据初始化脚本
-- ========================================

USE `prospect`;

-- ========================================
-- 1. 部门数据
-- ========================================
INSERT INTO `department` (`id`, `parent_id`, `dept_name`, `dept_code`, `sort`, `leader_id`, `phone`, `email`, `status`) VALUES
(1, 0, '勘察云公司', 'PROSPECT', 0, 1, '0755-12345678', 'contact@prospect.com', 1),
(2, 1, '技术部', 'TECH', 1, 2, '0755-12345601', 'tech@prospect.com', 1),
(3, 1, '项目部', 'PROJECT', 2, 3, '0755-12345602', 'project@prospect.com', 1),
(4, 1, '质量部', 'QUALITY', 3, 4, '0755-12345603', 'quality@prospect.com', 1),
(5, 2, '研发组', 'DEV', 1, NULL, NULL, NULL, 1),
(6, 2, '运维组', 'OPS', 2, NULL, NULL, NULL, 1),
(7, 3, '勘察一组', 'PROJ1', 1, NULL, NULL, NULL, 1),
(8, 3, '勘察二组', 'PROJ2', 2, NULL, NULL, NULL, 1);

-- ========================================
-- 2. 角色数据
-- ========================================
INSERT INTO `role` (`id`, `role_code`, `role_name`, `description`, `sort`, `status`) VALUES
(1, 'SUPER_ADMIN', '超级管理员', '系统最高权限，拥有所有操作权限', 1, 1),
(2, 'ADMIN', '系统管理员', '拥有系统管理和配置权限', 2, 1),
(3, 'PROJECT_MANAGER', '项目经理', '负责项目管理和协调', 3, 1),
(4, 'TECHNICAL_LEADER', '技术负责人', '负责技术方案和质量把关', 4, 1),
(5, 'FIELD_ENGINEER', '现场工程师', '负责现场勘察作业', 5, 1),
(6, 'QUALITY_INSPECTOR', '质量检查员', '负责质量检查和验收', 6, 1),
(7, 'MEMBER', '项目成员', '普通项目成员', 7, 1);

-- ========================================
-- 3. 用户数据
-- 密码统一为：123456（BCrypt加密后的值）
-- ========================================
INSERT INTO `user` (`id`, `username`, `password`, `email`, `phone`, `real_name`, `avatar`, `department_id`, `status`, `data_scope`) VALUES
(1, 'admin', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'admin@prospect.com', '13800138000', '系统管理员', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTL1', 1, 1, 'ALL'),
(2, 'zhangsan', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'zhangsan@prospect.com', '13800138001', '张三', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTL2', 2, 1, 'DEPT'),
(3, 'lisi', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'lisi@prospect.com', '13800138002', '李四', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTL3', 3, 1, 'PROJECT'),
(4, 'wangwu', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'wangwu@prospect.com', '13800138003', '王五', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTL4', 4, 1, 'DEPT'),
(5, 'zhaoliu', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'zhaoliu@prospect.com', '13800138004', '赵六', 'https://thirdwx.qlogo.cn/mmopen/vi_32/Q0j4TwGTfTL5', 3, 1, 'PROJECT'),
(6, 'user01', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'user01@prospect.com', '13800138005', '测试用户01', NULL, 7, 1, 'SELF'),
(7, 'user02', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'user02@prospect.com', '13800138006', '测试用户02', NULL, 7, 1, 'SELF'),
(8, 'user03', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYzpWSeWyJG', 'user03@prospect.com', '13800138007', '测试用户03', NULL, 7, 1, 'SELF');

-- ========================================
-- 4. 用户角色关联数据
-- ========================================
INSERT INTO `user_role` (`user_id`, `role_id`) VALUES
(1, 1),  -- admin -> 超级管理员
(2, 2),  -- zhangsan -> 系统管理员
(3, 3),  -- lisi -> 项目经理
(4, 4),  -- wangwu -> 技术负责人
(5, 5),  -- zhaoliu -> 现场工程师
(6, 7),  -- user01 -> 项目成员
(7, 7),  -- user02 -> 项目成员
(8, 7);  -- user03 -> 项目成员

-- ========================================
-- 5. 权限数据（部分核心权限）
-- ========================================
INSERT INTO `permission` (`id`, `parent_id`, `permission_code`, `permission_name`, `permission_type`, `path`, `icon`, `sort`) VALUES
-- 一级菜单
(1, 0, 'system', '系统管理', 1, '/system', 'SettingOutlined', 1),
(2, 0, 'project', '项目管理', 1, '/project', 'ProjectOutlined', 2),
(3, 0, 'hole', '钻孔管理', 1, '/hole', 'EnvironmentOutlined', 3),
(4, 0, 'workflow', '工作流', 1, '/workflow', 'BranchesOutlined', 4),
(5, 0, 'data', '数据分析', 1, '/data', 'BarChartOutlined', 5),

-- 系统管理子菜单
(101, 1, 'system:user', '用户管理', 1, '/system/user', 'UserOutlined', 1),
(102, 1, 'system:role', '角色管理', 1, '/system/role', 'TeamOutlined', 2),
(103, 1, 'system:permission', '权限管理', 1, '/system/permission', 'SafetyCertificateOutlined', 3),
(104, 1, 'system:dept', '部门管理', 1, '/system/dept', 'ApartmentOutlined', 4),
(105, 1, 'system:config', '系统配置', 1, '/system/config', 'ControlOutlined', 5),
(106, 1, 'system:log', '操作日志', 1, '/system/log', 'FileTextOutlined', 6),

-- 项目管理子菜单
(201, 2, 'project:list', '项目列表', 1, '/project/list', 'UnorderedListOutlined', 1),
(202, 2, 'project:create', '创建项目', 2, NULL, NULL, 2),
(203, 2, 'project:edit', '编辑项目', 2, NULL, NULL, 3),
(204, 2, 'project:delete', '删除项目', 2, NULL, NULL, 4),
(205, 2, 'project:approval', '项目审批', 2, NULL, NULL, 5),
(206, 2, 'project:member', '项目成员', 1, '/project/member', 'TeamOutlined', 6),

-- 钻孔管理子菜单
(301, 3, 'hole:list', '钻孔列表', 1, '/hole/list', 'UnorderedListOutlined', 1),
(302, 3, 'hole:create', '创建钻孔', 2, NULL, NULL, 2),
(303, 3, 'hole:edit', '编辑钻孔', 2, NULL, NULL, 3),
(304, 3, 'hole:delete', '删除钻孔', 2, NULL, NULL, 4),
(305, 3, 'hole:stratum', '地层管理', 1, '/hole/stratum', 'BarsOutlined', 5),
(306, 3, 'hole:sample', '样品管理', 1, '/hole/sample', 'ExperimentOutlined', 6),

-- 接口权限
(1001, 0, 'api:project:read', '项目查询接口', 3, NULL, NULL, 1),
(1002, 0, 'api:project:write', '项目写入接口', 3, NULL, NULL, 2),
(1003, 0, 'api:hole:read', '钻孔查询接口', 3, NULL, NULL, 3),
(1004, 0, 'api:hole:write', '钻孔写入接口', 3, NULL, NULL, 4);

-- ========================================
-- 6. 角色权限关联数据（超级管理员拥有所有权限）
-- ========================================
INSERT INTO `role_permission` (`role_id`, `permission_id`)
SELECT 1, `id` FROM `permission`;

-- ========================================
-- 7. 项目数据
-- ========================================
INSERT INTO `project` (`id`, `project_no`, `project_name`, `project_code`, `client_name`, `project_location`, `longitude`, `latitude`, `investigation_phase`, `project_category`, `leader_id`, `technical_leader_id`, `plan_start_date`, `plan_end_date`, `budget`, `status`, `progress`, `description`) VALUES
(1, 'PRJ2024001', '深圳湾科技生态园勘察项目', 'SZ-2024-001', '深圳湾科技发展有限公司', '广东省深圳市南山区深圳湾科技生态园', 113.9455, 22.5332, 'DETAILED', 'CIVIL_BUILDING', 3, 4, '2024-01-01', '2024-06-30', 1500000.00, 'IN_PROGRESS', 65.50, '本工程位于深圳市南山区深圳湾科技生态园，主要建筑物为2栋高层办公楼，地上24层，地下3层，采用框架剪力墙结构，基础形式拟采用筏板基础。'),
(2, 'PRJ2024002', '广州白云国际机场三期扩建工程勘察', 'GZ-2024-001', '广州白云国际机场股份有限公司', '广东省广州市白云区白云国际机场', 113.2988, 23.3934, 'PRELIMINARY', 'TRANSPORTATION', 3, 4, '2024-02-01', '2024-08-31', 3500000.00, 'IN_PROGRESS', 40.00, '广州白云国际机场三期扩建工程包括T3航站楼、交通中心及相关配套设施，总建筑面积约120万平方米。'),
(3, 'PRJ2024003', '珠海横琴新区综合管廊勘察', 'ZH-2024-001', '珠海大横琴股份有限公司', '广东省珠海市香洲区横琴新区', 113.5467, 22.1986, 'FEASIBILITY', 'MUNICIPAL', 5, 4, '2024-03-01', '2024-04-30', 800000.00, 'PENDING_APPROVAL', 0.00, '珠海横琴新区综合管廊工程项目，总长度约15公里，包含电力、通信、燃气、给水、再生水等管线。'),
(4, 'PRJ2024004', '东莞松山湖华为终端总部勘察', 'DG-2024-001', '华为技术有限公司', '广东省东莞市松山湖高新技术产业开发区', 113.8765, 22.9456, 'DETAILED', 'INDUSTRIAL_BUILDING', 5, 4, '2024-01-15', '2024-05-31', 2000000.00, 'COMPLETED', 100.00, '华为终端总部项目，包含研发大楼、实验楼、食堂及相关配套设施。'),
(5, 'PRJ2024005', '佛山地铁3号线勘察项目', 'FS-2024-001', '佛山市铁路投资建设集团有限公司', '广东省佛山市禅城区', 113.1212, 23.0215, 'DETAILED', 'TRANSPORTATION', 3, 4, '2024-02-15', '2024-07-31', 2800000.00, 'IN_PROGRESS', 55.00, '佛山地铁3号线工程线路全长约69.5公里，设车站37座，其中换乘站17座。');

-- ========================================
-- 8. 项目成员数据
-- ========================================
INSERT INTO `project_member` (`project_id`, `user_id`, `project_role`) VALUES
-- 项目1成员
(1, 3, 'LEADER'),  -- lisi -> 项目经理
(1, 4, 'TECHNICAL_LEADER'),  -- wangwu -> 技术负责人
(1, 5, 'FIELD_ENGINEER'),  -- zhaoliu -> 现场工程师
(1, 6, 'MEMBER'),  -- user01 -> 项目成员
(1, 7, 'MEMBER'),  -- user02 -> 项目成员
-- 项目2成员
(2, 3, 'LEADER'),
(2, 4, 'TECHNICAL_LEADER'),
(2, 6, 'FIELD_ENGINEER'),
-- 项目3成员
(3, 3, 'LEADER'),
(3, 4, 'TECHNICAL_LEADER'),
-- 项目4成员
(4, 5, 'LEADER'),
(4, 4, 'TECHNICAL_LEADER'),
(4, 7, 'QUALITY_INSPECTOR'),
-- 项目5成员
(5, 3, 'LEADER'),
(5, 4, 'TECHNICAL_LEADER'),
(5, 5, 'FIELD_ENGINEER'),
(5, 8, 'MEMBER');

-- ========================================
-- 9. 钻孔数据
-- ========================================
INSERT INTO `hole` (`id`, `project_id`, `hole_no`, `hole_name`, `longitude`, `latitude`, `elevation`, `depth`, `drill_method`, `diameter`, `start_date`, `end_date`, `status`, `remarks`) VALUES
-- 项目1的钻孔
(1, 1, 'ZK1-1', 'ZK1-1号孔', 113.9455, 22.5332, 5.200, 30.5, 'ROTARY_DRILLING', 127.0, '2024-01-10', '2024-01-12', 'COMPLETED', '终孔深度30.5m，岩芯采取率85%'),
(2, 1, 'ZK1-2', 'ZK1-2号孔', 113.9460, 22.5335, 5.150, 35.2, 'ROTARY_DRILLING', 127.0, '2024-01-11', '2024-01-14', 'COMPLETED', '终孔深度35.2m，岩芯采取率82%'),
(3, 1, 'ZK1-3', 'ZK1-3号孔', 113.9465, 22.5338, 5.180, 28.8, 'ROTARY_DRILLING', 127.0, '2024-01-12', '2024-01-14', 'COMPLETED', '终孔深度28.8m，岩芯采取率88%'),
(4, 1, 'ZK1-4', 'ZK1-4号孔', 113.9450, 22.5330, 5.220, 32.0, 'WIRE_LINE', 127.0, '2024-01-13', '2024-01-16', 'COMPLETED', '绳索取芯钻进，岩芯采取率92%'),
(5, 1, 'ZK1-5', 'ZK1-5号孔', 113.9458, 22.5336, 5.190, 40.5, 'ROTARY_DRILLING', 127.0, '2024-01-14', '2024-01-18', 'COMPLETED', '终孔深度40.5m，遇到地下水'),
-- 项目2的钻孔
(6, 2, 'ZK2-1', 'ZK2-1号孔', 113.2988, 23.3934, 8.500, 45.0, 'ROTARY_DRILLING', 150.0, '2024-02-10', '2024-02-15', 'DRILLING', '正在钻进中'),
(7, 2, 'ZK2-2', 'ZK2-2号孔', 113.2992, 23.3938, 8.450, 42.0, 'ROTARY_DRILLING', 150.0, '2024-02-12', '2024-02-16', 'DRILLING', '正在钻进中'),
(8, 2, 'ZK2-3', 'ZK2-3号孔', 113.2985, 23.3930, 8.550, 38.5, 'WIRE_LINE', 150.0, '2024-02-14', '2024-02-17', 'DRILLING', '正在钻进中'),
-- 项目5的钻孔
(9, 5, 'ZK5-1', 'ZK5-1号孔', 113.1212, 23.0215, 6.800, 50.0, 'ROTARY_DRILLING', 127.0, '2024-02-20', '2024-02-26', 'COMPLETED', '地铁车站勘察孔'),
(10, 5, 'ZK5-2', 'ZK5-2号孔', 113.1220, 23.0220, 6.750, 48.5, 'ROTARY_DRILLING', 127.0, '2024-02-21', '2024-02-26', 'COMPLETED', '地铁车站勘察孔');

-- ========================================
-- 10. 地层数据（ZK1-1号孔）
-- ========================================
INSERT INTO `stratum` (`hole_id`, `layer_no`, `layer_bottom_depth`, `layer_thickness`, `stratum_name`, `rock_soil_type`, `color`, `density`, `humidity`, `state`, `description`, `rqd`) VALUES
(1, 1, 2.5, 2.5, '素填土', 'SOIL', '褐黄色', '松散', '湿', '软塑', '褐黄色，主要由黏性土组成，含少量碎石，结构松散，稍湿，软塑。', NULL),
(1, 2, 6.8, 4.3, '粉质黏土', 'SOIL', '灰黄色', '中密', '湿', '可塑', '灰黄色，土质较均匀，含铁质氧化物斑点，摇震反应无，稍有光泽，干强度中等，韧性中等。', NULL),
(1, 3, 12.5, 5.7, '细砂', 'SOIL', '灰白色', '密实', '饱和', '中密', '灰白色，砂质较纯，分选较好，含少量黏性土，饱和，中密。', NULL),
(1, 4, 18.2, 5.7, '淤泥质黏土', 'SOIL', '深灰色', '稍密', '饱和', '流塑', '深灰色，土质较均匀，含少量有机质，有臭味，饱和，流塑。', NULL),
(1, 5, 22.8, 4.6, '强风化花岗岩', 'ROCK', '褐黄色', '密实', '稍湿', '坚硬', '褐黄色，原岩结构大部分破坏，矿物成分显著变化，岩芯呈碎块状，手可捏碎，岩芯采取率65%。', 45.0),
(1, 6, 30.5, 7.7, '中风化花岗岩', 'ROCK', '灰白色', '密实', '稍湿', '坚硬', '灰白色，花岗结构，块状构造，节理裂隙发育一般，岩芯呈短柱状，岩芯采取率85%。', 78.0);

-- ========================================
-- 11. 地层数据（ZK1-2号孔）
-- ========================================
INSERT INTO `stratum` (`hole_id`, `layer_no`, `layer_bottom_depth`, `layer_thickness`, `stratum_name`, `rock_soil_type`, `color`, `density`, `humidity`, `state`, `description`, `rqd`) VALUES
(2, 1, 3.0, 3.0, '杂填土', 'SOIL', '杂色', '松散', '湿', '软塑', '杂色，主要由建筑垃圾、黏性土组成，结构松散，稍湿，软塑。', NULL),
(2, 2, 7.5, 4.5, '粉质黏土', 'SOIL', '灰黄色', '中密', '湿', '可塑', '灰黄色，土质较均匀，含铁质氧化物斑点，摇震反应无，稍有光泽，干强度中等。', NULL),
(2, 3, 14.2, 6.7, '中砂', 'SOIL', '灰白色', '密实', '饱和', '密实', '灰白色，砂质较纯，分选较好，饱和，密实。', NULL),
(2, 4, 20.8, 6.6, '淤泥质粉质黏土', 'SOIL', '深灰色', '稍密', '饱和', '流塑', '深灰色，土质较均匀，含少量有机质，饱和，流塑。', NULL),
(2, 5, 26.5, 5.7, '强风化花岗岩', 'ROCK', '褐黄色', '密实', '稍湿', '坚硬', '褐黄色，原岩结构大部分破坏，岩芯呈碎块状，岩芯采取率60%。', 42.0),
(2, 6, 35.2, 8.7, '中风化花岗岩', 'ROCK', '灰白色', '密实', '稍湿', '坚硬', '灰白色，花岗结构，块状构造，岩芯呈短柱状，岩芯采取率82%。', 80.0);

-- ========================================
-- 12. 样品数据
-- ========================================
INSERT INTO `sample` (`hole_id`, `stratum_id`, `sample_no`, `sample_type`, `sample_depth_from`, `sample_depth_to`, `sample_length`, `test_type`, `status`) VALUES
(1, 2, 'T1-1', 'SOIL', 4.0, 4.2, 0.2, '含水率、密度、液限、塑限、压缩、直剪', 'COMPLETED'),
(1, 2, 'T1-2', 'SOIL', 6.0, 6.2, 0.2, '含水率、密度、液限、塑限、压缩、直剪', 'COMPLETED'),
(1, 3, 'T1-3', 'SOIL', 10.0, 10.2, 0.2, '含水率、密度、相对密度、渗透', 'COMPLETED'),
(1, 5, 'R1-1', 'ROCK', 25.0, 25.3, 0.3, '单轴抗压强度、点荷载', 'COMPLETED'),
(2, 2, 'T2-1', 'SOIL', 5.5, 5.7, 0.2, '含水率、密度、液限、塑限、压缩、直剪', 'TESTING'),
(2, 3, 'T2-2', 'SOIL', 12.0, 12.2, 0.2, '含水率、密度、相对密度、渗透', 'TESTING');

-- ========================================
-- 13. 原位测试数据
-- ========================================
INSERT INTO `in_situ_test` (`hole_id`, `stratum_id`, `test_type`, `test_depth`, `test_data`, `test_result`) VALUES
(1, 2, 'SPT', 3.5, '{"blow_count": 8}', 'N=8击，松散'),
(1, 2, 'SPT', 5.5, '{"blow_count": 12}', 'N=12击，稍密'),
(1, 3, 'SPT', 10.5, '{"blow_count": 25}', 'N=25击，中密'),
(1, 3, 'SPT', 12.5, '{"blow_count": 32}', 'N=32击，密实'),
(1, 5, 'SPT', 25.5, '{"blow_count": 68}', 'N=68击，很密'),
(2, 2, 'SPT', 4.5, '{"blow_count": 10}', 'N=10击，稍密'),
(2, 2, 'SPT', 6.5, '{"blow_count": 15}', 'N=15击，中密');

-- ========================================
-- 14. 系统配置数据
-- ========================================
INSERT INTO `system_config` (`config_key`, `config_value`, `config_type`, `description`) VALUES
('system.name', '勘察云系统', 'SYSTEM', '系统名称'),
('system.version', '1.0.0', 'SYSTEM', '系统版本'),
('system.company', '勘察云科技有限公司', 'SYSTEM', '公司名称'),
('file.max_size', '52428800', 'SYSTEM', '文件上传最大大小（字节）50MB'),
('file.allowed_types', 'jpg,jpeg,png,gif,pdf,doc,docx,xls,xlsx', 'SYSTEM', '允许上传的文件类型'),
('password.min_length', '6', 'SYSTEM', '密码最小长度'),
('password.max_length', '20', 'SYSTEM', '密码最大长度'),
('session.timeout', '900', 'SYSTEM', 'Session超时时间（秒）'),
('project.auto_no', 'true', 'BUSINESS', '项目编号是否自动生成');

-- ========================================
-- 15. 操作日志数据（示例）
-- ========================================
INSERT INTO `operation_log` (`module`, `operation`, `operation_desc`, `request_method`, `request_url`, `user_id`, `username`, `ip`, `status`, `execute_time`) VALUES
('用户管理', 'LOGIN', '用户登录', 'POST', '/api/v1/auth/login', 1, 'admin', '192.168.1.100', 1, 156),
('项目管理', 'CREATE', '创建项目', 'POST', '/api/v1/projects', 3, 'lisi', '192.168.1.101', 1, 234),
('项目管理', 'UPDATE', '更新项目', 'PUT', '/api/v1/projects/1', 3, 'lisi', '192.168.1.101', 1, 189),
('钻孔管理', 'CREATE', '创建钻孔', 'POST', '/api/v1/holes', 5, 'zhaoliu', '192.168.1.102', 1, 567),
('钻孔管理', 'UPDATE', '更新钻孔', 'PUT', '/api/v1/holes/1', 5, 'zhaoliu', '192.168.1.102', 1, 423);

-- ========================================
-- 16. 通知数据（示例）
-- ========================================
INSERT INTO `notification` (`title`, `content`, `notification_type`, `receiver_id`, `sender_id`, `business_type`, `business_id`) VALUES
('项目审批通知', '您有新的项目需要审批：深圳湾科技生态园勘察项目', 'APPROVAL', 3, 1, 'PROJECT', 3),
('钻孔审核通知', '您有新的钻孔需要审核：ZK1-1号孔', 'APPROVAL', 4, 5, 'HOLE', 1),
('任务分配通知', '您已被分配到项目：广州白云国际机场三期扩建工程勘察', 'TASK', 6, 3, 'PROJECT', 2),
('系统通知', '系统将于2024-03-01 22:00-23:00进行升级维护，请提前做好数据保存', 'SYSTEM', 1, NULL, NULL, NULL);

-- ========================================
-- 数据初始化完成
-- ========================================
SELECT '测试数据初始化完成！' AS message;
SELECT '管理员账号：admin，密码：123456' AS admin_account;
SELECT COUNT(*) AS department_count FROM `department`;
SELECT COUNT(*) AS user_count FROM `user`;
SELECT COUNT(*) AS project_count FROM `project`;
SELECT COUNT(*) AS hole_count FROM `hole`;
SELECT COUNT(*) AS stratum_count FROM `stratum`;
