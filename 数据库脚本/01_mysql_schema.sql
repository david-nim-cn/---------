-- ========================================
-- 勘察云系统数据库初始化脚本
-- 数据库版本：MySQL 8.0+
-- 字符集：utf8mb4
-- 排序规则：utf8mb4_unicode_ci
-- ========================================

-- 创建数据库
CREATE DATABASE IF NOT EXISTS `prospect`
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci
COMMENT '勘察云系统主数据库';

USE `prospect`;

-- ========================================
-- 用户和权限表
-- ========================================

-- 用户表
CREATE TABLE `user` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '用户ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `password` VARCHAR(255) NOT NULL COMMENT '密码（BCrypt加密）',
    `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
    `real_name` VARCHAR(50) DEFAULT NULL COMMENT '真实姓名',
    `avatar` VARCHAR(255) DEFAULT NULL COMMENT '头像URL',
    `department_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '部门ID',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-禁用',
    `data_scope` VARCHAR(20) DEFAULT 'SELF' COMMENT '数据权限范围：ALL-全部，DEPT-本部门，PROJECT-本项目，SELF-本人',
    `last_login_time` DATETIME DEFAULT NULL COMMENT '最后登录时间',
    `last_login_ip` VARCHAR(50) DEFAULT NULL COMMENT '最后登录IP',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `version` INT NOT NULL DEFAULT 0 COMMENT '版本号（乐观锁）',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_username` (`username`),
    UNIQUE KEY `uk_email` (`email`),
    UNIQUE KEY `uk_phone` (`phone`),
    KEY `idx_department` (`department_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 角色表
CREATE TABLE `role` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '角色ID',
    `role_code` VARCHAR(50) NOT NULL COMMENT '角色编码',
    `role_name` VARCHAR(50) NOT NULL COMMENT '角色名称',
    `description` VARCHAR(200) DEFAULT NULL COMMENT '角色描述',
    `sort` INT NOT NULL DEFAULT 0 COMMENT '排序',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-禁用',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_role_code` (`role_code`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色表';

-- 用户角色关联表
CREATE TABLE `user_role` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
    `role_id` BIGINT UNSIGNED NOT NULL COMMENT '角色ID',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_user_role` (`user_id`, `role_id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_role_id` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户角色关联表';

-- 权限表
CREATE TABLE `permission` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '权限ID',
    `parent_id` BIGINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '父权限ID',
    `permission_code` VARCHAR(100) NOT NULL COMMENT '权限编码',
    `permission_name` VARCHAR(50) NOT NULL COMMENT '权限名称',
    `permission_type` TINYINT NOT NULL COMMENT '权限类型：1-菜单，2-按钮，3-接口',
    `path` VARCHAR(200) DEFAULT NULL COMMENT '路由路径',
    `icon` VARCHAR(100) DEFAULT NULL COMMENT '图标',
    `sort` INT NOT NULL DEFAULT 0 COMMENT '排序',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-禁用',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_permission_code` (`permission_code`),
    KEY `idx_parent_id` (`parent_id`),
    KEY `idx_type` (`permission_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='权限表';

-- 角色权限关联表
CREATE TABLE `role_permission` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `role_id` BIGINT UNSIGNED NOT NULL COMMENT '角色ID',
    `permission_id` BIGINT UNSIGNED NOT NULL COMMENT '权限ID',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_role_permission` (`role_id`, `permission_id`),
    KEY `idx_role_id` (`role_id`),
    KEY `idx_permission_id` (`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='角色权限关联表';

-- ========================================
-- 组织架构表
-- ========================================

-- 部门表
CREATE TABLE `department` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '部门ID',
    `parent_id` BIGINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '父部门ID',
    `dept_name` VARCHAR(50) NOT NULL COMMENT '部门名称',
    `dept_code` VARCHAR(50) NOT NULL COMMENT '部门编码',
    `sort` INT NOT NULL DEFAULT 0 COMMENT '排序',
    `leader_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '部门负责人ID',
    `phone` VARCHAR(20) DEFAULT NULL COMMENT '联系电话',
    `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '状态：1-正常，0-禁用',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_dept_code` (`dept_code`),
    KEY `idx_parent_id` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='部门表';

-- ========================================
-- 项目管理表
-- ========================================

-- 项目表
CREATE TABLE `project` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '项目ID',
    `project_no` VARCHAR(50) NOT NULL COMMENT '项目编号',
    `project_name` VARCHAR(200) NOT NULL COMMENT '项目名称',
    `project_code` VARCHAR(50) DEFAULT NULL COMMENT '项目代码',
    `client_name` VARCHAR(200) DEFAULT NULL COMMENT '客户名称',
    `project_location` TEXT COMMENT '项目位置',
    `longitude` DECIMAL(10, 6) DEFAULT NULL COMMENT '经度',
    `latitude` DECIMAL(10, 6) DEFAULT NULL COMMENT '纬度',
    `investigation_phase` VARCHAR(50) DEFAULT NULL COMMENT '勘察阶段：FEASIBILITY-可行性研究，PRELIMINARY-初步勘察，DETAILED-详细勘察，CONSTRUCTION-施工勘察',
    `project_category` VARCHAR(50) DEFAULT NULL COMMENT '项目类别：CIVIL_BUILDING-民用建筑，INDUSTRIAL_BUILDING-工业建筑，TRANSPORTATION-交通工程，WATER_CONSERVANCY-水利工程，MUNICIPAL-市政工程，GEOLOGICAL_DISASTER-地质灾害',
    `leader_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '项目负责人ID',
    `technical_leader_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '技术负责人ID',
    `plan_start_date` DATE DEFAULT NULL COMMENT '计划开始日期',
    `plan_end_date` DATE DEFAULT NULL COMMENT '计划结束日期',
    `actual_start_date` DATE DEFAULT NULL COMMENT '实际开始日期',
    `actual_end_date` DATE DEFAULT NULL COMMENT '实际结束日期',
    `budget` DECIMAL(12, 2) DEFAULT NULL COMMENT '项目预算',
    `status` VARCHAR(50) NOT NULL DEFAULT 'DRAFT' COMMENT '项目状态：DRAFT-草稿，PENDING_APPROVAL-待审批，IN_PROGRESS-进行中，PAUSED-暂停，COMPLETED-已完成，CANCELLED-已取消',
    `progress` DECIMAL(5, 2) NOT NULL DEFAULT 0.00 COMMENT '进度百分比（0-100）',
    `description` TEXT COMMENT '项目描述',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `version` INT NOT NULL DEFAULT 0 COMMENT '版本号（乐观锁）',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_project_no` (`project_no`),
    KEY `idx_project_name` (`project_name`),
    KEY `idx_leader` (`leader_id`),
    KEY `idx_status` (`status`),
    KEY `idx_phase` (`investigation_phase`),
    KEY `idx_category` (`project_category`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='项目表';

-- 项目成员表
CREATE TABLE `project_member` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `project_id` BIGINT UNSIGNED NOT NULL COMMENT '项目ID',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '用户ID',
    `project_role` VARCHAR(50) NOT NULL COMMENT '项目角色：LEADER-项目负责人，TECHNICAL_LEADER-技术负责人，FIELD_ENGINEER-现场工程师，QUALITY_INSPECTOR-质量检查员，MEMBER-项目成员',
    `join_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_project_user` (`project_id`, `user_id`),
    KEY `idx_project_id` (`project_id`),
    KEY `idx_user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='项目成员表';

-- 项目进度表
CREATE TABLE `project_progress` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `project_id` BIGINT UNSIGNED NOT NULL COMMENT '项目ID',
    `progress_name` VARCHAR(100) NOT NULL COMMENT '进度名称',
    `progress_type` VARCHAR(50) NOT NULL COMMENT '进度类型',
    `plan_date` DATE DEFAULT NULL COMMENT '计划日期',
    `actual_date` DATE DEFAULT NULL COMMENT '实际日期',
    `progress_rate` DECIMAL(5, 2) DEFAULT NULL COMMENT '完成百分比',
    `status` VARCHAR(50) NOT NULL DEFAULT 'PENDING' COMMENT '状态：PENDING-未开始，IN_PROGRESS-进行中，COMPLETED-已完成，DELAYED-延期',
    `remarks` TEXT COMMENT '备注',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_project_id` (`project_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='项目进度表';

-- ========================================
-- 钻孔管理表
-- ========================================

-- 钻孔表
CREATE TABLE `hole` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '钻孔ID',
    `project_id` BIGINT UNSIGNED NOT NULL COMMENT '项目ID',
    `hole_no` VARCHAR(50) NOT NULL COMMENT '钻孔编号',
    `hole_name` VARCHAR(100) DEFAULT NULL COMMENT '钻孔名称',
    `longitude` DECIMAL(10, 6) NOT NULL COMMENT '经度',
    `latitude` DECIMAL(10, 6) NOT NULL COMMENT '纬度',
    `elevation` DECIMAL(8, 3) NOT NULL COMMENT '高程（米）',
    `depth` DECIMAL(8, 3) NOT NULL COMMENT '钻孔深度（米）',
    `drill_method` VARCHAR(50) DEFAULT NULL COMMENT '钻进方法：ROTARY_DRILLING-回转钻进，PERCUSSION_DRILLING-冲击钻进，ROTARY_PERCUSSION-回转冲击钻进，WIRE_LINE-绳索取芯，DIAMOND_DRILLING-金刚石钻进',
    `diameter` DECIMAL(6, 2) DEFAULT NULL COMMENT '开孔直径（mm）',
    `start_date` DATE DEFAULT NULL COMMENT '开孔日期',
    `end_date` DATE DEFAULT NULL COMMENT '终孔日期',
    `status` VARCHAR(50) NOT NULL DEFAULT 'DRAFT' COMMENT '钻孔状态：DRAFT-草稿，DRILLING-钻进中，COMPLETED-已完成，REVIEWED-已审核，CANCELLED-已取消',
    `remarks` TEXT COMMENT '备注',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `version` INT NOT NULL DEFAULT 0 COMMENT '版本号（乐观锁）',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_hole_no` (`hole_no`),
    KEY `idx_project_id` (`project_id`),
    KEY `idx_status` (`status`),
    KEY `idx_location` (`longitude`, `latitude`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='钻孔表';

-- 地层表
CREATE TABLE `stratum` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '地层ID',
    `hole_id` BIGINT UNSIGNED NOT NULL COMMENT '钻孔ID',
    `layer_no` INT NOT NULL COMMENT '层序号',
    `layer_bottom_depth` DECIMAL(8, 3) NOT NULL COMMENT '层底深度（米）',
    `layer_thickness` DECIMAL(8, 3) NOT NULL COMMENT '层厚（米）',
    `stratum_name` VARCHAR(100) NOT NULL COMMENT '地层名称',
    `rock_soil_type` VARCHAR(50) NOT NULL COMMENT '岩土类型：SOIL-土，ROCK-岩石，SOIL_ROCK-土石混合',
    `color` VARCHAR(50) DEFAULT NULL COMMENT '颜色',
    `density` VARCHAR(50) DEFAULT NULL COMMENT '密度',
    `humidity` VARCHAR(50) DEFAULT NULL COMMENT '湿度',
    `state` VARCHAR(50) DEFAULT NULL COMMENT '状态',
    `description` TEXT NOT NULL COMMENT '地层描述',
    `rqd` DECIMAL(5, 2) DEFAULT NULL COMMENT 'RQD（岩石质量指标）',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_hole_id` (`hole_id`),
    KEY `idx_layer_no` (`layer_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='地层表';

-- 样品表
CREATE TABLE `sample` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '样品ID',
    `hole_id` BIGINT UNSIGNED NOT NULL COMMENT '钻孔ID',
    `stratum_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '地层ID',
    `sample_no` VARCHAR(50) NOT NULL COMMENT '样品编号',
    `sample_type` VARCHAR(50) NOT NULL COMMENT '样品类型：SOIL-土样，ROCK-岩样，WATER-水样',
    `sample_depth_from` DECIMAL(8, 3) DEFAULT NULL COMMENT '取样深度起始（米）',
    `sample_depth_to` DECIMAL(8, 3) DEFAULT NULL COMMENT '取样深度结束（米）',
    `sample_length` DECIMAL(8, 3) DEFAULT NULL COMMENT '样品长度（米）',
    `test_type` VARCHAR(200) DEFAULT NULL COMMENT '试验类型',
    `status` VARCHAR(50) NOT NULL DEFAULT 'PENDING' COMMENT '状态：PENDING-待送检，SENT-已送检，TESTING-试验中，COMPLETED-已完成',
    `remarks` TEXT COMMENT '备注',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_sample_no` (`sample_no`),
    KEY `idx_hole_id` (`hole_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='样品表';

-- 原位测试表
CREATE TABLE `in_situ_test` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '测试ID',
    `hole_id` BIGINT UNSIGNED NOT NULL COMMENT '钻孔ID',
    `stratum_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '地层ID',
    `test_type` VARCHAR(50) NOT NULL COMMENT '测试类型：SPT-标准贯入，CPT-静力触探，PMT-旁压仪，VST-十字板剪切',
    `test_depth` DECIMAL(8, 3) NOT NULL COMMENT '测试深度（米）',
    `test_data` JSON DEFAULT NULL COMMENT '测试数据（JSON格式）',
    `test_result` TEXT DEFAULT NULL COMMENT '测试结果',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_hole_id` (`hole_id`),
    KEY `idx_test_type` (`test_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='原位测试表';

-- 岩芯照片表
CREATE TABLE `core_photo` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '照片ID',
    `hole_id` BIGINT UNSIGNED NOT NULL COMMENT '钻孔ID',
    `stratum_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '地层ID',
    `photo_no` VARCHAR(50) NOT NULL COMMENT '照片编号',
    `photo_depth_from` DECIMAL(8, 3) DEFAULT NULL COMMENT '照片深度起始（米）',
    `photo_depth_to` DECIMAL(8, 3) DEFAULT NULL COMMENT '照片深度结束（米）',
    `photo_url` VARCHAR(255) NOT NULL COMMENT '照片URL',
    `thumbnail_url` VARCHAR(255) DEFAULT NULL COMMENT '缩略图URL',
    `description` TEXT COMMENT '照片描述',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_hole_id` (`hole_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='岩芯照片表';

-- ========================================
-- 工作流表
-- ========================================

-- 流程定义表（Camunda自动创建，此处仅作参考）
-- CREATE TABLE IF NOT EXISTS `camunda`.`ACT_RE_PROCDEF` ...

-- 流程实例表
CREATE TABLE `process_instance` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `process_key` VARCHAR(100) NOT NULL COMMENT '流程定义Key',
    `process_instance_id` VARCHAR(100) NOT NULL COMMENT '流程实例ID（Camunda）',
    `business_key` VARCHAR(100) NOT NULL COMMENT '业务Key（如项目ID）',
    `business_type` VARCHAR(50) NOT NULL COMMENT '业务类型：PROJECT-项目审批，HOLE-钻孔审批',
    `status` VARCHAR(50) NOT NULL DEFAULT 'RUNNING' COMMENT '状态：RUNNING-运行中，COMPLETED-已完成，CANCELLED-已取消，SUSPENDED-已挂起',
    `start_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '开始时间',
    `end_time` DATETIME DEFAULT NULL COMMENT '结束时间',
    `start_user_id` BIGINT UNSIGNED NOT NULL COMMENT '发起人ID',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_process_instance` (`process_instance_id`),
    KEY `idx_business_key` (`business_key`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='流程实例表';

-- 任务实例表
CREATE TABLE `task_instance` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `process_instance_id` VARCHAR(100) NOT NULL COMMENT '流程实例ID',
    `task_key` VARCHAR(100) NOT NULL COMMENT '任务Key',
    `task_id` VARCHAR(100) NOT NULL COMMENT '任务ID（Camunda）',
    `task_name` VARCHAR(100) NOT NULL COMMENT '任务名称',
    `assignee_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '处理人ID',
    `status` VARCHAR(50) NOT NULL DEFAULT 'PENDING' COMMENT '状态：PENDING-待处理，COMPLETED-已完成，CANCELLED-已取消',
    `start_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '开始时间',
    `end_time` DATETIME DEFAULT NULL COMMENT '结束时间',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_process_instance` (`process_instance_id`),
    KEY `idx_assignee` (`assignee_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='任务实例表';

-- ========================================
-- 文件管理表
-- ========================================

-- 文件表
CREATE TABLE `file` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '文件ID',
    `file_name` VARCHAR(255) NOT NULL COMMENT '文件名',
    `file_type` VARCHAR(50) NOT NULL COMMENT '文件类型：IMAGE-图片，DOCUMENT-文档，VIDEO-视频，OTHER-其他',
    `file_size` BIGINT UNSIGNED NOT NULL COMMENT '文件大小（字节）',
    `file_ext` VARCHAR(20) NOT NULL COMMENT '文件扩展名',
    `file_url` VARCHAR(500) NOT NULL COMMENT '文件URL（OSS）',
    `thumbnail_url` VARCHAR(500) DEFAULT NULL COMMENT '缩略图URL',
    `md5` VARCHAR(32) DEFAULT NULL COMMENT '文件MD5',
    `business_type` VARCHAR(50) DEFAULT NULL COMMENT '业务类型：PROJECT-项目，HOLE-钻孔，STRATUM-地层',
    `business_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '业务ID',
    `upload_user_id` BIGINT UNSIGNED NOT NULL COMMENT '上传用户ID',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_business` (`business_type`, `business_id`),
    KEY `idx_md5` (`md5`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文件表';

-- ========================================
-- 系统配置和日志表
-- ========================================

-- 系统配置表
CREATE TABLE `system_config` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '配置ID',
    `config_key` VARCHAR(100) NOT NULL COMMENT '配置键',
    `config_value` TEXT NOT NULL COMMENT '配置值',
    `config_type` VARCHAR(50) NOT NULL COMMENT '配置类型：SYSTEM-系统配置，BUSINESS-业务配置',
    `description` VARCHAR(200) DEFAULT NULL COMMENT '配置描述',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_config_key` (`config_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统配置表';

-- 操作日志表
CREATE TABLE `operation_log` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '日志ID',
    `module` VARCHAR(50) NOT NULL COMMENT '模块名称',
    `operation` VARCHAR(50) NOT NULL COMMENT '操作类型',
    `operation_desc` VARCHAR(200) NOT NULL COMMENT '操作描述',
    `request_method` VARCHAR(10) NOT NULL COMMENT '请求方法：GET, POST, PUT, DELETE',
    `request_url` VARCHAR(500) NOT NULL COMMENT '请求URL',
    `request_params` TEXT COMMENT '请求参数',
    `response_data` TEXT COMMENT '响应数据',
    `user_id` BIGINT UNSIGNED NOT NULL COMMENT '操作用户ID',
    `username` VARCHAR(50) NOT NULL COMMENT '操作用户名',
    `ip` VARCHAR(50) NOT NULL COMMENT '操作IP',
    `location` VARCHAR(100) DEFAULT NULL COMMENT '操作地点',
    `browser` VARCHAR(100) DEFAULT NULL COMMENT '浏览器',
    `os` VARCHAR(100) DEFAULT NULL COMMENT '操作系统',
    `status` TINYINT NOT NULL COMMENT '状态：1-成功，0-失败',
    `error_msg` TEXT COMMENT '错误信息',
    `execute_time` INT NOT NULL COMMENT '执行时长（毫秒）',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_module` (`module`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='操作日志表';

-- 登录日志表
CREATE TABLE `login_log` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '日志ID',
    `username` VARCHAR(50) NOT NULL COMMENT '用户名',
    `login_type` VARCHAR(20) NOT NULL COMMENT '登录类型：PASSWORD-密码登录，SMS-短信登录，SOCIAL-第三方登录',
    `user_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '用户ID',
    `ip` VARCHAR(50) NOT NULL COMMENT '登录IP',
    `location` VARCHAR(100) DEFAULT NULL COMMENT '登录地点',
    `browser` VARCHAR(100) DEFAULT NULL COMMENT '浏览器',
    `os` VARCHAR(100) DEFAULT NULL COMMENT '操作系统',
    `status` TINYINT NOT NULL COMMENT '状态：1-成功，0-失败',
    `error_msg` VARCHAR(500) DEFAULT NULL COMMENT '错误信息',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_username` (`username`),
    KEY `idx_user_id` (`user_id`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='登录日志表';

-- ========================================
-- 通知消息表
-- ========================================

-- 通知表
CREATE TABLE `notification` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '通知ID',
    `title` VARCHAR(200) NOT NULL COMMENT '通知标题',
    `content` TEXT NOT NULL COMMENT '通知内容',
    `notification_type` VARCHAR(50) NOT NULL COMMENT '通知类型：SYSTEM-系统通知，TASK-任务通知，APPROVAL-审批通知',
    `receiver_id` BIGINT UNSIGNED NOT NULL COMMENT '接收人ID',
    `sender_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '发送人ID',
    `business_type` VARCHAR(50) DEFAULT NULL COMMENT '业务类型',
    `business_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '业务ID',
    `is_read` TINYINT NOT NULL DEFAULT 0 COMMENT '是否已读：1-是，0-否',
    `read_time` DATETIME DEFAULT NULL COMMENT '阅读时间',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (`id`),
    KEY `idx_receiver` (`receiver_id`),
    KEY `idx_is_read` (`is_read`),
    KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='通知表';

-- ========================================
-- 索引优化建议
-- ========================================

-- 为高频查询字段添加复合索引
ALTER TABLE `project` ADD INDEX `idx_status_phase` (`status`, `investigation_phase`);
ALTER TABLE `hole` ADD INDEX `idx_project_status` (`project_id`, `status`);
ALTER TABLE `stratum` ADD INDEX `idx_hole_layer` (`hole_id`, `layer_no`);

-- ========================================
-- 监控系统表（重要：原系统包含完整的视频监控子系统）
-- ========================================

-- 监控设备表
CREATE TABLE `vidicon` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '监控设备ID',
    `code` VARCHAR(50) NOT NULL COMMENT '设备编号',
    `serial_number` VARCHAR(50) DEFAULT NULL COMMENT '序列号',
    `company_id` BIGINT UNSIGNED NOT NULL COMMENT '企业ID',
    `project_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '借出项目ID',
    `usage_status` TINYINT NOT NULL DEFAULT 0 COMMENT '借出状态：0-空闲，1-借出',
    `usage_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '使用记录ID（归还时添加该记录归还id）',
    `site` VARCHAR(255) DEFAULT NULL COMMENT '位置',
    `if_deleted` TINYINT NOT NULL DEFAULT 0 COMMENT '删除状态：0-未删除，1-已删除',
    `type` TINYINT NOT NULL COMMENT '设备类型：0-照片型，1-视频型',
    `secret_key` VARCHAR(255) DEFAULT NULL COMMENT '直播密钥',
    `manufacturer` VARCHAR(100) DEFAULT NULL COMMENT '制造商',
    `model` VARCHAR(100) DEFAULT NULL COMMENT '型号',
    `purchase_date` DATE DEFAULT NULL COMMENT '购买日期',
    `warranty_date` DATE DEFAULT NULL COMMENT '保修期至',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '设备状态：1-正常，0-故障',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `version` INT NOT NULL DEFAULT 0 COMMENT '版本号（乐观锁）',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_code` (`code`),
    KEY `idx_company` (`company_id`),
    KEY `idx_project` (`project_id`),
    KEY `idx_usage_status` (`usage_status`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='监控设备表';

-- 监控设备项目绑定表
CREATE TABLE `vidicon_project` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `project_id` BIGINT UNSIGNED NOT NULL COMMENT '项目ID',
    `vidicon_id` BIGINT UNSIGNED NOT NULL COMMENT '监控设备ID',
    `bind_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '绑定时间',
    `unbind_time` DATETIME DEFAULT NULL COMMENT '解绑时间',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '绑定状态：1-已绑定，0-已解绑',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `version` INT NOT NULL DEFAULT 0 COMMENT '版本号',
    PRIMARY KEY (`id`),
    KEY `idx_project_id` (`project_id`),
    KEY `idx_vidicon_id` (`vidicon_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='监控设备项目绑定表';

-- 钻孔监控绑定表
CREATE TABLE `hole_vidicon` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `hole_id` BIGINT UNSIGNED NOT NULL COMMENT '钻孔ID',
    `vidicon_id` BIGINT UNSIGNED NOT NULL COMMENT '监控设备ID',
    `bind_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '绑定时间',
    `unbind_time` DATETIME DEFAULT NULL COMMENT '解绑时间',
    `bind_user_id` BIGINT UNSIGNED NOT NULL COMMENT '绑定人ID',
    `unbind_user_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '解绑人ID',
    `status` TINYINT NOT NULL DEFAULT 1 COMMENT '绑定状态：1-已绑定，0-已解绑',
    `remarks` TEXT COMMENT '备注',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `version` INT NOT NULL DEFAULT 0 COMMENT '版本号',
    PRIMARY KEY (`id`),
    KEY `idx_hole_id` (`hole_id`),
    KEY `idx_vidicon_id` (`vidicon_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='钻孔监控绑定表';

-- 监控视频/照片URL记录表
CREATE TABLE `vidicon_url` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `hole_id` BIGINT UNSIGNED NOT NULL COMMENT '钻孔ID',
    `binding_id` BIGINT UNSIGNED NOT NULL COMMENT '绑定记录ID',
    `vidicon_id` BIGINT UNSIGNED NOT NULL COMMENT '监控设备ID',
    `start_time` DATETIME NOT NULL COMMENT '录制/拍摄开始时间',
    `end_time` DATETIME DEFAULT NULL COMMENT '录制/拍摄结束时间',
    `url` VARCHAR(500) NOT NULL COMMENT '视频/照片URL',
    `thumbnail_url` VARCHAR(500) DEFAULT NULL COMMENT '缩略图URL',
    `type` TINYINT NOT NULL COMMENT '类型：0-照片，1-视频',
    `file_size` BIGINT UNSIGNED DEFAULT NULL COMMENT '文件大小（字节）',
    `duration` INT DEFAULT NULL COMMENT '视频时长（秒）',
    `storage_type` VARCHAR(50) DEFAULT 'OSS' COMMENT '存储类型：OSS-阿里云OSS，LOCAL-本地存储',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    KEY `idx_hole_id` (`hole_id`),
    KEY `idx_vidicon_id` (`vidicon_id`),
    KEY `idx_start_time` (`start_time`),
    KEY `idx_type` (`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='监控视频/照片URL记录表';

-- 监控设备日报表
CREATE TABLE `vidicon_daily` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `project_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '项目ID',
    `vidicon_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '监控设备ID（为NULL表示项目整体统计）',
    `online_num` INT NOT NULL DEFAULT 0 COMMENT '在线数量',
    `offline_num` INT NOT NULL DEFAULT 0 COMMENT '离线数量',
    `total` INT NOT NULL DEFAULT 0 COMMENT '总数',
    `online_rate` DECIMAL(5, 2) DEFAULT 0.00 COMMENT '在线率（百分比）',
    `record_date` DATE NOT NULL COMMENT '统计日期',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_project_vidicon_date` (`project_id`, `vidicon_id`, `record_date`),
    KEY `idx_project_id` (`project_id`),
    KEY `idx_record_date` (`record_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='监控设备日报表';

-- 监控设备拉取标志表（用于记录从云端拉取视频/照片的进度）
CREATE TABLE `vidicon_marker` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `vidicon_id` BIGINT UNSIGNED NOT NULL COMMENT '监控设备ID',
    `next_marker` VARCHAR(255) DEFAULT NULL COMMENT '下一个起始标志',
    `last_pull_time` DATETIME DEFAULT NULL COMMENT '上次拉取时间',
    `pull_count` INT NOT NULL DEFAULT 0 COMMENT '拉取次数',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_vidicon_id` (`vidicon_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='监控设备拉取标志表';

-- 监控设备拉取时间表
CREATE TABLE `vidicon_pull_time` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `vidicon_id` BIGINT UNSIGNED NOT NULL COMMENT '监控设备ID',
    `last_photo_pull_time` DATETIME DEFAULT NULL COMMENT '上次拉取照片时间',
    `last_video_pull_time` DATETIME DEFAULT NULL COMMENT '上次拉取视频时间',
    `last_status_check_time` DATETIME DEFAULT NULL COMMENT '上次检查设备状态时间',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_vidicon_id` (`vidicon_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='监控设备拉取时间表';

-- 监控设备借用归还记录表
CREATE TABLE `vidicon_borrow_return` (
    `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '主键ID',
    `vidicon_id` BIGINT UNSIGNED NOT NULL COMMENT '监控设备ID',
    `project_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '借出项目ID',
    `borrow_user_id` BIGINT UNSIGNED NOT NULL COMMENT '借用人ID',
    `return_user_id` BIGINT UNSIGNED DEFAULT NULL COMMENT '归还人ID',
    `borrow_time` DATETIME NOT NULL COMMENT '借用时间',
    `return_time` DATETIME DEFAULT NULL COMMENT '归还时间',
    `borrow_reason` TEXT COMMENT '借用原因',
    `return_remarks` TEXT COMMENT '归还备注',
    `process_instance_id` VARCHAR(100) DEFAULT NULL COMMENT '工作流实例ID',
    `status` VARCHAR(50) NOT NULL DEFAULT 'BORROWED' COMMENT '状态：BORROWED-已借出，RETURNED-已归还',
    `create_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `update_time` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `version` INT NOT NULL DEFAULT 0 COMMENT '版本号',
    PRIMARY KEY (`id`),
    KEY `idx_vidicon_id` (`vidicon_id`),
    KEY `idx_project_id` (`project_id`),
    KEY `idx_borrow_user` (`borrow_user_id`),
    KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='监控设备借用归还记录表';

-- ========================================
-- 初始化数据脚本（请参考 02_init_data.sql）
-- ========================================
