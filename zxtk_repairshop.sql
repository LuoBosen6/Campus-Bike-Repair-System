/*
 Navicat Premium Dump SQL

 Source Server         : zxtk
 Source Server Type    : MySQL
 Source Server Version : 80016 (8.0.16)
 Source Host           : 10.10.90.16:3306
 Source Schema         : zxtk_repairshop

 Target Server Type    : MySQL
 Target Server Version : 80016 (8.0.16)
 File Encoding         : 65001

 Date: 31/08/2026 18:22:15
*/

-- 项目结构适配修订：2026-10-15，依据当前实体及 MyBatis Mapper。
-- 补齐价格、评价、维修人员、工单及工单日志结构；原有 INSERT 数据保持不变。
-- 目标语法基线为 MySQL 8.0.16（含生成列与 CHECK）；仍为全量恢复脚本，会删除同名表。
-- 不包含 CREATE DATABASE / USE；恢复前需明确目标数据库，不用于已有业务库增量升级。
--
-- 脱敏说明（演示数据清洗）：
--   1. 已移除与修车业务无关的历史业务表（考生信息、线索跟踪、照片、用户地址等）及其字典/菜单关联；
--   2. 已清空运营日志表 sys_oper_log / sys_logininfor 的历史记录，仅保留表结构；
--   3. 已移除真实姓名、真实手机号与内网/公网 IP，示例账号统一为 138xxxxxxxx 占位号；
--   4. 保留权限体系所需的 sys_menu / sys_role / sys_role_menu / sys_config 等基础数据。

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for gen_table
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table` (
  `table_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表名称',
  `table_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '表描述',
  `sub_table_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '实体类名称',
  `tpl_category` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'crud' COMMENT '使用的模板（crud单表操作 tree树表操作）',
  `tpl_web_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '前端模板类型（element-ui模版 element-plus模版）',
  `package_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成包路径',
  `module_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成模块名',
  `business_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成业务名',
  `function_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能名',
  `function_author` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '生成代码方式（0zip压缩包 1自定义路径）',
  `gen_path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '/' COMMENT '生成路径（不填默认项目路径）',
  `options` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '其它生成选项',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表';

-- ----------------------------
-- Records of gen_table
-- ----------------------------
BEGIN;
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (8, 'provinces', '省级行政区表', NULL, NULL, 'Provinces', 'crud', '', 'com.zxtk.system', 'system', 'provinces', '省级行政区', 'liuyong', '0', '/', NULL, 'admin', '2026-01-21 18:30:01', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (10, 'zxtk_members', '', NULL, NULL, 'ZxtkMembers', 'crud', '', 'com.zxtk.system', 'system', 'members', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-10 17:29:52', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (15, 'zxtk_car', '', NULL, NULL, 'ZxtkCar', 'crud', '', 'com.zxtk.system', 'system', 'car', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-13 09:30:43', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (16, 'zxtk_driver', '', NULL, NULL, 'ZxtkDriver', 'crud', '', 'com.zxtk.system', 'system', 'driver', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-13 09:30:43', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (17, 'zxtk_driver_scheduling', '', NULL, NULL, 'ZxtkDriverScheduling', 'crud', '', 'com.zxtk.system', 'system', 'scheduling', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-13 09:30:44', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (18, 'zxtk_reviews', '', NULL, NULL, 'ZxtkReviews', 'crud', '', 'com.zxtk.system', 'system', 'reviews', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-13 09:30:45', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (19, 'zxtk_driver', '', NULL, NULL, 'ZxtkDriver', 'crud', '', 'com.zxtk.system', 'system', 'driver', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-16 14:15:21', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (20, 'zxtk_driver', '', NULL, NULL, 'ZxtkDriver', 'crud', '', 'com.zxtk.system', 'system', 'driver', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-17 10:06:07', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (21, 'zxtk_operation', '', NULL, NULL, 'ZxtkOperation', 'crud', '', 'com.zxtk.system', 'system', 'operation', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-17 10:06:40', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (22, 'zxtk_feed_back', '', NULL, NULL, 'ZxtkFeedBack', 'crud', '', 'com.zxtk.system', 'system', 'back', NULL, 'liuyong', '0', '/', NULL, 'admin', '2026-03-17 11:15:00', '', NULL, NULL);
INSERT INTO `gen_table` (`table_id`, `table_name`, `table_comment`, `sub_table_name`, `sub_table_fk_name`, `class_name`, `tpl_category`, `tpl_web_type`, `package_name`, `module_name`, `business_name`, `function_name`, `function_author`, `gen_type`, `gen_path`, `options`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (23, 'sys_job', '定时任务调度表', NULL, NULL, 'SysJob', 'crud', '', 'com.zxtk.system', 'system', 'job', '定时任务调度', 'liuyong', '0', '/', NULL, 'admin', '2026-06-04 14:07:58', '', NULL, NULL);
COMMIT;

-- ----------------------------
-- Table structure for gen_table_column
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column` (
  `column_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` bigint(20) DEFAULT NULL COMMENT '归属表编号',
  `column_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列名称',
  `column_comment` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列描述',
  `column_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '列类型',
  `java_type` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'EQ' COMMENT '查询方式（等于、不等于、大于、小于、范围）',
  `html_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '显示类型（文本框、文本域、下拉框、复选框、单选框、日期控件）',
  `dict_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `sort` int(11) DEFAULT NULL COMMENT '排序',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=296 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='代码生成业务表字段';

-- ----------------------------
-- Records of gen_table_column
-- ----------------------------
BEGIN;
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (125, 8, 'id', NULL, 'int(11)', 'Long', 'id', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-01-21 18:30:01', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (126, 8, 'type', '行政区编码', 'int(11)', 'Long', 'type', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'select', '', 2, 'admin', '2026-01-21 18:30:01', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (127, 8, 'ext_id', '行政区编码', 'varchar(255)', 'String', 'extId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-01-21 18:30:01', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (128, 8, 'ext_name', '行政区名称', 'varchar(255)', 'String', 'extName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2026-01-21 18:30:01', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (129, 8, 'parent_id', '父级id', 'int(11)', 'Long', 'parentId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2026-01-21 18:30:01', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (130, 8, 'pinyin', '行政区名称拼音', 'varchar(255)', 'String', 'pinyin', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2026-01-21 18:30:01', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (131, 8, 'pinyin_prefix', '行政区名称拼音', 'varchar(255)', 'String', 'pinyinPrefix', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2026-01-21 18:30:01', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (132, 8, 'remark', '省级行政区名称', 'varchar(255)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 8, 'admin', '2026-01-21 18:30:02', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (133, 8, 'name', '行政区名称简称', 'varchar(255)', 'String', 'name', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 9, 'admin', '2026-01-21 18:30:02', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (151, 10, 'id', 'id', 'varchar(255)', 'String', 'id', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-10 17:29:53', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (152, 10, 'name', '姓名', 'varchar(255)', 'String', 'name', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2026-03-10 17:29:53', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (153, 10, 'url', '路径', 'varchar(255)', 'String', 'url', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-03-10 17:29:53', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (154, 10, 'age', '年龄', 'int(11)', 'Long', 'age', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-03-10 17:29:53', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (197, 15, 'car_id', '车辆id', 'int(11)', 'Long', 'carId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (198, 15, 'car_plate_number', '车牌号', 'varchar(50)', 'String', 'carPlateNumber', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (199, 15, 'car_brand', '车型/品牌', 'varchar(50)', 'String', 'carBrand', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (200, 15, 'car_color', '车颜色', 'varchar(50)', 'String', 'carColor', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (201, 15, 'car_status', '车辆状态', 'varchar(100)', 'String', 'carStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 5, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (202, 15, 'remarks', '备注', 'varchar(500)', 'String', 'remarks', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 6, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (203, 15, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (204, 15, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (205, 15, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (206, 15, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (207, 15, 'application_id', '公车申请id', 'int(11)', 'Long', 'applicationId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (208, 15, 'remark', '备注', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 12, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (209, 16, 'driver_id', '司机id', 'int(11)', 'Long', 'driverId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-13 09:30:43', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (210, 16, 'driver_name', '司机名称', 'varchar(255)', 'String', 'driverName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (211, 16, 'driver_phone', '司机手机号', 'varchar(255)', 'String', 'driverPhone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (212, 16, 'driver_status', '司机状态', 'varchar(255)', 'String', 'driverStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 4, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (213, 16, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (214, 16, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 6, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (215, 16, 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (216, 16, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (217, 16, 'remark', '备注', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 9, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (218, 17, 'driver_scheduling_id', '司机排班id', 'int(11)', 'Long', 'driverSchedulingId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (219, 17, 'driver_id', '司机id', 'int(11)', 'Long', 'driverId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (220, 17, 'travel_datetime', '行程日期', 'datetime', 'Date', 'travelDatetime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 3, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (221, 17, 'odd_numbers', '单号', 'varchar(0)', 'String', 'oddNumbers', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (222, 17, 'destination', '目的地', 'varchar(255)', 'String', 'destination', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (223, 17, 'status', '状态', 'varchar(255)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 6, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (224, 17, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-03-13 09:30:44', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (225, 17, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (226, 17, 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (227, 17, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (228, 17, 'car_id', '汽车id', 'int(11)', 'Long', 'carId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 11, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (229, 17, 'remark', '备注', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 12, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (230, 18, 'reviews_id', '评价id', 'int(11)', 'Long', 'reviewsId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (231, 18, 'applicant_id', '申请人id', 'int(11)', 'Long', 'applicantId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (232, 18, 'applicant_name', '申请人姓名', 'varchar(255)', 'String', 'applicantName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (233, 18, 'department_id', '申请人部门id', 'varchar(50)', 'String', 'departmentId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 4, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (234, 18, 'department_name', '申请人部门名称', 'varchar(255)', 'String', 'departmentName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 5, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (235, 18, 'odd_numbers', '单号', 'varchar(255)', 'String', 'oddNumbers', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (236, 18, 'reviews_contents', '评价内容', 'text', 'String', 'reviewsContents', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 7, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (237, 18, 'reviews_leavel', '评价等级', 'varchar(255)', 'String', 'reviewsLeavel', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (238, 18, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (239, 18, 'create_datetime', '创建时间', 'datetime', 'Date', 'createDatetime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 10, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (240, 18, 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (241, 18, 'update_datetime', '更新时间', 'datetime', 'Date', 'updateDatetime', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'datetime', '', 12, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (242, 18, 'remark', '备注', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 13, 'admin', '2026-03-13 09:30:45', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (243, 19, 'driver_id', '司机id', 'int(11)', 'Long', 'driverId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-16 14:15:21', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (244, 19, 'driver_name', '司机名称', 'varchar(255)', 'String', 'driverName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2026-03-16 14:15:21', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (245, 19, 'driver_phone', '司机手机号', 'varchar(255)', 'String', 'driverPhone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-03-16 14:15:21', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (246, 19, 'driver_status', '司机状态', 'varchar(255)', 'String', 'driverStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 4, 'admin', '2026-03-16 14:15:21', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (247, 19, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2026-03-16 14:15:21', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (248, 19, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 6, 'admin', '2026-03-16 14:15:21', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (249, 19, 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-03-16 14:15:21', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (250, 19, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-03-16 14:15:22', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (251, 19, 'remark', '备注', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 9, 'admin', '2026-03-16 14:15:22', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (252, 20, 'driver_id', '司机id', 'int(11)', 'Long', 'driverId', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-17 10:06:07', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (253, 20, 'driver_name', '司机名称', 'varchar(255)', 'String', 'driverName', '0', '0', '1', '1', '1', '1', '1', 'LIKE', 'input', '', 2, 'admin', '2026-03-17 10:06:07', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (254, 20, 'driver_phone', '司机手机号', 'varchar(255)', 'String', 'driverPhone', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-03-17 10:06:07', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (255, 20, 'driver_status', '司机状态', 'varchar(255)', 'String', 'driverStatus', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 4, 'admin', '2026-03-17 10:06:07', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (256, 20, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2026-03-17 10:06:07', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (257, 20, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 6, 'admin', '2026-03-17 10:06:08', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (258, 20, 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-03-17 10:06:08', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (259, 20, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-03-17 10:06:08', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (260, 20, 'remark', '备注', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 9, 'admin', '2026-03-17 10:06:08', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (261, 21, 'operation_id', '操作记录表', 'int(11)', 'Long', 'operationId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (262, 21, 'car_id', '汽车id', 'int(11)', 'Long', 'carId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (263, 21, 'application_id', '公车申请id', 'int(11)', 'Long', 'applicationId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 3, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (264, 21, 'remark', '备注', 'varchar(255)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'input', '', 4, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (265, 21, 'create_by', '创建人', 'varchar(255)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 5, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (266, 21, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 6, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (267, 21, 'update_by', '修改人', 'varchar(255)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 7, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (268, 21, 'update_time', '修改时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 8, 'admin', '2026-03-17 10:06:40', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (269, 22, 'feed_back_id', '意见反馈id', 'int(11)', 'Long', 'feedBackId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (270, 22, 'applicant_id', '申请人id', 'int(11)', 'Long', 'applicantId', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 2, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (271, 22, 'applicant_name', '申请人姓名', 'varchar(255)', 'String', 'applicantName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 3, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (272, 22, 'driver_name', '司机名称', 'varchar(50)', 'String', 'driverName', '0', '0', '0', '1', '1', '1', '1', 'LIKE', 'input', '', 4, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (273, 22, 'car_plate_number', '车牌号', 'varchar(255)', 'String', 'carPlateNumber', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (274, 22, 'car_brand', '品牌', 'varchar(255)', 'String', 'carBrand', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (275, 22, 'feed_back_contents', '意见反馈内容', 'text', 'String', 'feedBackContents', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'textarea', '', 7, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (276, 22, 'score', '评合评分', 'varchar(255)', 'String', 'score', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 8, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (277, 22, 'create_by', '创建人', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (278, 22, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (279, 22, 'update_by', '更新人', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (280, 22, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (281, 22, 'remark', '备注', 'text', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 13, 'admin', '2026-03-17 11:15:00', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (282, 23, 'job_id', '任务ID', 'bigint(20)', 'Long', 'jobId', '1', '1', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 1, 'admin', '2026-06-04 14:07:58', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (283, 23, 'job_name', '任务名称', 'varchar(64)', 'String', 'jobName', '1', '0', '0', '1', NULL, NULL, NULL, 'LIKE', 'input', '', 2, 'admin', '2026-06-04 14:07:58', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (284, 23, 'job_group', '任务组名', 'varchar(64)', 'String', 'jobGroup', '1', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 3, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (285, 23, 'invoke_target', '调用目标字符串', 'varchar(500)', 'String', 'invokeTarget', '0', '0', '1', '1', '1', '1', '1', 'EQ', 'textarea', '', 4, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (286, 23, 'cron_expression', 'cron执行表达式', 'varchar(255)', 'String', 'cronExpression', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 5, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (287, 23, 'misfire_policy', '计划执行错误策略（1立即执行 2执行一次 3放弃执行）', 'varchar(20)', 'String', 'misfirePolicy', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 6, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (288, 23, 'concurrent', '是否并发执行（0允许 1禁止）', 'char(1)', 'String', 'concurrent', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'input', '', 7, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (289, 23, 'status', '状态（0正常 1暂停）', 'char(1)', 'String', 'status', '0', '0', '0', '1', '1', '1', '1', 'EQ', 'radio', '', 8, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (290, 23, 'create_by', '创建者', 'varchar(64)', 'String', 'createBy', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'input', '', 9, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (291, 23, 'create_time', '创建时间', 'datetime', 'Date', 'createTime', '0', '0', '0', '1', NULL, NULL, NULL, 'EQ', 'datetime', '', 10, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (292, 23, 'update_by', '更新者', 'varchar(64)', 'String', 'updateBy', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'input', '', 11, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (293, 23, 'update_time', '更新时间', 'datetime', 'Date', 'updateTime', '0', '0', '0', '1', '1', NULL, NULL, 'EQ', 'datetime', '', 12, 'admin', '2026-06-04 14:07:59', '', NULL);
INSERT INTO `gen_table_column` (`column_id`, `table_id`, `column_name`, `column_comment`, `column_type`, `java_type`, `java_field`, `is_pk`, `is_increment`, `is_required`, `is_insert`, `is_edit`, `is_list`, `is_query`, `query_type`, `html_type`, `dict_type`, `sort`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (294, 23, 'remark', '备注信息', 'varchar(500)', 'String', 'remark', '0', '0', '0', '1', '1', '1', NULL, 'EQ', 'textarea', '', 13, 'admin', '2026-06-04 14:07:59', '', NULL);
COMMIT;

-- ----------------------------
-- Table structure for provinces
-- ----------------------------
DROP TABLE IF EXISTS `provinces`;
CREATE TABLE `provinces` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `type` int(11) DEFAULT NULL COMMENT '行政区编码',
  `ext_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '行政区编码',
  `ext_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '行政区名称',
  `parent_id` int(11) DEFAULT NULL COMMENT '父级id',
  `pinyin` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '行政区名称拼音',
  `pinyin_prefix` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '行政区名称拼音',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '省级行政区名称',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '行政区名称简称',
  PRIMARY KEY (`id`),
  KEY `id` (`id`),
  KEY `parent_id` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=659011001 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='省级行政区表';

-- ----------------------------
-- Records of provinces
-- ----------------------------
BEGIN;
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1, 0, '000000000000', '中国', 0, 'zhong guo', 'q', NULL, '中国');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (11, 0, '110000000000', '北京市', 1, 'bei jing', 'b', NULL, '北京');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (12, 0, '120000000000', '天津市', 1, 'tian jin', 't', NULL, '天津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (13, 0, '130000000000', '河北省', 1, 'he bei', 'h', NULL, '河北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (14, 0, '140000000000', '山西省', 1, 'shan xi', 's', NULL, '山西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (15, 0, '150000000000', '内蒙古自治区', 1, 'nei meng gu', 'n', NULL, '内蒙古');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (21, 0, '210000000000', '辽宁省', 1, 'liao ning', 'l', NULL, '辽宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (22, 0, '220000000000', '吉林省', 1, 'ji lin', 'j', NULL, '吉林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (23, 0, '230000000000', '黑龙江省', 1, 'hei long jiang', 'h', NULL, '黑龙江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (31, 0, '310000000000', '上海市', 1, 'shang hai', 's', NULL, '上海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (32, 0, '320000000000', '江苏省', 1, 'jiang su', 'j', NULL, '江苏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (33, 0, '330000000000', '浙江省', 1, 'zhe jiang', 'z', NULL, '浙江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (34, 0, '340000000000', '安徽省', 1, 'an hui', 'a', NULL, '安徽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (35, 0, '350000000000', '福建省', 1, 'fu jian', 'f', NULL, '福建');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (36, 0, '360000000000', '江西省', 1, 'jiang xi', 'j', NULL, '江西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (37, 0, '370000000000', '山东省', 1, 'shan dong', 's', NULL, '山东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (41, 0, '410000000000', '河南省', 1, 'he nan', 'h', NULL, '河南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (42, 0, '420000000000', '湖北省', 1, 'hu bei', 'h', NULL, '湖北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (43, 0, '430000000000', '湖南省', 1, 'hu nan', 'h', NULL, '湖南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (44, 0, '440000000000', '广东省', 1, 'guang dong', 'g', NULL, '广东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (45, 0, '450000000000', '广西壮族自治区', 1, 'guang xi', 'g', NULL, '广西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (46, 0, '460000000000', '海南省', 1, 'hai nan', 'h', NULL, '海南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (50, 0, '500000000000', '重庆市', 1, 'chong qing', 'c', NULL, '重庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (51, 0, '510000000000', '四川省', 1, 'si chuan', 's', NULL, '四川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (52, 0, '520000000000', '贵州省', 1, 'gui zhou', 'g', NULL, '贵州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (53, 0, '530000000000', '云南省', 1, 'yun nan', 'y', NULL, '云南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (54, 0, '540000000000', '西藏自治区', 1, 'xi zang', 'x', NULL, '西藏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (61, 0, '610000000000', '陕西省', 1, 'shan xi', 's', NULL, '陕西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (62, 0, '620000000000', '甘肃省', 1, 'gan su', 'g', NULL, '甘肃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (63, 0, '630000000000', '青海省', 1, 'qing hai', 'q', NULL, '青海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (64, 0, '640000000000', '宁夏回族自治区', 1, 'ning xia', 'n', NULL, '宁夏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (65, 0, '650000000000', '新疆维吾尔自治区', 1, 'xin jiang', 'x', NULL, '新疆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (71, 0, '710000000000', '台湾省', 1, 'tai wan', '~3', NULL, '台湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (81, 0, '810000000000', '香港特别行政区', 1, 'xiang gang', '~1', NULL, '香港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (82, 0, '820000000000', '澳门特别行政区', 1, 'ao men', '~2', NULL, '澳门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (91, 0, '0', '国外', 0, 'guo wai', '~4', NULL, '国外');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1101, 1, '110100000000', '北京市', 11, 'bei jing', 'b', NULL, '北京');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1201, 1, '120100000000', '天津市', 12, 'tian jin', 't', NULL, '天津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1301, 1, '130100000000', '石家庄市', 13, 'shi jia zhuang', 's', NULL, '石家庄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1302, 1, '130200000000', '唐山市', 13, 'tang shan', 't', NULL, '唐山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1303, 1, '130300000000', '秦皇岛市', 13, 'qin huang dao', 'q', NULL, '秦皇岛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1304, 1, '130400000000', '邯郸市', 13, 'han dan', 'h', NULL, '邯郸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1305, 1, '130500000000', '邢台市', 13, 'xing tai', 'x', NULL, '邢台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1306, 1, '130600000000', '保定市', 13, 'bao ding', 'b', NULL, '保定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1307, 1, '130700000000', '张家口市', 13, 'zhang jia kou', 'z', NULL, '张家口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1308, 1, '130800000000', '承德市', 13, 'cheng de', 'c', NULL, '承德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1309, 1, '130900000000', '沧州市', 13, 'cang zhou', 'c', NULL, '沧州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1310, 1, '131000000000', '廊坊市', 13, 'lang fang', 'l', NULL, '廊坊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1311, 1, '131100000000', '衡水市', 13, 'heng shui', 'h', NULL, '衡水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1401, 1, '140100000000', '太原市', 14, 'tai yuan', 't', NULL, '太原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1402, 1, '140200000000', '大同市', 14, 'da tong', 'd', NULL, '大同');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1403, 1, '140300000000', '阳泉市', 14, 'yang quan', 'y', NULL, '阳泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1404, 1, '140400000000', '长治市', 14, 'chang zhi', 'c', NULL, '长治');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1405, 1, '140500000000', '晋城市', 14, 'jin cheng', 'j', NULL, '晋城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1406, 1, '140600000000', '朔州市', 14, 'shuo zhou', 's', NULL, '朔州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1407, 1, '140700000000', '晋中市', 14, 'jin zhong', 'j', NULL, '晋中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1408, 1, '140800000000', '运城市', 14, 'yun cheng', 'y', NULL, '运城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1409, 1, '140900000000', '忻州市', 14, 'xin zhou', 'x', NULL, '忻州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1410, 1, '141000000000', '临汾市', 14, 'lin fen', 'l', NULL, '临汾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1411, 1, '141100000000', '吕梁市', 14, 'lv liang', 'l', NULL, '吕梁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1501, 1, '150100000000', '呼和浩特市', 15, 'hu he hao te', 'h', NULL, '呼和浩特');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1502, 1, '150200000000', '包头市', 15, 'bao tou', 'b', NULL, '包头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1503, 1, '150300000000', '乌海市', 15, 'wu hai', 'w', NULL, '乌海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1504, 1, '150400000000', '赤峰市', 15, 'chi feng', 'c', NULL, '赤峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1505, 1, '150500000000', '通辽市', 15, 'tong liao', 't', NULL, '通辽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1506, 1, '150600000000', '鄂尔多斯市', 15, 'e er duo si', 'e', NULL, '鄂尔多斯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1507, 1, '150700000000', '呼伦贝尔市', 15, 'hu lun bei er', 'h', NULL, '呼伦贝尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1508, 1, '150800000000', '巴彦淖尔市', 15, 'ba yan nao er', 'b', NULL, '巴彦淖尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1509, 1, '150900000000', '乌兰察布市', 15, 'wu lan cha bu', 'w', NULL, '乌兰察布');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1522, 1, '152200000000', '兴安盟', 15, 'xing an', 'x', NULL, '兴安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1525, 1, '152500000000', '锡林郭勒盟', 15, 'xi lin guo le', 'x', NULL, '锡林郭勒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (1529, 1, '152900000000', '阿拉善盟', 15, 'a la shan', 'a', NULL, '阿拉善');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2101, 1, '210100000000', '沈阳市', 21, 'shen yang', 's', NULL, '沈阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2102, 1, '210200000000', '大连市', 21, 'da lian', 'd', NULL, '大连');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2103, 1, '210300000000', '鞍山市', 21, 'an shan', 'a', NULL, '鞍山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2104, 1, '210400000000', '抚顺市', 21, 'fu shun', 'f', NULL, '抚顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2105, 1, '210500000000', '本溪市', 21, 'ben xi', 'b', NULL, '本溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2106, 1, '210600000000', '丹东市', 21, 'dan dong', 'd', NULL, '丹东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2107, 1, '210700000000', '锦州市', 21, 'jin zhou', 'j', NULL, '锦州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2108, 1, '210800000000', '营口市', 21, 'ying kou', 'y', NULL, '营口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2109, 1, '210900000000', '阜新市', 21, 'fu xin', 'f', NULL, '阜新');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2110, 1, '211000000000', '辽阳市', 21, 'liao yang', 'l', NULL, '辽阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2111, 1, '211100000000', '盘锦市', 21, 'pan jin', 'p', NULL, '盘锦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2112, 1, '211200000000', '铁岭市', 21, 'tie ling', 't', NULL, '铁岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2113, 1, '211300000000', '朝阳市', 21, 'chao yang', 'c', NULL, '朝阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2114, 1, '211400000000', '葫芦岛市', 21, 'hu lu dao', 'h', NULL, '葫芦岛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2201, 1, '220100000000', '长春市', 22, 'chang chun', 'c', NULL, '长春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2202, 1, '220200000000', '吉林市', 22, 'ji lin shi', 'j', NULL, '吉林市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2203, 1, '220300000000', '四平市', 22, 'si ping', 's', NULL, '四平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2204, 1, '220400000000', '辽源市', 22, 'liao yuan', 'l', NULL, '辽源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2205, 1, '220500000000', '通化市', 22, 'tong hua', 't', NULL, '通化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2206, 1, '220600000000', '白山市', 22, 'bai shan', 'b', NULL, '白山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2207, 1, '220700000000', '松原市', 22, 'song yuan', 's', NULL, '松原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2208, 1, '220800000000', '白城市', 22, 'bai cheng', 'b', NULL, '白城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2224, 1, '222400000000', '延边朝鲜族自治州', 22, 'yan bian', 'y', NULL, '延边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2301, 1, '230100000000', '哈尔滨市', 23, 'ha er bin', 'h', NULL, '哈尔滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2302, 1, '230200000000', '齐齐哈尔市', 23, 'qi qi ha er', 'q', NULL, '齐齐哈尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2303, 1, '230300000000', '鸡西市', 23, 'ji xi', 'j', NULL, '鸡西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2304, 1, '230400000000', '鹤岗市', 23, 'he gang', 'h', NULL, '鹤岗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2305, 1, '230500000000', '双鸭山市', 23, 'shuang ya shan', 's', NULL, '双鸭山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2306, 1, '230600000000', '大庆市', 23, 'da qing', 'd', NULL, '大庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2307, 1, '230700000000', '伊春市', 23, 'yi chun', 'y', NULL, '伊春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2308, 1, '230800000000', '佳木斯市', 23, 'jia mu si', 'j', NULL, '佳木斯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2309, 1, '230900000000', '七台河市', 23, 'qi tai he', 'q', NULL, '七台河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2310, 1, '231000000000', '牡丹江市', 23, 'mu dan jiang', 'm', NULL, '牡丹江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2311, 1, '231100000000', '黑河市', 23, 'hei he', 'h', NULL, '黑河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2312, 1, '231200000000', '绥化市', 23, 'sui hua', 's', NULL, '绥化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (2327, 1, '232700000000', '大兴安岭地区', 23, 'da xing an ling', 'd', NULL, '大兴安岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3101, 1, '310100000000', '上海市', 31, 'shang hai', 's', NULL, '上海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3201, 1, '320100000000', '南京市', 32, 'nan jing', 'n', NULL, '南京');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3202, 1, '320200000000', '无锡市', 32, 'wu xi', 'w', NULL, '无锡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3203, 1, '320300000000', '徐州市', 32, 'xu zhou', 'x', NULL, '徐州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3204, 1, '320400000000', '常州市', 32, 'chang zhou', 'c', NULL, '常州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3205, 1, '320500000000', '苏州市', 32, 'su zhou', 's', NULL, '苏州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3206, 1, '320600000000', '南通市', 32, 'nan tong', 'n', NULL, '南通');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3207, 1, '320700000000', '连云港市', 32, 'lian yun gang', 'l', NULL, '连云港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3208, 1, '320800000000', '淮安市', 32, 'huai an', 'h', NULL, '淮安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3209, 1, '320900000000', '盐城市', 32, 'yan cheng', 'y', NULL, '盐城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3210, 1, '321000000000', '扬州市', 32, 'yang zhou', 'y', NULL, '扬州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3211, 1, '321100000000', '镇江市', 32, 'zhen jiang', 'z', NULL, '镇江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3212, 1, '321200000000', '泰州市', 32, 'tai zhou', 't', NULL, '泰州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3213, 1, '321300000000', '宿迁市', 32, 'su qian', 's', NULL, '宿迁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3301, 1, '330100000000', '杭州市', 33, 'hang zhou', 'h', NULL, '杭州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3302, 1, '330200000000', '宁波市', 33, 'ning bo', 'n', NULL, '宁波');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3303, 1, '330300000000', '温州市', 33, 'wen zhou', 'w', NULL, '温州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3304, 1, '330400000000', '嘉兴市', 33, 'jia xing', 'j', NULL, '嘉兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3305, 1, '330500000000', '湖州市', 33, 'hu zhou', 'h', NULL, '湖州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3306, 1, '330600000000', '绍兴市', 33, 'shao xing', 's', NULL, '绍兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3307, 1, '330700000000', '金华市', 33, 'jin hua', 'j', NULL, '金华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3308, 1, '330800000000', '衢州市', 33, 'qu zhou', 'q', NULL, '衢州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3309, 1, '330900000000', '舟山市', 33, 'zhou shan', 'z', NULL, '舟山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3310, 1, '331000000000', '台州市', 33, 'tai zhou', 't', NULL, '台州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3311, 1, '331100000000', '丽水市', 33, 'li shui', 'l', NULL, '丽水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3401, 1, '340100000000', '合肥市', 34, 'he fei', 'h', NULL, '合肥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3402, 1, '340200000000', '芜湖市', 34, 'wu hu', 'w', NULL, '芜湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3403, 1, '340300000000', '蚌埠市', 34, 'beng bu', 'b', NULL, '蚌埠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3404, 1, '340400000000', '淮南市', 34, 'huai nan', 'h', NULL, '淮南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3405, 1, '340500000000', '马鞍山市', 34, 'ma an shan', 'm', NULL, '马鞍山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3406, 1, '340600000000', '淮北市', 34, 'huai bei', 'h', NULL, '淮北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3407, 1, '340700000000', '铜陵市', 34, 'tong ling', 't', NULL, '铜陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3408, 1, '340800000000', '安庆市', 34, 'an qing', 'a', NULL, '安庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3410, 1, '341000000000', '黄山市', 34, 'huang shan', 'h', NULL, '黄山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3411, 1, '341100000000', '滁州市', 34, 'chu zhou', 'c', NULL, '滁州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3412, 1, '341200000000', '阜阳市', 34, 'fu yang', 'f', NULL, '阜阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3413, 1, '341300000000', '宿州市', 34, 'su zhou', 's', NULL, '宿州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3415, 1, '341500000000', '六安市', 34, 'lu an', 'l', NULL, '六安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3416, 1, '341600000000', '亳州市', 34, 'bo zhou', 'b', NULL, '亳州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3417, 1, '341700000000', '池州市', 34, 'chi zhou', 'c', NULL, '池州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3418, 1, '341800000000', '宣城市', 34, 'xuan cheng', 'x', NULL, '宣城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3501, 1, '350100000000', '福州市', 35, 'fu zhou', 'f', NULL, '福州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3502, 1, '350200000000', '厦门市', 35, 'xia men', 'x', NULL, '厦门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3503, 1, '350300000000', '莆田市', 35, 'pu tian', 'p', NULL, '莆田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3504, 1, '350400000000', '三明市', 35, 'san ming', 's', NULL, '三明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3505, 1, '350500000000', '泉州市', 35, 'quan zhou', 'q', NULL, '泉州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3506, 1, '350600000000', '漳州市', 35, 'zhang zhou', 'z', NULL, '漳州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3507, 1, '350700000000', '南平市', 35, 'nan ping', 'n', NULL, '南平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3508, 1, '350800000000', '龙岩市', 35, 'long yan', 'l', NULL, '龙岩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3509, 1, '350900000000', '宁德市', 35, 'ning de', 'n', NULL, '宁德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3601, 1, '360100000000', '南昌市', 36, 'nan chang', 'n', NULL, '南昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3602, 1, '360200000000', '景德镇市', 36, 'jing de zhen', 'j', NULL, '景德镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3603, 1, '360300000000', '萍乡市', 36, 'ping xiang', 'p', NULL, '萍乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3604, 1, '360400000000', '九江市', 36, 'jiu jiang', 'j', NULL, '九江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3605, 1, '360500000000', '新余市', 36, 'xin yu', 'x', NULL, '新余');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3606, 1, '360600000000', '鹰潭市', 36, 'ying tan', 'y', NULL, '鹰潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3607, 1, '360700000000', '赣州市', 36, 'gan zhou', 'g', NULL, '赣州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3608, 1, '360800000000', '吉安市', 36, 'ji an', 'j', NULL, '吉安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3609, 1, '360900000000', '宜春市', 36, 'yi chun', 'y', NULL, '宜春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3610, 1, '361000000000', '抚州市', 36, 'fu zhou', 'f', NULL, '抚州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3611, 1, '361100000000', '上饶市', 36, 'shang rao', 's', NULL, '上饶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3701, 1, '370100000000', '济南市', 37, 'ji nan', 'j', NULL, '济南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3702, 1, '370200000000', '青岛市', 37, 'qing dao', 'q', NULL, '青岛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3703, 1, '370300000000', '淄博市', 37, 'zi bo', 'z', NULL, '淄博');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3704, 1, '370400000000', '枣庄市', 37, 'zao zhuang', 'z', NULL, '枣庄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3705, 1, '370500000000', '东营市', 37, 'dong ying', 'd', NULL, '东营');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3706, 1, '370600000000', '烟台市', 37, 'yan tai', 'y', NULL, '烟台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3707, 1, '370700000000', '潍坊市', 37, 'wei fang', 'w', NULL, '潍坊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3708, 1, '370800000000', '济宁市', 37, 'ji ning', 'j', NULL, '济宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3709, 1, '370900000000', '泰安市', 37, 'tai an', 't', NULL, '泰安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3710, 1, '371000000000', '威海市', 37, 'wei hai', 'w', NULL, '威海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3711, 1, '371100000000', '日照市', 37, 'ri zhao', 'r', NULL, '日照');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3713, 1, '371300000000', '临沂市', 37, 'lin yi', 'l', NULL, '临沂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3714, 1, '371400000000', '德州市', 37, 'de zhou', 'd', NULL, '德州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3715, 1, '371500000000', '聊城市', 37, 'liao cheng', 'l', NULL, '聊城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3716, 1, '371600000000', '滨州市', 37, 'bin zhou', 'b', NULL, '滨州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (3717, 1, '371700000000', '菏泽市', 37, 'he ze', 'h', NULL, '菏泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4101, 1, '410100000000', '郑州市', 41, 'zheng zhou', 'z', NULL, '郑州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4102, 1, '410200000000', '开封市', 41, 'kai feng', 'k', NULL, '开封');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4103, 1, '410300000000', '洛阳市', 41, 'luo yang', 'l', NULL, '洛阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4104, 1, '410400000000', '平顶山市', 41, 'ping ding shan', 'p', NULL, '平顶山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4105, 1, '410500000000', '安阳市', 41, 'an yang', 'a', NULL, '安阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4106, 1, '410600000000', '鹤壁市', 41, 'he bi', 'h', NULL, '鹤壁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4107, 1, '410700000000', '新乡市', 41, 'xin xiang', 'x', NULL, '新乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4108, 1, '410800000000', '焦作市', 41, 'jiao zuo', 'j', NULL, '焦作');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4109, 1, '410900000000', '濮阳市', 41, 'pu yang', 'p', NULL, '濮阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4110, 1, '411000000000', '许昌市', 41, 'xu chang', 'x', NULL, '许昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4111, 1, '411100000000', '漯河市', 41, 'luo he', 'l', NULL, '漯河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4112, 1, '411200000000', '三门峡市', 41, 'san men xia', 's', NULL, '三门峡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4113, 1, '411300000000', '南阳市', 41, 'nan yang', 'n', NULL, '南阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4114, 1, '411400000000', '商丘市', 41, 'shang qiu', 's', NULL, '商丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4115, 1, '411500000000', '信阳市', 41, 'xin yang', 'x', NULL, '信阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4116, 1, '411600000000', '周口市', 41, 'zhou kou', 'z', NULL, '周口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4117, 1, '411700000000', '驻马店市', 41, 'zhu ma dian', 'z', NULL, '驻马店');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4201, 1, '420100000000', '武汉市', 42, 'wu han', 'w', NULL, '武汉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4202, 1, '420200000000', '黄石市', 42, 'huang shi', 'h', NULL, '黄石');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4203, 1, '420300000000', '十堰市', 42, 'shi yan', 's', NULL, '十堰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4205, 1, '420500000000', '宜昌市', 42, 'yi chang', 'y', NULL, '宜昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4206, 1, '420600000000', '襄阳市', 42, 'xiang yang', 'x', NULL, '襄阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4207, 1, '420700000000', '鄂州市', 42, 'e zhou', 'e', NULL, '鄂州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4208, 1, '420800000000', '荆门市', 42, 'jing men', 'j', NULL, '荆门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4209, 1, '420900000000', '孝感市', 42, 'xiao gan', 'x', NULL, '孝感');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4210, 1, '421000000000', '荆州市', 42, 'jing zhou', 'j', NULL, '荆州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4211, 1, '421100000000', '黄冈市', 42, 'huang gang', 'h', NULL, '黄冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4212, 1, '421200000000', '咸宁市', 42, 'xian ning', 'x', NULL, '咸宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4213, 1, '421300000000', '随州市', 42, 'sui zhou', 's', NULL, '随州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4228, 1, '422800000000', '恩施土家族苗族自治州', 42, 'en shi', 'e', NULL, '恩施');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4301, 1, '430100000000', '长沙市', 43, 'chang sha', 'c', NULL, '长沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4302, 1, '430200000000', '株洲市', 43, 'zhu zhou', 'z', NULL, '株洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4303, 1, '430300000000', '湘潭市', 43, 'xiang tan', 'x', NULL, '湘潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4304, 1, '430400000000', '衡阳市', 43, 'heng yang', 'h', NULL, '衡阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4305, 1, '430500000000', '邵阳市', 43, 'shao yang', 's', NULL, '邵阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4306, 1, '430600000000', '岳阳市', 43, 'yue yang', 'y', NULL, '岳阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4307, 1, '430700000000', '常德市', 43, 'chang de', 'c', NULL, '常德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4308, 1, '430800000000', '张家界市', 43, 'zhang jia jie', 'z', NULL, '张家界');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4309, 1, '430900000000', '益阳市', 43, 'yi yang', 'y', NULL, '益阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4310, 1, '431000000000', '郴州市', 43, 'chen zhou', 'c', NULL, '郴州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4311, 1, '431100000000', '永州市', 43, 'yong zhou', 'y', NULL, '永州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4312, 1, '431200000000', '怀化市', 43, 'huai hua', 'h', NULL, '怀化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4313, 1, '431300000000', '娄底市', 43, 'lou di', 'l', NULL, '娄底');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4331, 1, '433100000000', '湘西土家族苗族自治州', 43, 'xiang xi', 'x', NULL, '湘西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4401, 1, '440100000000', '广州市', 44, 'guang zhou', 'g', NULL, '广州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4402, 1, '440200000000', '韶关市', 44, 'shao guan', 's', NULL, '韶关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4403, 1, '440300000000', '深圳市', 44, 'shen zhen', 's', NULL, '深圳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4404, 1, '440400000000', '珠海市', 44, 'zhu hai', 'z', NULL, '珠海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4405, 1, '440500000000', '汕头市', 44, 'shan tou', 's', NULL, '汕头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4406, 1, '440600000000', '佛山市', 44, 'fo shan', 'f', NULL, '佛山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4407, 1, '440700000000', '江门市', 44, 'jiang men', 'j', NULL, '江门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4408, 1, '440800000000', '湛江市', 44, 'zhan jiang', 'z', NULL, '湛江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4409, 1, '440900000000', '茂名市', 44, 'mao ming', 'm', NULL, '茂名');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4412, 1, '441200000000', '肇庆市', 44, 'zhao qing', 'z', NULL, '肇庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4413, 1, '441300000000', '惠州市', 44, 'hui zhou', 'h', NULL, '惠州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4414, 1, '441400000000', '梅州市', 44, 'mei zhou', 'm', NULL, '梅州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4415, 1, '441500000000', '汕尾市', 44, 'shan wei', 's', NULL, '汕尾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4416, 1, '441600000000', '河源市', 44, 'he yuan', 'h', NULL, '河源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4417, 1, '441700000000', '阳江市', 44, 'yang jiang', 'y', NULL, '阳江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4418, 1, '441800000000', '清远市', 44, 'qing yuan', 'q', NULL, '清远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4419, 1, '441900000000', '东莞市', 44, 'dong guan', 'd', NULL, '东莞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4420, 1, '442000000000', '中山市', 44, 'zhong shan', 'z', NULL, '中山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4451, 1, '445100000000', '潮州市', 44, 'chao zhou', 'c', NULL, '潮州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4452, 1, '445200000000', '揭阳市', 44, 'jie yang', 'j', NULL, '揭阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4453, 1, '445300000000', '云浮市', 44, 'yun fu', 'y', NULL, '云浮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4501, 1, '450100000000', '南宁市', 45, 'nan ning', 'n', NULL, '南宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4502, 1, '450200000000', '柳州市', 45, 'liu zhou', 'l', NULL, '柳州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4503, 1, '450300000000', '桂林市', 45, 'gui lin', 'g', NULL, '桂林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4504, 1, '450400000000', '梧州市', 45, 'wu zhou', 'w', NULL, '梧州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4505, 1, '450500000000', '北海市', 45, 'bei hai', 'b', NULL, '北海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4506, 1, '450600000000', '防城港市', 45, 'fang cheng gang', 'f', NULL, '防城港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4507, 1, '450700000000', '钦州市', 45, 'qin zhou', 'q', NULL, '钦州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4508, 1, '450800000000', '贵港市', 45, 'gui gang', 'g', NULL, '贵港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4509, 1, '450900000000', '玉林市', 45, 'yu lin', 'y', NULL, '玉林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4510, 1, '451000000000', '百色市', 45, 'bai se', 'b', NULL, '百色');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4511, 1, '451100000000', '贺州市', 45, 'he zhou', 'h', NULL, '贺州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4512, 1, '451200000000', '河池市', 45, 'he chi', 'h', NULL, '河池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4513, 1, '451300000000', '来宾市', 45, 'lai bin', 'l', NULL, '来宾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4514, 1, '451400000000', '崇左市', 45, 'chong zuo', 'c', NULL, '崇左');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4601, 1, '460100000000', '海口市', 46, 'hai kou', 'h', NULL, '海口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4602, 1, '460200000000', '三亚市', 46, 'san ya', 's', NULL, '三亚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4603, 1, '460300000000', '三沙市', 46, 'san sha', 's', NULL, '三沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (4604, 1, '460400000000', '儋州市', 46, 'dan zhou', 'd', NULL, '儋州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5001, 1, '500100000000', '重庆城区', 50, 'chong qing cheng qu', 'c', NULL, '重庆城区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5002, 1, '500200000000', '重庆郊县', 50, 'chong qing jiao xian', 'c', NULL, '重庆郊县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5101, 1, '510100000000', '成都市', 51, 'cheng du', 'c', NULL, '成都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5103, 1, '510300000000', '自贡市', 51, 'zi gong', 'z', NULL, '自贡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5104, 1, '510400000000', '攀枝花市', 51, 'pan zhi hua', 'p', NULL, '攀枝花');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5105, 1, '510500000000', '泸州市', 51, 'lu zhou', 'l', NULL, '泸州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5106, 1, '510600000000', '德阳市', 51, 'de yang', 'd', NULL, '德阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5107, 1, '510700000000', '绵阳市', 51, 'mian yang', 'm', NULL, '绵阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5108, 1, '510800000000', '广元市', 51, 'guang yuan', 'g', NULL, '广元');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5109, 1, '510900000000', '遂宁市', 51, 'sui ning', 's', NULL, '遂宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5110, 1, '511000000000', '内江市', 51, 'nei jiang', 'n', NULL, '内江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5111, 1, '511100000000', '乐山市', 51, 'le shan', 'l', NULL, '乐山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5113, 1, '511300000000', '南充市', 51, 'nan chong', 'n', NULL, '南充');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5114, 1, '511400000000', '眉山市', 51, 'mei shan', 'm', NULL, '眉山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5115, 1, '511500000000', '宜宾市', 51, 'yi bin', 'y', NULL, '宜宾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5116, 1, '511600000000', '广安市', 51, 'guang an', 'g', NULL, '广安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5117, 1, '511700000000', '达州市', 51, 'da zhou', 'd', NULL, '达州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5118, 1, '511800000000', '雅安市', 51, 'ya an', 'y', NULL, '雅安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5119, 1, '511900000000', '巴中市', 51, 'ba zhong', 'b', NULL, '巴中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5120, 1, '512000000000', '资阳市', 51, 'zi yang', 'z', NULL, '资阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5132, 1, '513200000000', '阿坝藏族羌族自治州', 51, 'a ba', 'a', NULL, '阿坝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5133, 1, '513300000000', '甘孜藏族自治州', 51, 'gan zi', 'g', NULL, '甘孜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5134, 1, '513400000000', '凉山彝族自治州', 51, 'liang shan', 'l', NULL, '凉山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5201, 1, '520100000000', '贵阳市', 52, 'gui yang', 'g', NULL, '贵阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5202, 1, '520200000000', '六盘水市', 52, 'liu pan shui', 'l', NULL, '六盘水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5203, 1, '520300000000', '遵义市', 52, 'zun yi', 'z', NULL, '遵义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5204, 1, '520400000000', '安顺市', 52, 'an shun', 'a', NULL, '安顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5205, 1, '520500000000', '毕节市', 52, 'bi jie', 'b', NULL, '毕节');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5206, 1, '520600000000', '铜仁市', 52, 'tong ren', 't', NULL, '铜仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5223, 1, '522300000000', '黔西南布依族苗族自治州', 52, 'qian xi nan', 'q', NULL, '黔西南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5226, 1, '522600000000', '黔东南苗族侗族自治州', 52, 'qian dong nan', 'q', NULL, '黔东南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5227, 1, '522700000000', '黔南布依族苗族自治州', 52, 'qian nan', 'q', NULL, '黔南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5301, 1, '530100000000', '昆明市', 53, 'kun ming', 'k', NULL, '昆明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5303, 1, '530300000000', '曲靖市', 53, 'qu jing', 'q', NULL, '曲靖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5304, 1, '530400000000', '玉溪市', 53, 'yu xi', 'y', NULL, '玉溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5305, 1, '530500000000', '保山市', 53, 'bao shan', 'b', NULL, '保山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5306, 1, '530600000000', '昭通市', 53, 'zhao tong', 'z', NULL, '昭通');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5307, 1, '530700000000', '丽江市', 53, 'li jiang', 'l', NULL, '丽江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5308, 1, '530800000000', '普洱市', 53, 'pu er', 'p', NULL, '普洱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5309, 1, '530900000000', '临沧市', 53, 'lin cang', 'l', NULL, '临沧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5323, 1, '532300000000', '楚雄彝族自治州', 53, 'chu xiong', 'c', NULL, '楚雄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5325, 1, '532500000000', '红河哈尼族彝族自治州', 53, 'hong he', 'h', NULL, '红河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5326, 1, '532600000000', '文山壮族苗族自治州', 53, 'wen shan', 'w', NULL, '文山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5328, 1, '532800000000', '西双版纳傣族自治州', 53, 'xi shuang ban na', 'x', NULL, '西双版纳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5329, 1, '532900000000', '大理白族自治州', 53, 'da li', 'd', NULL, '大理');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5331, 1, '533100000000', '德宏傣族景颇族自治州', 53, 'de hong', 'd', NULL, '德宏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5333, 1, '533300000000', '怒江傈僳族自治州', 53, 'nu jiang', 'n', NULL, '怒江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5334, 1, '533400000000', '迪庆藏族自治州', 53, 'di qing', 'd', NULL, '迪庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5401, 1, '540100000000', '拉萨市', 54, 'la sa', 'l', NULL, '拉萨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5402, 1, '540200000000', '日喀则市', 54, 'ri ka ze', 'r', NULL, '日喀则');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5403, 1, '540300000000', '昌都市', 54, 'chang du', 'c', NULL, '昌都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5404, 1, '540400000000', '林芝市', 54, 'lin zhi', 'l', NULL, '林芝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5405, 1, '540500000000', '山南市', 54, 'shan nan', 's', NULL, '山南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5406, 1, '540600000000', '那曲市', 54, 'na qu', 'n', NULL, '那曲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (5425, 1, '542500000000', '阿里地区', 54, 'a li', 'a', NULL, '阿里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6101, 1, '610100000000', '西安市', 61, 'xi an', 'x', NULL, '西安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6102, 1, '610200000000', '铜川市', 61, 'tong chuan', 't', NULL, '铜川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6103, 1, '610300000000', '宝鸡市', 61, 'bao ji', 'b', NULL, '宝鸡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6104, 1, '610400000000', '咸阳市', 61, 'xian yang', 'x', NULL, '咸阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6105, 1, '610500000000', '渭南市', 61, 'wei nan', 'w', NULL, '渭南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6106, 1, '610600000000', '延安市', 61, 'yan an', 'y', NULL, '延安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6107, 1, '610700000000', '汉中市', 61, 'han zhong', 'h', NULL, '汉中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6108, 1, '610800000000', '榆林市', 61, 'yu lin', 'y', NULL, '榆林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6109, 1, '610900000000', '安康市', 61, 'an kang', 'a', NULL, '安康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6110, 1, '611000000000', '商洛市', 61, 'shang luo', 's', NULL, '商洛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6201, 1, '620100000000', '兰州市', 62, 'lan zhou', 'l', NULL, '兰州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6202, 1, '620200000000', '嘉峪关市', 62, 'jia yu guan', 'j', NULL, '嘉峪关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6203, 1, '620300000000', '金昌市', 62, 'jin chang', 'j', NULL, '金昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6204, 1, '620400000000', '白银市', 62, 'bai yin', 'b', NULL, '白银');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6205, 1, '620500000000', '天水市', 62, 'tian shui', 't', NULL, '天水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6206, 1, '620600000000', '武威市', 62, 'wu wei', 'w', NULL, '武威');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6207, 1, '620700000000', '张掖市', 62, 'zhang ye', 'z', NULL, '张掖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6208, 1, '620800000000', '平凉市', 62, 'ping liang', 'p', NULL, '平凉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6209, 1, '620900000000', '酒泉市', 62, 'jiu quan', 'j', NULL, '酒泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6210, 1, '621000000000', '庆阳市', 62, 'qing yang', 'q', NULL, '庆阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6211, 1, '621100000000', '定西市', 62, 'ding xi', 'd', NULL, '定西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6212, 1, '621200000000', '陇南市', 62, 'long nan', 'l', NULL, '陇南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6229, 1, '622900000000', '临夏回族自治州', 62, 'lin xia', 'l', NULL, '临夏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6230, 1, '623000000000', '甘南藏族自治州', 62, 'gan nan', 'g', NULL, '甘南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6301, 1, '630100000000', '西宁市', 63, 'xi ning', 'x', NULL, '西宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6302, 1, '630200000000', '海东市', 63, 'hai dong', 'h', NULL, '海东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6322, 1, '632200000000', '海北藏族自治州', 63, 'hai bei', 'h', NULL, '海北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6323, 1, '632300000000', '黄南藏族自治州', 63, 'huang nan', 'h', NULL, '黄南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6325, 1, '632500000000', '海南藏族自治州', 63, 'hai nan', 'h', NULL, '海南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6326, 1, '632600000000', '果洛藏族自治州', 63, 'guo luo', 'g', NULL, '果洛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6327, 1, '632700000000', '玉树藏族自治州', 63, 'yu shu', 'y', NULL, '玉树');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6328, 1, '632800000000', '海西蒙古族藏族自治州', 63, 'hai xi', 'h', NULL, '海西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6401, 1, '640100000000', '银川市', 64, 'yin chuan', 'y', NULL, '银川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6402, 1, '640200000000', '石嘴山市', 64, 'shi zui shan', 's', NULL, '石嘴山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6403, 1, '640300000000', '吴忠市', 64, 'wu zhong', 'w', NULL, '吴忠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6404, 1, '640400000000', '固原市', 64, 'gu yuan', 'g', NULL, '固原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6405, 1, '640500000000', '中卫市', 64, 'zhong wei', 'z', NULL, '中卫');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6501, 1, '650100000000', '乌鲁木齐市', 65, 'wu lu mu qi', 'w', NULL, '乌鲁木齐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6502, 1, '650200000000', '克拉玛依市', 65, 'ke la ma yi', 'k', NULL, '克拉玛依');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6504, 1, '650400000000', '吐鲁番市', 65, 'tu lu fan', 't', NULL, '吐鲁番');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6505, 1, '650500000000', '哈密市', 65, 'ha mi', 'h', NULL, '哈密');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6523, 1, '652300000000', '昌吉回族自治州', 65, 'chang ji', 'c', NULL, '昌吉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6527, 1, '652700000000', '博尔塔拉蒙古自治州', 65, 'bo er ta la', 'b', NULL, '博尔塔拉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6528, 1, '652800000000', '巴音郭楞蒙古自治州', 65, 'ba yin guo leng', 'b', NULL, '巴音郭楞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6529, 1, '652900000000', '阿克苏地区', 65, 'a ke su', 'a', NULL, '阿克苏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6530, 1, '653000000000', '克孜勒苏柯尔克孜自治州', 65, 'ke zi le su', 'k', NULL, '克孜勒苏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6531, 1, '653100000000', '喀什地区', 65, 'ka shi', 'k', NULL, '喀什');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6532, 1, '653200000000', '和田地区', 65, 'he tian', 'h', NULL, '和田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6540, 1, '654000000000', '伊犁哈萨克自治州', 65, 'yi li', 'y', NULL, '伊犁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6542, 1, '654200000000', '塔城地区', 65, 'ta cheng', 't', NULL, '塔城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (6543, 1, '654300000000', '阿勒泰地区', 65, 'a le tai', 'a', NULL, '阿勒泰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7101, 1, '710100000000', '台北市', 71, 'tai bei', 't', NULL, '台北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7102, 1, '710200000000', '高雄市', 71, 'gao xiong', 'g', NULL, '高雄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7103, 1, '710300000000', '台南市', 71, 'tai nan', 't', NULL, '台南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7104, 1, '710400000000', '台中市', 71, 'tai zhong', 't', NULL, '台中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7106, 1, '710600000000', '南投县', 71, 'nan tou', 'n', NULL, '南投');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7107, 1, '710700000000', '基隆市', 71, 'ji long', 'j', NULL, '基隆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7108, 1, '710800000000', '新竹市', 71, 'xin zhu shi', 'x', NULL, '新竹市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7109, 1, '710900000000', '嘉义市', 71, 'jia yi shi', 'j', NULL, '嘉义市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7111, 1, '711100000000', '新北市', 71, 'xin bei', 'x', NULL, '新北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7112, 1, '711200000000', '宜兰县', 71, 'yi lan', 'y', NULL, '宜兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7113, 1, '711300000000', '新竹县', 71, 'xin zhu xian', 'x', NULL, '新竹县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7114, 1, '711400000000', '桃园市', 71, 'tao yuan', 't', NULL, '桃园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7115, 1, '711500000000', '苗栗县', 71, 'miao li', 'm', NULL, '苗栗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7117, 1, '711700000000', '彰化县', 71, 'zhang hua', 'z', NULL, '彰化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7119, 1, '711900000000', '嘉义县', 71, 'jia yi xian', 'j', NULL, '嘉义县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7121, 1, '712100000000', '云林县', 71, 'yun lin', 'y', NULL, '云林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7124, 1, '712400000000', '屏东县', 71, 'ping dong', 'p', NULL, '屏东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7125, 1, '712500000000', '台东县', 71, 'tai dong', 't', NULL, '台东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7126, 1, '712600000000', '花莲县', 71, 'hua lian', 'h', NULL, '花莲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (7127, 1, '712700000000', '澎湖县', 71, 'peng hu', 'p', NULL, '澎湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (8100, 1, '810000000000', '香港特别行政区', 81, 'xiang gang', 'x', NULL, '香港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (8200, 1, '820000000000', '澳门特别行政区', 82, 'ao men', 'a', NULL, '澳门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (9100, 1, '0', '国外', 91, 'guo wai', 'g', NULL, '国外');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110101, 2, '110101000000', '东城区', 1101, 'dong cheng', 'd', NULL, '东城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110102, 2, '110102000000', '西城区', 1101, 'xi cheng', 'x', NULL, '西城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110105, 2, '110105000000', '朝阳区', 1101, 'chao yang', 'c', NULL, '朝阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110106, 2, '110106000000', '丰台区', 1101, 'feng tai', 'f', NULL, '丰台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110107, 2, '110107000000', '石景山区', 1101, 'shi jing shan', 's', NULL, '石景山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110108, 2, '110108000000', '海淀区', 1101, 'hai dian', 'h', NULL, '海淀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110109, 2, '110109000000', '门头沟区', 1101, 'men tou gou', 'm', NULL, '门头沟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110111, 2, '110111000000', '房山区', 1101, 'fang shan', 'f', NULL, '房山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110112, 2, '110112000000', '通州区', 1101, 'tong zhou', 't', NULL, '通州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110113, 2, '110113000000', '顺义区', 1101, 'shun yi', 's', NULL, '顺义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110114, 2, '110114000000', '昌平区', 1101, 'chang ping', 'c', NULL, '昌平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110115, 2, '110115000000', '大兴区', 1101, 'da xing', 'd', NULL, '大兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110116, 2, '110116000000', '怀柔区', 1101, 'huai rou', 'h', NULL, '怀柔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110117, 2, '110117000000', '平谷区', 1101, 'ping gu', 'p', NULL, '平谷');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110118, 2, '110118000000', '密云区', 1101, 'mi yun', 'm', NULL, '密云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (110119, 2, '110119000000', '延庆区', 1101, 'yan qing', 'y', NULL, '延庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120101, 2, '120101000000', '和平区', 1201, 'he ping', 'h', NULL, '和平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120102, 2, '120102000000', '河东区', 1201, 'he dong', 'h', NULL, '河东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120103, 2, '120103000000', '河西区', 1201, 'he xi', 'h', NULL, '河西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120104, 2, '120104000000', '南开区', 1201, 'nan kai', 'n', NULL, '南开');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120105, 2, '120105000000', '河北区', 1201, 'he bei', 'h', NULL, '河北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120106, 2, '120106000000', '红桥区', 1201, 'hong qiao', 'h', NULL, '红桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120110, 2, '120110000000', '东丽区', 1201, 'dong li', 'd', NULL, '东丽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120111, 2, '120111000000', '西青区', 1201, 'xi qing', 'x', NULL, '西青');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120112, 2, '120112000000', '津南区', 1201, 'jin nan', 'j', NULL, '津南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120113, 2, '120113000000', '北辰区', 1201, 'bei chen', 'b', NULL, '北辰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120114, 2, '120114000000', '武清区', 1201, 'wu qing', 'w', NULL, '武清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120115, 2, '120115000000', '宝坻区', 1201, 'bao di', 'b', NULL, '宝坻');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120116, 2, '120116000000', '滨海新区', 1201, 'bin hai xin qu', 'b', NULL, '滨海新区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120117, 2, '120117000000', '宁河区', 1201, 'ning he', 'n', NULL, '宁河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120118, 2, '120118000000', '静海区', 1201, 'jing hai', 'j', NULL, '静海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (120119, 2, '120119000000', '蓟州区', 1201, 'ji zhou', 'j', NULL, '蓟州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130102, 2, '130102000000', '长安区', 1301, 'chang an', 'c', NULL, '长安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130104, 2, '130104000000', '桥西区', 1301, 'qiao xi', 'q', NULL, '桥西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130105, 2, '130105000000', '新华区', 1301, 'xin hua', 'x', NULL, '新华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130107, 2, '130107000000', '井陉矿区', 1301, 'jing xing kuang qu', 'j', NULL, '井陉矿区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130108, 2, '130108000000', '裕华区', 1301, 'yu hua', 'y', NULL, '裕华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130109, 2, '130109000000', '藁城区', 1301, 'gao cheng', 'g', NULL, '藁城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130110, 2, '130110000000', '鹿泉区', 1301, 'lu quan', 'l', NULL, '鹿泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130111, 2, '130111000000', '栾城区', 1301, 'luan cheng', 'l', NULL, '栾城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130121, 2, '130121000000', '井陉县', 1301, 'jing xing', 'j', NULL, '井陉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130123, 2, '130123000000', '正定县', 1301, 'zheng ding', 'z', NULL, '正定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130125, 2, '130125000000', '行唐县', 1301, 'xing tang', 'x', NULL, '行唐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130126, 2, '130126000000', '灵寿县', 1301, 'ling shou', 'l', NULL, '灵寿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130127, 2, '130127000000', '高邑县', 1301, 'gao yi', 'g', NULL, '高邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130128, 2, '130128000000', '深泽县', 1301, 'shen ze', 's', NULL, '深泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130129, 2, '130129000000', '赞皇县', 1301, 'zan huang', 'z', NULL, '赞皇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130130, 2, '130130000000', '无极县', 1301, 'wu ji', 'w', NULL, '无极');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130131, 2, '130131000000', '平山县', 1301, 'ping shan', 'p', NULL, '平山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130132, 2, '130132000000', '元氏县', 1301, 'yuan shi', 'y', NULL, '元氏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130133, 2, '130133000000', '赵县', 1301, 'zhao xian', 'z', NULL, '赵县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130181, 2, '130181000000', '辛集市', 1301, 'xin ji', 'x', NULL, '辛集');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130183, 2, '130183000000', '晋州市', 1301, 'jin zhou', 'j', NULL, '晋州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130184, 2, '130184000000', '新乐市', 1301, 'xin le', 'x', NULL, '新乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130202, 2, '130202000000', '路南区', 1302, 'lu nan', 'l', NULL, '路南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130203, 2, '130203000000', '路北区', 1302, 'lu bei', 'l', NULL, '路北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130204, 2, '130204000000', '古冶区', 1302, 'gu ye', 'g', NULL, '古冶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130205, 2, '130205000000', '开平区', 1302, 'kai ping', 'k', NULL, '开平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130207, 2, '130207000000', '丰南区', 1302, 'feng nan', 'f', NULL, '丰南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130208, 2, '130208000000', '丰润区', 1302, 'feng run', 'f', NULL, '丰润');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130209, 2, '130209000000', '曹妃甸区', 1302, 'cao fei dian', 'c', NULL, '曹妃甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130224, 2, '130224000000', '滦南县', 1302, 'luan nan', 'l', NULL, '滦南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130225, 2, '130225000000', '乐亭县', 1302, 'lao ting', 'l', NULL, '乐亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130227, 2, '130227000000', '迁西县', 1302, 'qian xi', 'q', NULL, '迁西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130229, 2, '130229000000', '玉田县', 1302, 'yu tian', 'y', NULL, '玉田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130281, 2, '130281000000', '遵化市', 1302, 'zun hua', 'z', NULL, '遵化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130283, 2, '130283000000', '迁安市', 1302, 'qian an', 'q', NULL, '迁安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130284, 2, '130284000000', '滦州市', 1302, 'luan zhou', 'l', NULL, '滦州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130302, 2, '130302000000', '海港区', 1303, 'hai gang', 'h', NULL, '海港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130303, 2, '130303000000', '山海关区', 1303, 'shan hai guan', 's', NULL, '山海关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130304, 2, '130304000000', '北戴河区', 1303, 'bei dai he', 'b', NULL, '北戴河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130306, 2, '130306000000', '抚宁区', 1303, 'fu ning', 'f', NULL, '抚宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130321, 2, '130321000000', '青龙满族自治县', 1303, 'qing long', 'q', NULL, '青龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130322, 2, '130322000000', '昌黎县', 1303, 'chang li', 'c', NULL, '昌黎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130324, 2, '130324000000', '卢龙县', 1303, 'lu long', 'l', NULL, '卢龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130402, 2, '130402000000', '邯山区', 1304, 'han shan', 'h', NULL, '邯山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130403, 2, '130403000000', '丛台区', 1304, 'cong tai', 'c', NULL, '丛台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130404, 2, '130404000000', '复兴区', 1304, 'fu xing', 'f', NULL, '复兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130406, 2, '130406000000', '峰峰矿区', 1304, 'feng feng kuang qu', 'f', NULL, '峰峰矿区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130407, 2, '130407000000', '肥乡区', 1304, 'fei xiang', 'f', NULL, '肥乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130408, 2, '130408000000', '永年区', 1304, 'yong nian', 'y', NULL, '永年');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130423, 2, '130423000000', '临漳县', 1304, 'lin zhang', 'l', NULL, '临漳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130424, 2, '130424000000', '成安县', 1304, 'cheng an', 'c', NULL, '成安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130425, 2, '130425000000', '大名县', 1304, 'da ming', 'd', NULL, '大名');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130426, 2, '130426000000', '涉县', 1304, 'she xian', 's', NULL, '涉县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130427, 2, '130427000000', '磁县', 1304, 'ci xian', 'c', NULL, '磁县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130430, 2, '130430000000', '邱县', 1304, 'qiu xian', 'q', NULL, '邱县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130431, 2, '130431000000', '鸡泽县', 1304, 'ji ze', 'j', NULL, '鸡泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130432, 2, '130432000000', '广平县', 1304, 'guang ping', 'g', NULL, '广平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130433, 2, '130433000000', '馆陶县', 1304, 'guan tao', 'g', NULL, '馆陶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130434, 2, '130434000000', '魏县', 1304, 'wei xian', 'w', NULL, '魏县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130435, 2, '130435000000', '曲周县', 1304, 'qu zhou', 'q', NULL, '曲周');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130481, 2, '130481000000', '武安市', 1304, 'wu an', 'w', NULL, '武安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130502, 2, '130502000000', '襄都区', 1305, 'xiang du', 'x', NULL, '襄都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130503, 2, '130503000000', '信都区', 1305, 'xin du', 'x', NULL, '信都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130505, 2, '130505000000', '任泽区', 1305, 'ren ze', 'r', NULL, '任泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130506, 2, '130506000000', '南和区', 1305, 'nan he', 'n', NULL, '南和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130522, 2, '130522000000', '临城县', 1305, 'lin cheng', 'l', NULL, '临城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130523, 2, '130523000000', '内丘县', 1305, 'nei qiu', 'n', NULL, '内丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130524, 2, '130524000000', '柏乡县', 1305, 'bai xiang', 'b', NULL, '柏乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130525, 2, '130525000000', '隆尧县', 1305, 'long yao', 'l', NULL, '隆尧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130528, 2, '130528000000', '宁晋县', 1305, 'ning jin', 'n', NULL, '宁晋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130529, 2, '130529000000', '巨鹿县', 1305, 'ju lu', 'j', NULL, '巨鹿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130530, 2, '130530000000', '新河县', 1305, 'xin he', 'x', NULL, '新河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130531, 2, '130531000000', '广宗县', 1305, 'guang zong', 'g', NULL, '广宗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130532, 2, '130532000000', '平乡县', 1305, 'ping xiang', 'p', NULL, '平乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130533, 2, '130533000000', '威县', 1305, 'wei xian', 'w', NULL, '威县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130534, 2, '130534000000', '清河县', 1305, 'qing he', 'q', NULL, '清河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130535, 2, '130535000000', '临西县', 1305, 'lin xi', 'l', NULL, '临西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130581, 2, '130581000000', '南宫市', 1305, 'nan gong', 'n', NULL, '南宫');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130582, 2, '130582000000', '沙河市', 1305, 'sha he', 's', NULL, '沙河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130602, 2, '130602000000', '竞秀区', 1306, 'jing xiu', 'j', NULL, '竞秀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130606, 2, '130606000000', '莲池区', 1306, 'lian chi', 'l', NULL, '莲池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130607, 2, '130607000000', '满城区', 1306, 'man cheng', 'm', NULL, '满城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130608, 2, '130608000000', '清苑区', 1306, 'qing yuan', 'q', NULL, '清苑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130609, 2, '130609000000', '徐水区', 1306, 'xu shui', 'x', NULL, '徐水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130623, 2, '130623000000', '涞水县', 1306, 'lai shui', 'l', NULL, '涞水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130624, 2, '130624000000', '阜平县', 1306, 'fu ping', 'f', NULL, '阜平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130626, 2, '130626000000', '定兴县', 1306, 'ding xing', 'd', NULL, '定兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130627, 2, '130627000000', '唐县', 1306, 'tang xian', 't', NULL, '唐县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130628, 2, '130628000000', '高阳县', 1306, 'gao yang', 'g', NULL, '高阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130629, 2, '130629000000', '容城县', 1306, 'rong cheng', 'r', NULL, '容城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130630, 2, '130630000000', '涞源县', 1306, 'lai yuan', 'l', NULL, '涞源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130631, 2, '130631000000', '望都县', 1306, 'wang du', 'w', NULL, '望都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130632, 2, '130632000000', '安新县', 1306, 'an xin', 'a', NULL, '安新');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130633, 2, '130633000000', '易县', 1306, 'yi xian', 'y', NULL, '易县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130634, 2, '130634000000', '曲阳县', 1306, 'qu yang', 'q', NULL, '曲阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130635, 2, '130635000000', '蠡县', 1306, 'li xian', 'l', NULL, '蠡县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130636, 2, '130636000000', '顺平县', 1306, 'shun ping', 's', NULL, '顺平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130637, 2, '130637000000', '博野县', 1306, 'bo ye', 'b', NULL, '博野');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130638, 2, '130638000000', '雄县', 1306, 'xiong xian', 'x', NULL, '雄县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130681, 2, '130681000000', '涿州市', 1306, 'zhuo zhou', 'z', NULL, '涿州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130682, 2, '130682000000', '定州市', 1306, 'ding zhou', 'd', NULL, '定州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130683, 2, '130683000000', '安国市', 1306, 'an guo', 'a', NULL, '安国');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130684, 2, '130684000000', '高碑店市', 1306, 'gao bei dian', 'g', NULL, '高碑店');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130702, 2, '130702000000', '桥东区', 1307, 'qiao dong', 'q', NULL, '桥东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130703, 2, '130703000000', '桥西区', 1307, 'qiao xi', 'q', NULL, '桥西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130705, 2, '130705000000', '宣化区', 1307, 'xuan hua', 'x', NULL, '宣化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130706, 2, '130706000000', '下花园区', 1307, 'xia hua yuan', 'x', NULL, '下花园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130708, 2, '130708000000', '万全区', 1307, 'wan quan', 'w', NULL, '万全');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130709, 2, '130709000000', '崇礼区', 1307, 'chong li', 'c', NULL, '崇礼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130722, 2, '130722000000', '张北县', 1307, 'zhang bei', 'z', NULL, '张北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130723, 2, '130723000000', '康保县', 1307, 'kang bao', 'k', NULL, '康保');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130724, 2, '130724000000', '沽源县', 1307, 'gu yuan', 'g', NULL, '沽源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130725, 2, '130725000000', '尚义县', 1307, 'shang yi', 's', NULL, '尚义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130726, 2, '130726000000', '蔚县', 1307, 'yu xian', 'y', NULL, '蔚县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130727, 2, '130727000000', '阳原县', 1307, 'yang yuan', 'y', NULL, '阳原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130728, 2, '130728000000', '怀安县', 1307, 'huai an', 'h', NULL, '怀安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130730, 2, '130730000000', '怀来县', 1307, 'huai lai', 'h', NULL, '怀来');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130731, 2, '130731000000', '涿鹿县', 1307, 'zhuo lu', 'z', NULL, '涿鹿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130732, 2, '130732000000', '赤城县', 1307, 'chi cheng', 'c', NULL, '赤城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130802, 2, '130802000000', '双桥区', 1308, 'shuang qiao', 's', NULL, '双桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130803, 2, '130803000000', '双滦区', 1308, 'shuang luan', 's', NULL, '双滦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130804, 2, '130804000000', '鹰手营子矿区', 1308, 'ying shou ying zi kuang qu', 'y', NULL, '鹰手营子矿区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130821, 2, '130821000000', '承德县', 1308, 'cheng de xian', 'c', NULL, '承德县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130822, 2, '130822000000', '兴隆县', 1308, 'xing long', 'x', NULL, '兴隆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130824, 2, '130824000000', '滦平县', 1308, 'luan ping', 'l', NULL, '滦平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130825, 2, '130825000000', '隆化县', 1308, 'long hua', 'l', NULL, '隆化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130826, 2, '130826000000', '丰宁满族自治县', 1308, 'feng ning', 'f', NULL, '丰宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130827, 2, '130827000000', '宽城满族自治县', 1308, 'kuan cheng', 'k', NULL, '宽城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130828, 2, '130828000000', '围场满族蒙古族自治县', 1308, 'wei chang', 'w', NULL, '围场');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130881, 2, '130881000000', '平泉市', 1308, 'ping quan', 'p', NULL, '平泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130902, 2, '130902000000', '新华区', 1309, 'xin hua', 'x', NULL, '新华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130903, 2, '130903000000', '运河区', 1309, 'yun he', 'y', NULL, '运河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130921, 2, '130921000000', '沧县', 1309, 'cang xian', 'c', NULL, '沧县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130922, 2, '130922000000', '青县', 1309, 'qing xian', 'q', NULL, '青县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130923, 2, '130923000000', '东光县', 1309, 'dong guang', 'd', NULL, '东光');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130924, 2, '130924000000', '海兴县', 1309, 'hai xing', 'h', NULL, '海兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130925, 2, '130925000000', '盐山县', 1309, 'yan shan', 'y', NULL, '盐山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130926, 2, '130926000000', '肃宁县', 1309, 'su ning', 's', NULL, '肃宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130927, 2, '130927000000', '南皮县', 1309, 'nan pi', 'n', NULL, '南皮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130928, 2, '130928000000', '吴桥县', 1309, 'wu qiao', 'w', NULL, '吴桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130929, 2, '130929000000', '献县', 1309, 'xian xian', 'x', NULL, '献县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130930, 2, '130930000000', '孟村回族自治县', 1309, 'meng cun', 'm', NULL, '孟村');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130981, 2, '130981000000', '泊头市', 1309, 'bo tou', 'b', NULL, '泊头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130982, 2, '130982000000', '任丘市', 1309, 'ren qiu', 'r', NULL, '任丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130983, 2, '130983000000', '黄骅市', 1309, 'huang hua', 'h', NULL, '黄骅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (130984, 2, '130984000000', '河间市', 1309, 'he jian', 'h', NULL, '河间');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131002, 2, '131002000000', '安次区', 1310, 'an ci', 'a', NULL, '安次');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131003, 2, '131003000000', '广阳区', 1310, 'guang yang', 'g', NULL, '广阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131022, 2, '131022000000', '固安县', 1310, 'gu an', 'g', NULL, '固安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131023, 2, '131023000000', '永清县', 1310, 'yong qing', 'y', NULL, '永清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131024, 2, '131024000000', '香河县', 1310, 'xiang he', 'x', NULL, '香河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131025, 2, '131025000000', '大城县', 1310, 'da cheng', 'd', NULL, '大城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131026, 2, '131026000000', '文安县', 1310, 'wen an', 'w', NULL, '文安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131028, 2, '131028000000', '大厂回族自治县', 1310, 'da chang', 'd', NULL, '大厂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131081, 2, '131081000000', '霸州市', 1310, 'ba zhou', 'b', NULL, '霸州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131082, 2, '131082000000', '三河市', 1310, 'san he', 's', NULL, '三河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131102, 2, '131102000000', '桃城区', 1311, 'tao cheng', 't', NULL, '桃城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131103, 2, '131103000000', '冀州区', 1311, 'ji zhou', 'j', NULL, '冀州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131121, 2, '131121000000', '枣强县', 1311, 'zao qiang', 'z', NULL, '枣强');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131122, 2, '131122000000', '武邑县', 1311, 'wu yi', 'w', NULL, '武邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131123, 2, '131123000000', '武强县', 1311, 'wu qiang', 'w', NULL, '武强');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131124, 2, '131124000000', '饶阳县', 1311, 'rao yang', 'r', NULL, '饶阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131125, 2, '131125000000', '安平县', 1311, 'an ping', 'a', NULL, '安平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131126, 2, '131126000000', '故城县', 1311, 'gu cheng', 'g', NULL, '故城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131127, 2, '131127000000', '景县', 1311, 'jing xian', 'j', NULL, '景县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131128, 2, '131128000000', '阜城县', 1311, 'fu cheng', 'f', NULL, '阜城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (131182, 2, '131182000000', '深州市', 1311, 'shen zhou', 's', NULL, '深州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140105, 2, '140105000000', '小店区', 1401, 'xiao dian', 'x', NULL, '小店');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140106, 2, '140106000000', '迎泽区', 1401, 'ying ze', 'y', NULL, '迎泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140107, 2, '140107000000', '杏花岭区', 1401, 'xing hua ling', 'x', NULL, '杏花岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140108, 2, '140108000000', '尖草坪区', 1401, 'jian cao ping', 'j', NULL, '尖草坪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140109, 2, '140109000000', '万柏林区', 1401, 'wan bai lin', 'w', NULL, '万柏林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140110, 2, '140110000000', '晋源区', 1401, 'jin yuan', 'j', NULL, '晋源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140121, 2, '140121000000', '清徐县', 1401, 'qing xu', 'q', NULL, '清徐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140122, 2, '140122000000', '阳曲县', 1401, 'yang qu', 'y', NULL, '阳曲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140123, 2, '140123000000', '娄烦县', 1401, 'lou fan', 'l', NULL, '娄烦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140181, 2, '140181000000', '古交市', 1401, 'gu jiao', 'g', NULL, '古交');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140212, 2, '140212000000', '新荣区', 1402, 'xin rong', 'x', NULL, '新荣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140213, 2, '140213000000', '平城区', 1402, 'ping cheng', 'p', NULL, '平城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140214, 2, '140214000000', '云冈区', 1402, 'yun gang', 'y', NULL, '云冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140215, 2, '140215000000', '云州区', 1402, 'yun zhou', 'y', NULL, '云州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140221, 2, '140221000000', '阳高县', 1402, 'yang gao', 'y', NULL, '阳高');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140222, 2, '140222000000', '天镇县', 1402, 'tian zhen', 't', NULL, '天镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140223, 2, '140223000000', '广灵县', 1402, 'guang ling', 'g', NULL, '广灵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140224, 2, '140224000000', '灵丘县', 1402, 'ling qiu', 'l', NULL, '灵丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140225, 2, '140225000000', '浑源县', 1402, 'hun yuan', 'h', NULL, '浑源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140226, 2, '140226000000', '左云县', 1402, 'zuo yun', 'z', NULL, '左云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140302, 2, '140302000000', '城区', 1403, 'cheng qu', 'c', NULL, '城区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140303, 2, '140303000000', '矿区', 1403, 'kuang qu', 'k', NULL, '矿区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140311, 2, '140311000000', '郊区', 1403, 'jiao qu', 'j', NULL, '郊区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140321, 2, '140321000000', '平定县', 1403, 'ping ding', 'p', NULL, '平定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140322, 2, '140322000000', '盂县', 1403, 'yu xian', 'y', NULL, '盂县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140403, 2, '140403000000', '潞州区', 1404, 'lu zhou', 'l', NULL, '潞州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140404, 2, '140404000000', '上党区', 1404, 'shang dang', 's', NULL, '上党');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140405, 2, '140405000000', '屯留区', 1404, 'tun liu', 't', NULL, '屯留');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140406, 2, '140406000000', '潞城区', 1404, 'lu cheng', 'l', NULL, '潞城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140423, 2, '140423000000', '襄垣县', 1404, 'xiang yuan', 'x', NULL, '襄垣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140425, 2, '140425000000', '平顺县', 1404, 'ping shun', 'p', NULL, '平顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140426, 2, '140426000000', '黎城县', 1404, 'li cheng', 'l', NULL, '黎城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140427, 2, '140427000000', '壶关县', 1404, 'hu guan', 'h', NULL, '壶关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140428, 2, '140428000000', '长子县', 1404, 'zhang zi', 'z', NULL, '长子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140429, 2, '140429000000', '武乡县', 1404, 'wu xiang', 'w', NULL, '武乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140430, 2, '140430000000', '沁县', 1404, 'qin xian', 'q', NULL, '沁县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140431, 2, '140431000000', '沁源县', 1404, 'qin yuan', 'q', NULL, '沁源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140502, 2, '140502000000', '城区', 1405, 'cheng qu', 'c', NULL, '城区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140521, 2, '140521000000', '沁水县', 1405, 'qin shui', 'q', NULL, '沁水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140522, 2, '140522000000', '阳城县', 1405, 'yang cheng', 'y', NULL, '阳城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140524, 2, '140524000000', '陵川县', 1405, 'ling chuan', 'l', NULL, '陵川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140525, 2, '140525000000', '泽州县', 1405, 'ze zhou', 'z', NULL, '泽州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140581, 2, '140581000000', '高平市', 1405, 'gao ping', 'g', NULL, '高平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140602, 2, '140602000000', '朔城区', 1406, 'shuo cheng', 's', NULL, '朔城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140603, 2, '140603000000', '平鲁区', 1406, 'ping lu', 'p', NULL, '平鲁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140621, 2, '140621000000', '山阴县', 1406, 'shan yin', 's', NULL, '山阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140622, 2, '140622000000', '应县', 1406, 'ying xian', 'y', NULL, '应县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140623, 2, '140623000000', '右玉县', 1406, 'you yu', 'y', NULL, '右玉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140681, 2, '140681000000', '怀仁市', 1406, 'huai ren', 'h', NULL, '怀仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140702, 2, '140702000000', '榆次区', 1407, 'yu ci', 'y', NULL, '榆次');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140703, 2, '140703000000', '太谷区', 1407, 'tai gu', 't', NULL, '太谷');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140721, 2, '140721000000', '榆社县', 1407, 'yu she', 'y', NULL, '榆社');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140722, 2, '140722000000', '左权县', 1407, 'zuo quan', 'z', NULL, '左权');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140723, 2, '140723000000', '和顺县', 1407, 'he shun', 'h', NULL, '和顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140724, 2, '140724000000', '昔阳县', 1407, 'xi yang', 'x', NULL, '昔阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140725, 2, '140725000000', '寿阳县', 1407, 'shou yang', 's', NULL, '寿阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140727, 2, '140727000000', '祁县', 1407, 'qi xian', 'q', NULL, '祁县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140728, 2, '140728000000', '平遥县', 1407, 'ping yao', 'p', NULL, '平遥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140729, 2, '140729000000', '灵石县', 1407, 'ling shi', 'l', NULL, '灵石');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140781, 2, '140781000000', '介休市', 1407, 'jie xiu', 'j', NULL, '介休');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140802, 2, '140802000000', '盐湖区', 1408, 'yan hu', 'y', NULL, '盐湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140821, 2, '140821000000', '临猗县', 1408, 'lin yi', 'l', NULL, '临猗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140822, 2, '140822000000', '万荣县', 1408, 'wan rong', 'w', NULL, '万荣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140823, 2, '140823000000', '闻喜县', 1408, 'wen xi', 'w', NULL, '闻喜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140824, 2, '140824000000', '稷山县', 1408, 'ji shan', 'j', NULL, '稷山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140825, 2, '140825000000', '新绛县', 1408, 'xin jiang', 'x', NULL, '新绛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140826, 2, '140826000000', '绛县', 1408, 'jiang xian', 'j', NULL, '绛县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140827, 2, '140827000000', '垣曲县', 1408, 'yuan qu', 'y', NULL, '垣曲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140828, 2, '140828000000', '夏县', 1408, 'xia xian', 'x', NULL, '夏县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140829, 2, '140829000000', '平陆县', 1408, 'ping lu', 'p', NULL, '平陆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140830, 2, '140830000000', '芮城县', 1408, 'rui cheng', 'r', NULL, '芮城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140881, 2, '140881000000', '永济市', 1408, 'yong ji', 'y', NULL, '永济');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140882, 2, '140882000000', '河津市', 1408, 'he jin', 'h', NULL, '河津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140902, 2, '140902000000', '忻府区', 1409, 'xin fu', 'x', NULL, '忻府');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140921, 2, '140921000000', '定襄县', 1409, 'ding xiang', 'd', NULL, '定襄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140922, 2, '140922000000', '五台县', 1409, 'wu tai', 'w', NULL, '五台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140923, 2, '140923000000', '代县', 1409, 'dai xian', 'd', NULL, '代县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140924, 2, '140924000000', '繁峙县', 1409, 'fan shi', 'f', NULL, '繁峙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140925, 2, '140925000000', '宁武县', 1409, 'ning wu', 'n', NULL, '宁武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140926, 2, '140926000000', '静乐县', 1409, 'jing le', 'j', NULL, '静乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140927, 2, '140927000000', '神池县', 1409, 'shen chi', 's', NULL, '神池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140928, 2, '140928000000', '五寨县', 1409, 'wu zhai', 'w', NULL, '五寨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140929, 2, '140929000000', '岢岚县', 1409, 'ke lan', 'k', NULL, '岢岚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140930, 2, '140930000000', '河曲县', 1409, 'he qu', 'h', NULL, '河曲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140931, 2, '140931000000', '保德县', 1409, 'bao de', 'b', NULL, '保德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140932, 2, '140932000000', '偏关县', 1409, 'pian guan', 'p', NULL, '偏关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (140981, 2, '140981000000', '原平市', 1409, 'yuan ping', 'y', NULL, '原平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141002, 2, '141002000000', '尧都区', 1410, 'yao du', 'y', NULL, '尧都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141021, 2, '141021000000', '曲沃县', 1410, 'qu wo', 'q', NULL, '曲沃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141022, 2, '141022000000', '翼城县', 1410, 'yi cheng', 'y', NULL, '翼城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141023, 2, '141023000000', '襄汾县', 1410, 'xiang fen', 'x', NULL, '襄汾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141024, 2, '141024000000', '洪洞县', 1410, 'hong tong', 'h', NULL, '洪洞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141025, 2, '141025000000', '古县', 1410, 'gu xian', 'g', NULL, '古县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141026, 2, '141026000000', '安泽县', 1410, 'an ze', 'a', NULL, '安泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141027, 2, '141027000000', '浮山县', 1410, 'fu shan', 'f', NULL, '浮山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141028, 2, '141028000000', '吉县', 1410, 'ji xian', 'j', NULL, '吉县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141029, 2, '141029000000', '乡宁县', 1410, 'xiang ning', 'x', NULL, '乡宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141030, 2, '141030000000', '大宁县', 1410, 'da ning', 'd', NULL, '大宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141031, 2, '141031000000', '隰县', 1410, 'xi xian', 'x', NULL, '隰县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141032, 2, '141032000000', '永和县', 1410, 'yong he', 'y', NULL, '永和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141033, 2, '141033000000', '蒲县', 1410, 'pu xian', 'p', NULL, '蒲县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141034, 2, '141034000000', '汾西县', 1410, 'fen xi', 'f', NULL, '汾西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141081, 2, '141081000000', '侯马市', 1410, 'hou ma', 'h', NULL, '侯马');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141082, 2, '141082000000', '霍州市', 1410, 'huo zhou', 'h', NULL, '霍州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141102, 2, '141102000000', '离石区', 1411, 'li shi', 'l', NULL, '离石');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141121, 2, '141121000000', '文水县', 1411, 'wen shui', 'w', NULL, '文水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141122, 2, '141122000000', '交城县', 1411, 'jiao cheng', 'j', NULL, '交城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141123, 2, '141123000000', '兴县', 1411, 'xing xian', 'x', NULL, '兴县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141124, 2, '141124000000', '临县', 1411, 'lin xian', 'l', NULL, '临县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141125, 2, '141125000000', '柳林县', 1411, 'liu lin', 'l', NULL, '柳林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141126, 2, '141126000000', '石楼县', 1411, 'shi lou', 's', NULL, '石楼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141127, 2, '141127000000', '岚县', 1411, 'lan xian', 'l', NULL, '岚县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141128, 2, '141128000000', '方山县', 1411, 'fang shan', 'f', NULL, '方山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141129, 2, '141129000000', '中阳县', 1411, 'zhong yang', 'z', NULL, '中阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141130, 2, '141130000000', '交口县', 1411, 'jiao kou', 'j', NULL, '交口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141181, 2, '141181000000', '孝义市', 1411, 'xiao yi', 'x', NULL, '孝义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (141182, 2, '141182000000', '汾阳市', 1411, 'fen yang', 'f', NULL, '汾阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150102, 2, '150102000000', '新城区', 1501, 'xin cheng', 'x', NULL, '新城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150103, 2, '150103000000', '回民区', 1501, 'hui min', 'h', NULL, '回民');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150104, 2, '150104000000', '玉泉区', 1501, 'yu quan', 'y', NULL, '玉泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150105, 2, '150105000000', '赛罕区', 1501, 'sai han', 's', NULL, '赛罕');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150121, 2, '150121000000', '土默特左旗', 1501, 'tu mo te zuo qi', 't', NULL, '土默特左旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150122, 2, '150122000000', '托克托县', 1501, 'tuo ke tuo', 't', NULL, '托克托');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150123, 2, '150123000000', '和林格尔县', 1501, 'he lin ge er', 'h', NULL, '和林格尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150124, 2, '150124000000', '清水河县', 1501, 'qing shui he', 'q', NULL, '清水河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150125, 2, '150125000000', '武川县', 1501, 'wu chuan', 'w', NULL, '武川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150202, 2, '150202000000', '东河区', 1502, 'dong he', 'd', NULL, '东河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150203, 2, '150203000000', '昆都仑区', 1502, 'kun du lun', 'k', NULL, '昆都仑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150204, 2, '150204000000', '青山区', 1502, 'qing shan', 'q', NULL, '青山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150205, 2, '150205000000', '石拐区', 1502, 'shi guai', 's', NULL, '石拐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150206, 2, '150206000000', '白云鄂博矿区', 1502, 'bai yun e bo kuang qu', 'b', NULL, '白云鄂博矿区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150207, 2, '150207000000', '九原区', 1502, 'jiu yuan', 'j', NULL, '九原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150221, 2, '150221000000', '土默特右旗', 1502, 'tu mo te you qi', 't', NULL, '土默特右旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150222, 2, '150222000000', '固阳县', 1502, 'gu yang', 'g', NULL, '固阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150223, 2, '150223000000', '达尔罕茂明安联合旗', 1502, 'da er han mao ming an lian he qi', 'd', NULL, '达尔罕茂明安联合旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150302, 2, '150302000000', '海勃湾区', 1503, 'hai bo wan', 'h', NULL, '海勃湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150303, 2, '150303000000', '海南区', 1503, 'hai nan', 'h', NULL, '海南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150304, 2, '150304000000', '乌达区', 1503, 'wu da', 'w', NULL, '乌达');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150402, 2, '150402000000', '红山区', 1504, 'hong shan', 'h', NULL, '红山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150403, 2, '150403000000', '元宝山区', 1504, 'yuan bao shan', 'y', NULL, '元宝山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150404, 2, '150404000000', '松山区', 1504, 'song shan', 's', NULL, '松山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150421, 2, '150421000000', '阿鲁科尔沁旗', 1504, 'a lu ke er qin qi', 'a', NULL, '阿鲁科尔沁旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150422, 2, '150422000000', '巴林左旗', 1504, 'ba lin zuo qi', 'b', NULL, '巴林左旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150423, 2, '150423000000', '巴林右旗', 1504, 'ba lin you qi', 'b', NULL, '巴林右旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150424, 2, '150424000000', '林西县', 1504, 'lin xi', 'l', NULL, '林西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150425, 2, '150425000000', '克什克腾旗', 1504, 'ke shi ke teng qi', 'k', NULL, '克什克腾旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150426, 2, '150426000000', '翁牛特旗', 1504, 'weng niu te qi', 'w', NULL, '翁牛特旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150428, 2, '150428000000', '喀喇沁旗', 1504, 'ka la qin qi', 'k', NULL, '喀喇沁旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150429, 2, '150429000000', '宁城县', 1504, 'ning cheng', 'n', NULL, '宁城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150430, 2, '150430000000', '敖汉旗', 1504, 'ao han qi', 'a', NULL, '敖汉旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150502, 2, '150502000000', '科尔沁区', 1505, 'ke er qin', 'k', NULL, '科尔沁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150521, 2, '150521000000', '科尔沁左翼中旗', 1505, 'ke er qin zuo yi zhong qi', 'k', NULL, '科尔沁左翼中旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150522, 2, '150522000000', '科尔沁左翼后旗', 1505, 'ke er qin zuo yi hou qi', 'k', NULL, '科尔沁左翼后旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150523, 2, '150523000000', '开鲁县', 1505, 'kai lu', 'k', NULL, '开鲁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150524, 2, '150524000000', '库伦旗', 1505, 'ku lun qi', 'k', NULL, '库伦旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150525, 2, '150525000000', '奈曼旗', 1505, 'nai man qi', 'n', NULL, '奈曼旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150526, 2, '150526000000', '扎鲁特旗', 1505, 'zha lu te qi', 'z', NULL, '扎鲁特旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150581, 2, '150581000000', '霍林郭勒市', 1505, 'huo lin guo le', 'h', NULL, '霍林郭勒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150602, 2, '150602000000', '东胜区', 1506, 'dong sheng', 'd', NULL, '东胜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150603, 2, '150603000000', '康巴什区', 1506, 'kang ba shi', 'k', NULL, '康巴什');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150621, 2, '150621000000', '达拉特旗', 1506, 'da la te qi', 'd', NULL, '达拉特旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150622, 2, '150622000000', '准格尔旗', 1506, 'zhun ge er qi', 'z', NULL, '准格尔旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150623, 2, '150623000000', '鄂托克前旗', 1506, 'e tuo ke qian qi', 'e', NULL, '鄂托克前旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150624, 2, '150624000000', '鄂托克旗', 1506, 'e tuo ke qi', 'e', NULL, '鄂托克旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150625, 2, '150625000000', '杭锦旗', 1506, 'hang jin qi', 'h', NULL, '杭锦旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150626, 2, '150626000000', '乌审旗', 1506, 'wu shen qi', 'w', NULL, '乌审旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150627, 2, '150627000000', '伊金霍洛旗', 1506, 'yi jin huo luo qi', 'y', NULL, '伊金霍洛旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150702, 2, '150702000000', '海拉尔区', 1507, 'hai la er', 'h', NULL, '海拉尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150703, 2, '150703000000', '扎赉诺尔区', 1507, 'zha lai nuo er qu', 'z', NULL, '扎赉诺尔区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150721, 2, '150721000000', '阿荣旗', 1507, 'a rong qi', 'a', NULL, '阿荣旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150722, 2, '150722000000', '莫力达瓦达斡尔族自治旗', 1507, 'mo li da wa', 'm', NULL, '莫力达瓦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150723, 2, '150723000000', '鄂伦春自治旗', 1507, 'e lun chun zi zhi qi', 'e', NULL, '鄂伦春自治旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150724, 2, '150724000000', '鄂温克族自治旗', 1507, 'e wen ke zu zi zhi qi', 'e', NULL, '鄂温克族自治旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150725, 2, '150725000000', '陈巴尔虎旗', 1507, 'chen ba er hu qi', 'c', NULL, '陈巴尔虎旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150726, 2, '150726000000', '新巴尔虎左旗', 1507, 'xin ba er hu zuo qi', 'x', NULL, '新巴尔虎左旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150727, 2, '150727000000', '新巴尔虎右旗', 1507, 'xin ba er hu you qi', 'x', NULL, '新巴尔虎右旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150781, 2, '150781000000', '满洲里市', 1507, 'man zhou li', 'm', NULL, '满洲里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150782, 2, '150782000000', '牙克石市', 1507, 'ya ke shi', 'y', NULL, '牙克石');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150783, 2, '150783000000', '扎兰屯市', 1507, 'zha lan tun', 'z', NULL, '扎兰屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150784, 2, '150784000000', '额尔古纳市', 1507, 'e er gu na', 'e', NULL, '额尔古纳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150785, 2, '150785000000', '根河市', 1507, 'gen he', 'g', NULL, '根河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150802, 2, '150802000000', '临河区', 1508, 'lin he', 'l', NULL, '临河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150821, 2, '150821000000', '五原县', 1508, 'wu yuan', 'w', NULL, '五原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150822, 2, '150822000000', '磴口县', 1508, 'deng kou', 'd', NULL, '磴口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150823, 2, '150823000000', '乌拉特前旗', 1508, 'wu la te qian qi', 'w', NULL, '乌拉特前旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150824, 2, '150824000000', '乌拉特中旗', 1508, 'wu la te zhong qi', 'w', NULL, '乌拉特中旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150825, 2, '150825000000', '乌拉特后旗', 1508, 'wu la te hou qi', 'w', NULL, '乌拉特后旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150826, 2, '150826000000', '杭锦后旗', 1508, 'hang jin hou qi', 'h', NULL, '杭锦后旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150902, 2, '150902000000', '集宁区', 1509, 'ji ning', 'j', NULL, '集宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150921, 2, '150921000000', '卓资县', 1509, 'zhuo zi', 'z', NULL, '卓资');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150922, 2, '150922000000', '化德县', 1509, 'hua de', 'h', NULL, '化德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150923, 2, '150923000000', '商都县', 1509, 'shang du', 's', NULL, '商都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150924, 2, '150924000000', '兴和县', 1509, 'xing he', 'x', NULL, '兴和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150925, 2, '150925000000', '凉城县', 1509, 'liang cheng', 'l', NULL, '凉城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150926, 2, '150926000000', '察哈尔右翼前旗', 1509, 'cha ha er you yi qian qi', 'c', NULL, '察哈尔右翼前旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150927, 2, '150927000000', '察哈尔右翼中旗', 1509, 'cha ha er you yi zhong qi', 'c', NULL, '察哈尔右翼中旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150928, 2, '150928000000', '察哈尔右翼后旗', 1509, 'cha ha er you yi hou qi', 'c', NULL, '察哈尔右翼后旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150929, 2, '150929000000', '四子王旗', 1509, 'si zi wang qi', 's', NULL, '四子王旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (150981, 2, '150981000000', '丰镇市', 1509, 'feng zhen', 'f', NULL, '丰镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152201, 2, '152201000000', '乌兰浩特市', 1522, 'wu lan hao te', 'w', NULL, '乌兰浩特');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152202, 2, '152202000000', '阿尔山市', 1522, 'a er shan', 'a', NULL, '阿尔山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152221, 2, '152221000000', '科尔沁右翼前旗', 1522, 'ke er qin you yi qian qi', 'k', NULL, '科尔沁右翼前旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152222, 2, '152222000000', '科尔沁右翼中旗', 1522, 'ke er qin you yi zhong qi', 'k', NULL, '科尔沁右翼中旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152223, 2, '152223000000', '扎赉特旗', 1522, 'zha lai te qi', 'z', NULL, '扎赉特旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152224, 2, '152224000000', '突泉县', 1522, 'tu quan', 't', NULL, '突泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152501, 2, '152501000000', '二连浩特市', 1525, 'er lian hao te', 'e', NULL, '二连浩特');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152502, 2, '152502000000', '锡林浩特市', 1525, 'xi lin hao te', 'x', NULL, '锡林浩特');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152522, 2, '152522000000', '阿巴嘎旗', 1525, 'a ba ga qi', 'a', NULL, '阿巴嘎旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152523, 2, '152523000000', '苏尼特左旗', 1525, 'su ni te zuo qi', 's', NULL, '苏尼特左旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152524, 2, '152524000000', '苏尼特右旗', 1525, 'su ni te you qi', 's', NULL, '苏尼特右旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152525, 2, '152525000000', '东乌珠穆沁旗', 1525, 'dong wu zhu mu qin qi', 'd', NULL, '东乌珠穆沁旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152526, 2, '152526000000', '西乌珠穆沁旗', 1525, 'xi wu zhu mu qin qi', 'x', NULL, '西乌珠穆沁旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152527, 2, '152527000000', '太仆寺旗', 1525, 'tai pu si qi', 't', NULL, '太仆寺旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152528, 2, '152528000000', '镶黄旗', 1525, 'xiang huang qi', 'x', NULL, '镶黄旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152529, 2, '152529000000', '正镶白旗', 1525, 'zheng xiang bai qi', 'z', NULL, '正镶白旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152530, 2, '152530000000', '正蓝旗', 1525, 'zheng lan qi', 'z', NULL, '正蓝旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152531, 2, '152531000000', '多伦县', 1525, 'duo lun', 'd', NULL, '多伦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152921, 2, '152921000000', '阿拉善左旗', 1529, 'a la shan zuo qi', 'a', NULL, '阿拉善左旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152922, 2, '152922000000', '阿拉善右旗', 1529, 'a la shan you qi', 'a', NULL, '阿拉善右旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (152923, 2, '152923000000', '额济纳旗', 1529, 'e ji na qi', 'e', NULL, '额济纳旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210102, 2, '210102000000', '和平区', 2101, 'he ping', 'h', NULL, '和平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210103, 2, '210103000000', '沈河区', 2101, 'shen he', 's', NULL, '沈河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210104, 2, '210104000000', '大东区', 2101, 'da dong', 'd', NULL, '大东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210105, 2, '210105000000', '皇姑区', 2101, 'huang gu', 'h', NULL, '皇姑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210106, 2, '210106000000', '铁西区', 2101, 'tie xi', 't', NULL, '铁西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210111, 2, '210111000000', '苏家屯区', 2101, 'su jia tun', 's', NULL, '苏家屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210112, 2, '210112000000', '浑南区', 2101, 'hun nan', 'h', NULL, '浑南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210113, 2, '210113000000', '沈北新区', 2101, 'shen bei xin qu', 's', NULL, '沈北新区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210114, 2, '210114000000', '于洪区', 2101, 'yu hong', 'y', NULL, '于洪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210115, 2, '210115000000', '辽中区', 2101, 'liao zhong', 'l', NULL, '辽中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210123, 2, '210123000000', '康平县', 2101, 'kang ping', 'k', NULL, '康平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210124, 2, '210124000000', '法库县', 2101, 'fa ku', 'f', NULL, '法库');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210181, 2, '210181000000', '新民市', 2101, 'xin min', 'x', NULL, '新民');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210202, 2, '210202000000', '中山区', 2102, 'zhong shan', 'z', NULL, '中山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210203, 2, '210203000000', '西岗区', 2102, 'xi gang', 'x', NULL, '西岗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210204, 2, '210204000000', '沙河口区', 2102, 'sha he kou', 's', NULL, '沙河口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210211, 2, '210211000000', '甘井子区', 2102, 'gan jing zi', 'g', NULL, '甘井子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210212, 2, '210212000000', '旅顺口区', 2102, 'lv shun kou', 'l', NULL, '旅顺口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210213, 2, '210213000000', '金州区', 2102, 'jin zhou', 'j', NULL, '金州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210214, 2, '210214000000', '普兰店区', 2102, 'pu lan dian', 'p', NULL, '普兰店');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210224, 2, '210224000000', '长海县', 2102, 'chang hai', 'c', NULL, '长海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210281, 2, '210281000000', '瓦房店市', 2102, 'wa fang dian', 'w', NULL, '瓦房店');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210283, 2, '210283000000', '庄河市', 2102, 'zhuang he', 'z', NULL, '庄河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210302, 2, '210302000000', '铁东区', 2103, 'tie dong', 't', NULL, '铁东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210303, 2, '210303000000', '铁西区', 2103, 'tie xi', 't', NULL, '铁西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210304, 2, '210304000000', '立山区', 2103, 'li shan', 'l', NULL, '立山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210311, 2, '210311000000', '千山区', 2103, 'qian shan', 'q', NULL, '千山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210321, 2, '210321000000', '台安县', 2103, 'tai an', 't', NULL, '台安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210323, 2, '210323000000', '岫岩满族自治县', 2103, 'xiu yan', 'x', NULL, '岫岩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210381, 2, '210381000000', '海城市', 2103, 'hai cheng', 'h', NULL, '海城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210402, 2, '210402000000', '新抚区', 2104, 'xin fu', 'x', NULL, '新抚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210403, 2, '210403000000', '东洲区', 2104, 'dong zhou', 'd', NULL, '东洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210404, 2, '210404000000', '望花区', 2104, 'wang hua', 'w', NULL, '望花');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210411, 2, '210411000000', '顺城区', 2104, 'shun cheng', 's', NULL, '顺城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210421, 2, '210421000000', '抚顺县', 2104, 'fu shun xian', 'f', NULL, '抚顺县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210422, 2, '210422000000', '新宾满族自治县', 2104, 'xin bin', 'x', NULL, '新宾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210423, 2, '210423000000', '清原满族自治县', 2104, 'qing yuan', 'q', NULL, '清原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210502, 2, '210502000000', '平山区', 2105, 'ping shan', 'p', NULL, '平山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210503, 2, '210503000000', '溪湖区', 2105, 'xi hu', 'x', NULL, '溪湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210504, 2, '210504000000', '明山区', 2105, 'ming shan', 'm', NULL, '明山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210505, 2, '210505000000', '南芬区', 2105, 'nan fen', 'n', NULL, '南芬');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210521, 2, '210521000000', '本溪满族自治县', 2105, 'ben xi man zu zi zhi xian', 'b', NULL, '本溪满族自治县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210522, 2, '210522000000', '桓仁满族自治县', 2105, 'huan ren', 'h', NULL, '桓仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210602, 2, '210602000000', '元宝区', 2106, 'yuan bao', 'y', NULL, '元宝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210603, 2, '210603000000', '振兴区', 2106, 'zhen xing', 'z', NULL, '振兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210604, 2, '210604000000', '振安区', 2106, 'zhen an', 'z', NULL, '振安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210624, 2, '210624000000', '宽甸满族自治县', 2106, 'kuan dian', 'k', NULL, '宽甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210681, 2, '210681000000', '东港市', 2106, 'dong gang', 'd', NULL, '东港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210682, 2, '210682000000', '凤城市', 2106, 'feng cheng', 'f', NULL, '凤城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210702, 2, '210702000000', '古塔区', 2107, 'gu ta', 'g', NULL, '古塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210703, 2, '210703000000', '凌河区', 2107, 'ling he', 'l', NULL, '凌河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210711, 2, '210711000000', '太和区', 2107, 'tai he', 't', NULL, '太和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210726, 2, '210726000000', '黑山县', 2107, 'hei shan', 'h', NULL, '黑山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210727, 2, '210727000000', '义县', 2107, 'yi xian', 'y', NULL, '义县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210781, 2, '210781000000', '凌海市', 2107, 'ling hai', 'l', NULL, '凌海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210782, 2, '210782000000', '北镇市', 2107, 'bei zhen', 'b', NULL, '北镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210802, 2, '210802000000', '站前区', 2108, 'zhan qian', 'z', NULL, '站前');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210803, 2, '210803000000', '西市区', 2108, 'xi shi', 'x', NULL, '西市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210804, 2, '210804000000', '鲅鱼圈区', 2108, 'ba yu quan', 'b', NULL, '鲅鱼圈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210811, 2, '210811000000', '老边区', 2108, 'lao bian', 'l', NULL, '老边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210881, 2, '210881000000', '盖州市', 2108, 'gai zhou', 'g', NULL, '盖州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210882, 2, '210882000000', '大石桥市', 2108, 'da shi qiao', 'd', NULL, '大石桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210902, 2, '210902000000', '海州区', 2109, 'hai zhou', 'h', NULL, '海州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210903, 2, '210903000000', '新邱区', 2109, 'xin qiu', 'x', NULL, '新邱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210904, 2, '210904000000', '太平区', 2109, 'tai ping', 't', NULL, '太平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210905, 2, '210905000000', '清河门区', 2109, 'qing he men', 'q', NULL, '清河门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210911, 2, '210911000000', '细河区', 2109, 'xi he', 'x', NULL, '细河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210921, 2, '210921000000', '阜新蒙古族自治县', 2109, 'fu xin meng gu zu zi zhi xian', 'f', NULL, '阜新蒙古族自治县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (210922, 2, '210922000000', '彰武县', 2109, 'zhang wu', 'z', NULL, '彰武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211002, 2, '211002000000', '白塔区', 2110, 'bai ta', 'b', NULL, '白塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211003, 2, '211003000000', '文圣区', 2110, 'wen sheng', 'w', NULL, '文圣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211004, 2, '211004000000', '宏伟区', 2110, 'hong wei', 'h', NULL, '宏伟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211005, 2, '211005000000', '弓长岭区', 2110, 'gong chang ling', 'g', NULL, '弓长岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211011, 2, '211011000000', '太子河区', 2110, 'tai zi he', 't', NULL, '太子河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211021, 2, '211021000000', '辽阳县', 2110, 'liao yang xian', 'l', NULL, '辽阳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211081, 2, '211081000000', '灯塔市', 2110, 'deng ta', 'd', NULL, '灯塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211102, 2, '211102000000', '双台子区', 2111, 'shuang tai zi', 's', NULL, '双台子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211103, 2, '211103000000', '兴隆台区', 2111, 'xing long tai', 'x', NULL, '兴隆台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211104, 2, '211104000000', '大洼区', 2111, 'da wa', 'd', NULL, '大洼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211122, 2, '211122000000', '盘山县', 2111, 'pan shan', 'p', NULL, '盘山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211202, 2, '211202000000', '银州区', 2112, 'yin zhou', 'y', NULL, '银州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211204, 2, '211204000000', '清河区', 2112, 'qing he', 'q', NULL, '清河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211221, 2, '211221000000', '铁岭县', 2112, 'tie ling xian', 't', NULL, '铁岭县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211223, 2, '211223000000', '西丰县', 2112, 'xi feng', 'x', NULL, '西丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211224, 2, '211224000000', '昌图县', 2112, 'chang tu', 'c', NULL, '昌图');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211281, 2, '211281000000', '调兵山市', 2112, 'diao bing shan', 'd', NULL, '调兵山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211282, 2, '211282000000', '开原市', 2112, 'kai yuan', 'k', NULL, '开原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211302, 2, '211302000000', '双塔区', 2113, 'shuang ta', 's', NULL, '双塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211303, 2, '211303000000', '龙城区', 2113, 'long cheng', 'l', NULL, '龙城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211321, 2, '211321000000', '朝阳县', 2113, 'chao yang xian', 'c', NULL, '朝阳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211322, 2, '211322000000', '建平县', 2113, 'jian ping', 'j', NULL, '建平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211324, 2, '211324000000', '喀喇沁左翼蒙古族自治县', 2113, 'ka la qin zuo yi', 'k', NULL, '喀喇沁左翼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211381, 2, '211381000000', '北票市', 2113, 'bei piao', 'b', NULL, '北票');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211382, 2, '211382000000', '凌源市', 2113, 'ling yuan', 'l', NULL, '凌源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211402, 2, '211402000000', '连山区', 2114, 'lian shan', 'l', NULL, '连山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211403, 2, '211403000000', '龙港区', 2114, 'long gang', 'l', NULL, '龙港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211404, 2, '211404000000', '南票区', 2114, 'nan piao', 'n', NULL, '南票');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211421, 2, '211421000000', '绥中县', 2114, 'sui zhong', 's', NULL, '绥中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211422, 2, '211422000000', '建昌县', 2114, 'jian chang', 'j', NULL, '建昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (211481, 2, '211481000000', '兴城市', 2114, 'xing cheng', 'x', NULL, '兴城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220102, 2, '220102000000', '南关区', 2201, 'nan guan', 'n', NULL, '南关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220103, 2, '220103000000', '宽城区', 2201, 'kuan cheng', 'k', NULL, '宽城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220104, 2, '220104000000', '朝阳区', 2201, 'chao yang', 'c', NULL, '朝阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220105, 2, '220105000000', '二道区', 2201, 'er dao', 'e', NULL, '二道');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220106, 2, '220106000000', '绿园区', 2201, 'lv yuan', 'l', NULL, '绿园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220112, 2, '220112000000', '双阳区', 2201, 'shuang yang', 's', NULL, '双阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220113, 2, '220113000000', '九台区', 2201, 'jiu tai', 'j', NULL, '九台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220122, 2, '220122000000', '农安县', 2201, 'nong an', 'n', NULL, '农安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220182, 2, '220182000000', '榆树市', 2201, 'yu shu', 'y', NULL, '榆树');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220183, 2, '220183000000', '德惠市', 2201, 'de hui', 'd', NULL, '德惠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220184, 2, '220184000000', '公主岭市', 2201, 'gong zhu ling', 'g', NULL, '公主岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220202, 2, '220202000000', '昌邑区', 2202, 'chang yi', 'c', NULL, '昌邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220203, 2, '220203000000', '龙潭区', 2202, 'long tan', 'l', NULL, '龙潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220204, 2, '220204000000', '船营区', 2202, 'chuan ying', 'c', NULL, '船营');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220211, 2, '220211000000', '丰满区', 2202, 'feng man', 'f', NULL, '丰满');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220221, 2, '220221000000', '永吉县', 2202, 'yong ji', 'y', NULL, '永吉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220281, 2, '220281000000', '蛟河市', 2202, 'jiao he', 'j', NULL, '蛟河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220282, 2, '220282000000', '桦甸市', 2202, 'hua dian', 'h', NULL, '桦甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220283, 2, '220283000000', '舒兰市', 2202, 'shu lan', 's', NULL, '舒兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220284, 2, '220284000000', '磐石市', 2202, 'pan shi', 'p', NULL, '磐石');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220302, 2, '220302000000', '铁西区', 2203, 'tie xi', 't', NULL, '铁西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220303, 2, '220303000000', '铁东区', 2203, 'tie dong', 't', NULL, '铁东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220322, 2, '220322000000', '梨树县', 2203, 'li shu', 'l', NULL, '梨树');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220323, 2, '220323000000', '伊通满族自治县', 2203, 'yi tong', 'y', NULL, '伊通');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220382, 2, '220382000000', '双辽市', 2203, 'shuang liao', 's', NULL, '双辽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220402, 2, '220402000000', '龙山区', 2204, 'long shan', 'l', NULL, '龙山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220403, 2, '220403000000', '西安区', 2204, 'xi an', 'x', NULL, '西安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220421, 2, '220421000000', '东丰县', 2204, 'dong feng', 'd', NULL, '东丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220422, 2, '220422000000', '东辽县', 2204, 'dong liao', 'd', NULL, '东辽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220502, 2, '220502000000', '东昌区', 2205, 'dong chang', 'd', NULL, '东昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220503, 2, '220503000000', '二道江区', 2205, 'er dao jiang', 'e', NULL, '二道江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220521, 2, '220521000000', '通化县', 2205, 'tong hua xian', 't', NULL, '通化县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220523, 2, '220523000000', '辉南县', 2205, 'hui nan', 'h', NULL, '辉南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220524, 2, '220524000000', '柳河县', 2205, 'liu he', 'l', NULL, '柳河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220581, 2, '220581000000', '梅河口市', 2205, 'mei he kou', 'm', NULL, '梅河口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220582, 2, '220582000000', '集安市', 2205, 'ji an', 'j', NULL, '集安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220602, 2, '220602000000', '浑江区', 2206, 'hun jiang', 'h', NULL, '浑江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220605, 2, '220605000000', '江源区', 2206, 'jiang yuan', 'j', NULL, '江源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220621, 2, '220621000000', '抚松县', 2206, 'fu song', 'f', NULL, '抚松');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220622, 2, '220622000000', '靖宇县', 2206, 'jing yu', 'j', NULL, '靖宇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220623, 2, '220623000000', '长白朝鲜族自治县', 2206, 'chang bai', 'c', NULL, '长白');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220681, 2, '220681000000', '临江市', 2206, 'lin jiang', 'l', NULL, '临江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220702, 2, '220702000000', '宁江区', 2207, 'ning jiang', 'n', NULL, '宁江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220721, 2, '220721000000', '前郭尔罗斯蒙古族自治县', 2207, 'qian guo er luo si', 'q', NULL, '前郭尔罗斯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220722, 2, '220722000000', '长岭县', 2207, 'chang ling', 'c', NULL, '长岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220723, 2, '220723000000', '乾安县', 2207, 'qian an', 'q', NULL, '乾安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220781, 2, '220781000000', '扶余市', 2207, 'fu yu', 'f', NULL, '扶余');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220802, 2, '220802000000', '洮北区', 2208, 'tao bei', 't', NULL, '洮北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220821, 2, '220821000000', '镇赉县', 2208, 'zhen lai', 'z', NULL, '镇赉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220822, 2, '220822000000', '通榆县', 2208, 'tong yu', 't', NULL, '通榆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220881, 2, '220881000000', '洮南市', 2208, 'tao nan', 't', NULL, '洮南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (220882, 2, '220882000000', '大安市', 2208, 'da an', 'd', NULL, '大安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222401, 2, '222401000000', '延吉市', 2224, 'yan ji', 'y', NULL, '延吉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222402, 2, '222402000000', '图们市', 2224, 'tu men', 't', NULL, '图们');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222403, 2, '222403000000', '敦化市', 2224, 'dun hua', 'd', NULL, '敦化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222404, 2, '222404000000', '珲春市', 2224, 'hun chun', 'h', NULL, '珲春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222405, 2, '222405000000', '龙井市', 2224, 'long jing', 'l', NULL, '龙井');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222406, 2, '222406000000', '和龙市', 2224, 'he long', 'h', NULL, '和龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222424, 2, '222424000000', '汪清县', 2224, 'wang qing', 'w', NULL, '汪清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (222426, 2, '222426000000', '安图县', 2224, 'an tu', 'a', NULL, '安图');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230102, 2, '230102000000', '道里区', 2301, 'dao li', 'd', NULL, '道里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230103, 2, '230103000000', '南岗区', 2301, 'nan gang', 'n', NULL, '南岗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230104, 2, '230104000000', '道外区', 2301, 'dao wai', 'd', NULL, '道外');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230108, 2, '230108000000', '平房区', 2301, 'ping fang', 'p', NULL, '平房');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230109, 2, '230109000000', '松北区', 2301, 'song bei', 's', NULL, '松北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230110, 2, '230110000000', '香坊区', 2301, 'xiang fang', 'x', NULL, '香坊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230111, 2, '230111000000', '呼兰区', 2301, 'hu lan', 'h', NULL, '呼兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230112, 2, '230112000000', '阿城区', 2301, 'a cheng', 'a', NULL, '阿城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230113, 2, '230113000000', '双城区', 2301, 'shuang cheng', 's', NULL, '双城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230123, 2, '230123000000', '依兰县', 2301, 'yi lan', 'y', NULL, '依兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230124, 2, '230124000000', '方正县', 2301, 'fang zheng', 'f', NULL, '方正');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230125, 2, '230125000000', '宾县', 2301, 'bin xian', 'b', NULL, '宾县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230126, 2, '230126000000', '巴彦县', 2301, 'ba yan', 'b', NULL, '巴彦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230127, 2, '230127000000', '木兰县', 2301, 'mu lan', 'm', NULL, '木兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230128, 2, '230128000000', '通河县', 2301, 'tong he', 't', NULL, '通河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230129, 2, '230129000000', '延寿县', 2301, 'yan shou', 'y', NULL, '延寿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230183, 2, '230183000000', '尚志市', 2301, 'shang zhi', 's', NULL, '尚志');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230184, 2, '230184000000', '五常市', 2301, 'wu chang', 'w', NULL, '五常');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230202, 2, '230202000000', '龙沙区', 2302, 'long sha', 'l', NULL, '龙沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230203, 2, '230203000000', '建华区', 2302, 'jian hua', 'j', NULL, '建华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230204, 2, '230204000000', '铁锋区', 2302, 'tie feng', 't', NULL, '铁锋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230205, 2, '230205000000', '昂昂溪区', 2302, 'ang ang xi', 'a', NULL, '昂昂溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230206, 2, '230206000000', '富拉尔基区', 2302, 'fu la er ji qu', 'f', NULL, '富拉尔基区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230207, 2, '230207000000', '碾子山区', 2302, 'nian zi shan', 'n', NULL, '碾子山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230208, 2, '230208000000', '梅里斯达斡尔族区', 2302, 'mei li si', 'm', NULL, '梅里斯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230221, 2, '230221000000', '龙江县', 2302, 'long jiang', 'l', NULL, '龙江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230223, 2, '230223000000', '依安县', 2302, 'yi an', 'y', NULL, '依安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230224, 2, '230224000000', '泰来县', 2302, 'tai lai', 't', NULL, '泰来');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230225, 2, '230225000000', '甘南县', 2302, 'gan nan', 'g', NULL, '甘南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230227, 2, '230227000000', '富裕县', 2302, 'fu yu', 'f', NULL, '富裕');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230229, 2, '230229000000', '克山县', 2302, 'ke shan', 'k', NULL, '克山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230230, 2, '230230000000', '克东县', 2302, 'ke dong', 'k', NULL, '克东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230231, 2, '230231000000', '拜泉县', 2302, 'bai quan', 'b', NULL, '拜泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230281, 2, '230281000000', '讷河市', 2302, 'ne he', 'n', NULL, '讷河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230302, 2, '230302000000', '鸡冠区', 2303, 'ji guan', 'j', NULL, '鸡冠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230303, 2, '230303000000', '恒山区', 2303, 'heng shan', 'h', NULL, '恒山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230304, 2, '230304000000', '滴道区', 2303, 'di dao', 'd', NULL, '滴道');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230305, 2, '230305000000', '梨树区', 2303, 'li shu', 'l', NULL, '梨树');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230306, 2, '230306000000', '城子河区', 2303, 'cheng zi he', 'c', NULL, '城子河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230307, 2, '230307000000', '麻山区', 2303, 'ma shan', 'm', NULL, '麻山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230321, 2, '230321000000', '鸡东县', 2303, 'ji dong', 'j', NULL, '鸡东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230381, 2, '230381000000', '虎林市', 2303, 'hu lin', 'h', NULL, '虎林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230382, 2, '230382000000', '密山市', 2303, 'mi shan', 'm', NULL, '密山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230402, 2, '230402000000', '向阳区', 2304, 'xiang yang', 'x', NULL, '向阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230403, 2, '230403000000', '工农区', 2304, 'gong nong', 'g', NULL, '工农');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230404, 2, '230404000000', '南山区', 2304, 'nan shan', 'n', NULL, '南山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230405, 2, '230405000000', '兴安区', 2304, 'xing an', 'x', NULL, '兴安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230406, 2, '230406000000', '东山区', 2304, 'dong shan', 'd', NULL, '东山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230407, 2, '230407000000', '兴山区', 2304, 'xing shan', 'x', NULL, '兴山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230421, 2, '230421000000', '萝北县', 2304, 'luo bei', 'l', NULL, '萝北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230422, 2, '230422000000', '绥滨县', 2304, 'sui bin', 's', NULL, '绥滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230502, 2, '230502000000', '尖山区', 2305, 'jian shan', 'j', NULL, '尖山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230503, 2, '230503000000', '岭东区', 2305, 'ling dong', 'l', NULL, '岭东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230505, 2, '230505000000', '四方台区', 2305, 'si fang tai', 's', NULL, '四方台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230506, 2, '230506000000', '宝山区', 2305, 'bao shan', 'b', NULL, '宝山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230521, 2, '230521000000', '集贤县', 2305, 'ji xian', 'j', NULL, '集贤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230522, 2, '230522000000', '友谊县', 2305, 'you yi', 'y', NULL, '友谊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230523, 2, '230523000000', '宝清县', 2305, 'bao qing', 'b', NULL, '宝清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230524, 2, '230524000000', '饶河县', 2305, 'rao he', 'r', NULL, '饶河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230602, 2, '230602000000', '萨尔图区', 2306, 'sa er tu', 's', NULL, '萨尔图');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230603, 2, '230603000000', '龙凤区', 2306, 'long feng', 'l', NULL, '龙凤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230604, 2, '230604000000', '让胡路区', 2306, 'rang hu lu', 'r', NULL, '让胡路');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230605, 2, '230605000000', '红岗区', 2306, 'hong gang', 'h', NULL, '红岗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230606, 2, '230606000000', '大同区', 2306, 'da tong', 'd', NULL, '大同');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230621, 2, '230621000000', '肇州县', 2306, 'zhao zhou', 'z', NULL, '肇州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230622, 2, '230622000000', '肇源县', 2306, 'zhao yuan', 'z', NULL, '肇源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230623, 2, '230623000000', '林甸县', 2306, 'lin dian', 'l', NULL, '林甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230624, 2, '230624000000', '杜尔伯特蒙古族自治县', 2306, 'du er bo te', 'd', NULL, '杜尔伯特');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230717, 2, '230717000000', '伊美区', 2307, 'yi mei', 'y', NULL, '伊美');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230718, 2, '230718000000', '乌翠区', 2307, 'wu cui', 'w', NULL, '乌翠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230719, 2, '230719000000', '友好区', 2307, 'you hao', 'y', NULL, '友好');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230722, 2, '230722000000', '嘉荫县', 2307, 'jia yin', 'j', NULL, '嘉荫');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230723, 2, '230723000000', '汤旺县', 2307, 'tang wang', 't', NULL, '汤旺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230724, 2, '230724000000', '丰林县', 2307, 'feng lin', 'f', NULL, '丰林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230725, 2, '230725000000', '大箐山县', 2307, 'da qing shan', 'd', NULL, '大箐山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230726, 2, '230726000000', '南岔县', 2307, 'nan cha', 'n', NULL, '南岔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230751, 2, '230751000000', '金林区', 2307, 'jin lin', 'j', NULL, '金林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230781, 2, '230781000000', '铁力市', 2307, 'tie li', 't', NULL, '铁力');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230803, 2, '230803000000', '向阳区', 2308, 'xiang yang', 'x', NULL, '向阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230804, 2, '230804000000', '前进区', 2308, 'qian jin', 'q', NULL, '前进');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230805, 2, '230805000000', '东风区', 2308, 'dong feng', 'd', NULL, '东风');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230811, 2, '230811000000', '郊区', 2308, 'jiao qu', 'j', NULL, '郊区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230822, 2, '230822000000', '桦南县', 2308, 'hua nan', 'h', NULL, '桦南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230826, 2, '230826000000', '桦川县', 2308, 'hua chuan', 'h', NULL, '桦川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230828, 2, '230828000000', '汤原县', 2308, 'tang yuan', 't', NULL, '汤原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230881, 2, '230881000000', '同江市', 2308, 'tong jiang', 't', NULL, '同江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230882, 2, '230882000000', '富锦市', 2308, 'fu jin', 'f', NULL, '富锦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230883, 2, '230883000000', '抚远市', 2308, 'fu yuan', 'f', NULL, '抚远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230902, 2, '230902000000', '新兴区', 2309, 'xin xing', 'x', NULL, '新兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230903, 2, '230903000000', '桃山区', 2309, 'tao shan', 't', NULL, '桃山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230904, 2, '230904000000', '茄子河区', 2309, 'qie zi he', 'q', NULL, '茄子河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (230921, 2, '230921000000', '勃利县', 2309, 'bo li', 'b', NULL, '勃利');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231002, 2, '231002000000', '东安区', 2310, 'dong an', 'd', NULL, '东安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231003, 2, '231003000000', '阳明区', 2310, 'yang ming', 'y', NULL, '阳明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231004, 2, '231004000000', '爱民区', 2310, 'ai min', 'a', NULL, '爱民');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231005, 2, '231005000000', '西安区', 2310, 'xi an', 'x', NULL, '西安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231025, 2, '231025000000', '林口县', 2310, 'lin kou', 'l', NULL, '林口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231081, 2, '231081000000', '绥芬河市', 2310, 'sui fen he', 's', NULL, '绥芬河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231083, 2, '231083000000', '海林市', 2310, 'hai lin', 'h', NULL, '海林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231084, 2, '231084000000', '宁安市', 2310, 'ning an', 'n', NULL, '宁安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231085, 2, '231085000000', '穆棱市', 2310, 'mu ling', 'm', NULL, '穆棱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231086, 2, '231086000000', '东宁市', 2310, 'dong ning', 'd', NULL, '东宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231102, 2, '231102000000', '爱辉区', 2311, 'ai hui', 'a', NULL, '爱辉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231123, 2, '231123000000', '逊克县', 2311, 'xun ke', 'x', NULL, '逊克');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231124, 2, '231124000000', '孙吴县', 2311, 'sun wu', 's', NULL, '孙吴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231181, 2, '231181000000', '北安市', 2311, 'bei an', 'b', NULL, '北安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231182, 2, '231182000000', '五大连池市', 2311, 'wu da lian chi', 'w', NULL, '五大连池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231183, 2, '231183000000', '嫩江市', 2311, 'nen jiang', 'n', NULL, '嫩江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231202, 2, '231202000000', '北林区', 2312, 'bei lin', 'b', NULL, '北林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231221, 2, '231221000000', '望奎县', 2312, 'wang kui', 'w', NULL, '望奎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231222, 2, '231222000000', '兰西县', 2312, 'lan xi', 'l', NULL, '兰西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231223, 2, '231223000000', '青冈县', 2312, 'qing gang', 'q', NULL, '青冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231224, 2, '231224000000', '庆安县', 2312, 'qing an', 'q', NULL, '庆安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231225, 2, '231225000000', '明水县', 2312, 'ming shui', 'm', NULL, '明水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231226, 2, '231226000000', '绥棱县', 2312, 'sui ling', 's', NULL, '绥棱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231281, 2, '231281000000', '安达市', 2312, 'an da', 'a', NULL, '安达');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231282, 2, '231282000000', '肇东市', 2312, 'zhao dong', 'z', NULL, '肇东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (231283, 2, '231283000000', '海伦市', 2312, 'hai lun', 'h', NULL, '海伦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (232701, 2, '232701000000', '漠河市', 2327, 'mo he', 'm', NULL, '漠河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (232721, 2, '232721000000', '呼玛县', 2327, 'hu ma', 'h', NULL, '呼玛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (232722, 2, '232722000000', '塔河县', 2327, 'ta he', 't', NULL, '塔河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (232761, 2, '232761000000', '加格达奇区', 2327, 'jia ge da qi qu', 'j', NULL, '加格达奇区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310101, 2, '310101000000', '黄浦区', 3101, 'huang pu', 'h', NULL, '黄浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310104, 2, '310104000000', '徐汇区', 3101, 'xu hui', 'x', NULL, '徐汇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310105, 2, '310105000000', '长宁区', 3101, 'chang ning', 'c', NULL, '长宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310106, 2, '310106000000', '静安区', 3101, 'jing an', 'j', NULL, '静安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310107, 2, '310107000000', '普陀区', 3101, 'pu tuo', 'p', NULL, '普陀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310109, 2, '310109000000', '虹口区', 3101, 'hong kou', 'h', NULL, '虹口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310110, 2, '310110000000', '杨浦区', 3101, 'yang pu', 'y', NULL, '杨浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310112, 2, '310112000000', '闵行区', 3101, 'min hang', 'm', NULL, '闵行');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310113, 2, '310113000000', '宝山区', 3101, 'bao shan', 'b', NULL, '宝山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310114, 2, '310114000000', '嘉定区', 3101, 'jia ding', 'j', NULL, '嘉定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310115, 2, '310115000000', '浦东新区', 3101, 'pu dong xin qu', 'p', NULL, '浦东新区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310116, 2, '310116000000', '金山区', 3101, 'jin shan', 'j', NULL, '金山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310117, 2, '310117000000', '松江区', 3101, 'song jiang', 's', NULL, '松江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310118, 2, '310118000000', '青浦区', 3101, 'qing pu', 'q', NULL, '青浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310120, 2, '310120000000', '奉贤区', 3101, 'feng xian', 'f', NULL, '奉贤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (310151, 2, '310151000000', '崇明区', 3101, 'chong ming', 'c', NULL, '崇明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320102, 2, '320102000000', '玄武区', 3201, 'xuan wu', 'x', NULL, '玄武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320104, 2, '320104000000', '秦淮区', 3201, 'qin huai', 'q', NULL, '秦淮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320105, 2, '320105000000', '建邺区', 3201, 'jian ye', 'j', NULL, '建邺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320106, 2, '320106000000', '鼓楼区', 3201, 'gu lou', 'g', NULL, '鼓楼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320111, 2, '320111000000', '浦口区', 3201, 'pu kou', 'p', NULL, '浦口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320113, 2, '320113000000', '栖霞区', 3201, 'qi xia', 'q', NULL, '栖霞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320114, 2, '320114000000', '雨花台区', 3201, 'yu hua tai', 'y', NULL, '雨花台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320115, 2, '320115000000', '江宁区', 3201, 'jiang ning', 'j', NULL, '江宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320116, 2, '320116000000', '六合区', 3201, 'lu he', 'l', NULL, '六合');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320117, 2, '320117000000', '溧水区', 3201, 'li shui', 'l', NULL, '溧水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320118, 2, '320118000000', '高淳区', 3201, 'gao chun', 'g', NULL, '高淳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320205, 2, '320205000000', '锡山区', 3202, 'xi shan', 'x', NULL, '锡山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320206, 2, '320206000000', '惠山区', 3202, 'hui shan', 'h', NULL, '惠山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320211, 2, '320211000000', '滨湖区', 3202, 'bin hu', 'b', NULL, '滨湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320213, 2, '320213000000', '梁溪区', 3202, 'liang xi', 'l', NULL, '梁溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320214, 2, '320214000000', '新吴区', 3202, 'xin wu', 'x', NULL, '新吴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320281, 2, '320281000000', '江阴市', 3202, 'jiang yin', 'j', NULL, '江阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320282, 2, '320282000000', '宜兴市', 3202, 'yi xing', 'y', NULL, '宜兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320302, 2, '320302000000', '鼓楼区', 3203, 'gu lou', 'g', NULL, '鼓楼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320303, 2, '320303000000', '云龙区', 3203, 'yun long', 'y', NULL, '云龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320305, 2, '320305000000', '贾汪区', 3203, 'jia wang', 'j', NULL, '贾汪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320311, 2, '320311000000', '泉山区', 3203, 'quan shan', 'q', NULL, '泉山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320312, 2, '320312000000', '铜山区', 3203, 'tong shan', 't', NULL, '铜山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320321, 2, '320321000000', '丰县', 3203, 'feng xian', 'f', NULL, '丰县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320322, 2, '320322000000', '沛县', 3203, 'pei xian', 'p', NULL, '沛县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320324, 2, '320324000000', '睢宁县', 3203, 'sui ning', 's', NULL, '睢宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320381, 2, '320381000000', '新沂市', 3203, 'xin yi', 'x', NULL, '新沂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320382, 2, '320382000000', '邳州市', 3203, 'pi zhou', 'p', NULL, '邳州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320402, 2, '320402000000', '天宁区', 3204, 'tian ning', 't', NULL, '天宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320404, 2, '320404000000', '钟楼区', 3204, 'zhong lou', 'z', NULL, '钟楼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320411, 2, '320411000000', '新北区', 3204, 'xin bei', 'x', NULL, '新北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320412, 2, '320412000000', '武进区', 3204, 'wu jin', 'w', NULL, '武进');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320413, 2, '320413000000', '金坛区', 3204, 'jin tan', 'j', NULL, '金坛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320481, 2, '320481000000', '溧阳市', 3204, 'li yang', 'l', NULL, '溧阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320505, 2, '320505000000', '虎丘区', 3205, 'hu qiu', 'h', NULL, '虎丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320506, 2, '320506000000', '吴中区', 3205, 'wu zhong', 'w', NULL, '吴中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320507, 2, '320507000000', '相城区', 3205, 'xiang cheng', 'x', NULL, '相城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320508, 2, '320508000000', '姑苏区', 3205, 'gu su', 'g', NULL, '姑苏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320509, 2, '320509000000', '吴江区', 3205, 'wu jiang', 'w', NULL, '吴江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320581, 2, '320581000000', '常熟市', 3205, 'chang shu', 'c', NULL, '常熟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320582, 2, '320582000000', '张家港市', 3205, 'zhang jia gang', 'z', NULL, '张家港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320583, 2, '320583000000', '昆山市', 3205, 'kun shan', 'k', NULL, '昆山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320585, 2, '320585000000', '太仓市', 3205, 'tai cang', 't', NULL, '太仓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320612, 2, '320612000000', '通州区', 3206, 'tong zhou', 't', NULL, '通州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320613, 2, '320613000000', '崇川区', 3206, 'chong chuan', 'c', NULL, '崇川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320614, 2, '320614000000', '海门区', 3206, 'hai men', 'h', NULL, '海门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320623, 2, '320623000000', '如东县', 3206, 'ru dong', 'r', NULL, '如东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320681, 2, '320681000000', '启东市', 3206, 'qi dong', 'q', NULL, '启东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320682, 2, '320682000000', '如皋市', 3206, 'ru gao', 'r', NULL, '如皋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320685, 2, '320685000000', '海安市', 3206, 'hai an', 'h', NULL, '海安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320703, 2, '320703000000', '连云区', 3207, 'lian yun', 'l', NULL, '连云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320706, 2, '320706000000', '海州区', 3207, 'hai zhou', 'h', NULL, '海州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320707, 2, '320707000000', '赣榆区', 3207, 'gan yu', 'g', NULL, '赣榆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320722, 2, '320722000000', '东海县', 3207, 'dong hai', 'd', NULL, '东海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320723, 2, '320723000000', '灌云县', 3207, 'guan yun', 'g', NULL, '灌云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320724, 2, '320724000000', '灌南县', 3207, 'guan nan', 'g', NULL, '灌南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320803, 2, '320803000000', '淮安区', 3208, 'huai an qu', 'h', NULL, '淮安区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320804, 2, '320804000000', '淮阴区', 3208, 'huai yin', 'h', NULL, '淮阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320812, 2, '320812000000', '清江浦区', 3208, 'qing jiang pu', 'q', NULL, '清江浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320813, 2, '320813000000', '洪泽区', 3208, 'hong ze', 'h', NULL, '洪泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320826, 2, '320826000000', '涟水县', 3208, 'lian shui', 'l', NULL, '涟水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320830, 2, '320830000000', '盱眙县', 3208, 'xu yi', 'x', NULL, '盱眙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320831, 2, '320831000000', '金湖县', 3208, 'jin hu', 'j', NULL, '金湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320902, 2, '320902000000', '亭湖区', 3209, 'ting hu', 't', NULL, '亭湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320903, 2, '320903000000', '盐都区', 3209, 'yan du', 'y', NULL, '盐都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320904, 2, '320904000000', '大丰区', 3209, 'da feng', 'd', NULL, '大丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320921, 2, '320921000000', '响水县', 3209, 'xiang shui', 'x', NULL, '响水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320922, 2, '320922000000', '滨海县', 3209, 'bin hai', 'b', NULL, '滨海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320923, 2, '320923000000', '阜宁县', 3209, 'fu ning', 'f', NULL, '阜宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320924, 2, '320924000000', '射阳县', 3209, 'she yang', 's', NULL, '射阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320925, 2, '320925000000', '建湖县', 3209, 'jian hu', 'j', NULL, '建湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (320981, 2, '320981000000', '东台市', 3209, 'dong tai', 'd', NULL, '东台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321002, 2, '321002000000', '广陵区', 3210, 'guang ling', 'g', NULL, '广陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321003, 2, '321003000000', '邗江区', 3210, 'han jiang', 'h', NULL, '邗江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321012, 2, '321012000000', '江都区', 3210, 'jiang du', 'j', NULL, '江都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321023, 2, '321023000000', '宝应县', 3210, 'bao ying', 'b', NULL, '宝应');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321081, 2, '321081000000', '仪征市', 3210, 'yi zheng', 'y', NULL, '仪征');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321084, 2, '321084000000', '高邮市', 3210, 'gao you', 'g', NULL, '高邮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321102, 2, '321102000000', '京口区', 3211, 'jing kou', 'j', NULL, '京口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321111, 2, '321111000000', '润州区', 3211, 'run zhou', 'r', NULL, '润州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321112, 2, '321112000000', '丹徒区', 3211, 'dan tu', 'd', NULL, '丹徒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321181, 2, '321181000000', '丹阳市', 3211, 'dan yang', 'd', NULL, '丹阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321182, 2, '321182000000', '扬中市', 3211, 'yang zhong', 'y', NULL, '扬中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321183, 2, '321183000000', '句容市', 3211, 'ju rong', 'j', NULL, '句容');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321202, 2, '321202000000', '海陵区', 3212, 'hai ling', 'h', NULL, '海陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321203, 2, '321203000000', '高港区', 3212, 'gao gang', 'g', NULL, '高港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321204, 2, '321204000000', '姜堰区', 3212, 'jiang yan', 'j', NULL, '姜堰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321281, 2, '321281000000', '兴化市', 3212, 'xing hua', 'x', NULL, '兴化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321282, 2, '321282000000', '靖江市', 3212, 'jing jiang', 'j', NULL, '靖江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321283, 2, '321283000000', '泰兴市', 3212, 'tai xing', 't', NULL, '泰兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321302, 2, '321302000000', '宿城区', 3213, 'su cheng', 's', NULL, '宿城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321311, 2, '321311000000', '宿豫区', 3213, 'su yu', 's', NULL, '宿豫');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321322, 2, '321322000000', '沭阳县', 3213, 'shu yang', 's', NULL, '沭阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321323, 2, '321323000000', '泗阳县', 3213, 'si yang', 's', NULL, '泗阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (321324, 2, '321324000000', '泗洪县', 3213, 'si hong', 's', NULL, '泗洪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330102, 2, '330102000000', '上城区', 3301, 'shang cheng', 's', NULL, '上城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330105, 2, '330105000000', '拱墅区', 3301, 'gong shu', 'g', NULL, '拱墅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330106, 2, '330106000000', '西湖区', 3301, 'xi hu', 'x', NULL, '西湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330108, 2, '330108000000', '滨江区', 3301, 'bin jiang', 'b', NULL, '滨江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330109, 2, '330109000000', '萧山区', 3301, 'xiao shan', 'x', NULL, '萧山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330110, 2, '330110000000', '余杭区', 3301, 'yu hang', 'y', NULL, '余杭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330111, 2, '330111000000', '富阳区', 3301, 'fu yang', 'f', NULL, '富阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330112, 2, '330112000000', '临安区', 3301, 'lin an', 'l', NULL, '临安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330113, 2, '330113000000', '临平区', 3301, 'lin ping', 'l', NULL, '临平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330114, 2, '330114000000', '钱塘区', 3301, 'qian tang', 'q', NULL, '钱塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330122, 2, '330122000000', '桐庐县', 3301, 'tong lu', 't', NULL, '桐庐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330127, 2, '330127000000', '淳安县', 3301, 'chun an', 'c', NULL, '淳安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330182, 2, '330182000000', '建德市', 3301, 'jian de', 'j', NULL, '建德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330203, 2, '330203000000', '海曙区', 3302, 'hai shu', 'h', NULL, '海曙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330205, 2, '330205000000', '江北区', 3302, 'jiang bei', 'j', NULL, '江北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330206, 2, '330206000000', '北仑区', 3302, 'bei lun', 'b', NULL, '北仑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330211, 2, '330211000000', '镇海区', 3302, 'zhen hai', 'z', NULL, '镇海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330212, 2, '330212000000', '鄞州区', 3302, 'yin zhou', 'y', NULL, '鄞州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330213, 2, '330213000000', '奉化区', 3302, 'feng hua', 'f', NULL, '奉化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330225, 2, '330225000000', '象山县', 3302, 'xiang shan', 'x', NULL, '象山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330226, 2, '330226000000', '宁海县', 3302, 'ning hai', 'n', NULL, '宁海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330281, 2, '330281000000', '余姚市', 3302, 'yu yao', 'y', NULL, '余姚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330282, 2, '330282000000', '慈溪市', 3302, 'ci xi', 'c', NULL, '慈溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330302, 2, '330302000000', '鹿城区', 3303, 'lu cheng', 'l', NULL, '鹿城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330303, 2, '330303000000', '龙湾区', 3303, 'long wan', 'l', NULL, '龙湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330304, 2, '330304000000', '瓯海区', 3303, 'ou hai', 'o', NULL, '瓯海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330305, 2, '330305000000', '洞头区', 3303, 'dong tou', 'd', NULL, '洞头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330324, 2, '330324000000', '永嘉县', 3303, 'yong jia', 'y', NULL, '永嘉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330326, 2, '330326000000', '平阳县', 3303, 'ping yang', 'p', NULL, '平阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330327, 2, '330327000000', '苍南县', 3303, 'cang nan', 'c', NULL, '苍南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330328, 2, '330328000000', '文成县', 3303, 'wen cheng', 'w', NULL, '文成');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330329, 2, '330329000000', '泰顺县', 3303, 'tai shun', 't', NULL, '泰顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330381, 2, '330381000000', '瑞安市', 3303, 'rui an', 'r', NULL, '瑞安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330382, 2, '330382000000', '乐清市', 3303, 'yue qing', 'y', NULL, '乐清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330383, 2, '330383000000', '龙港市', 3303, 'long gang', 'l', NULL, '龙港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330402, 2, '330402000000', '南湖区', 3304, 'nan hu', 'n', NULL, '南湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330411, 2, '330411000000', '秀洲区', 3304, 'xiu zhou', 'x', NULL, '秀洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330421, 2, '330421000000', '嘉善县', 3304, 'jia shan', 'j', NULL, '嘉善');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330424, 2, '330424000000', '海盐县', 3304, 'hai yan', 'h', NULL, '海盐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330481, 2, '330481000000', '海宁市', 3304, 'hai ning', 'h', NULL, '海宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330482, 2, '330482000000', '平湖市', 3304, 'ping hu', 'p', NULL, '平湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330483, 2, '330483000000', '桐乡市', 3304, 'tong xiang', 't', NULL, '桐乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330502, 2, '330502000000', '吴兴区', 3305, 'wu xing', 'w', NULL, '吴兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330503, 2, '330503000000', '南浔区', 3305, 'nan xun', 'n', NULL, '南浔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330521, 2, '330521000000', '德清县', 3305, 'de qing', 'd', NULL, '德清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330522, 2, '330522000000', '长兴县', 3305, 'chang xing', 'c', NULL, '长兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330523, 2, '330523000000', '安吉县', 3305, 'an ji', 'a', NULL, '安吉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330602, 2, '330602000000', '越城区', 3306, 'yue cheng', 'y', NULL, '越城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330603, 2, '330603000000', '柯桥区', 3306, 'ke qiao', 'k', NULL, '柯桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330604, 2, '330604000000', '上虞区', 3306, 'shang yu', 's', NULL, '上虞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330624, 2, '330624000000', '新昌县', 3306, 'xin chang', 'x', NULL, '新昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330681, 2, '330681000000', '诸暨市', 3306, 'zhu ji', 'z', NULL, '诸暨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330683, 2, '330683000000', '嵊州市', 3306, 'sheng zhou', 's', NULL, '嵊州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330702, 2, '330702000000', '婺城区', 3307, 'wu cheng', 'w', NULL, '婺城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330703, 2, '330703000000', '金东区', 3307, 'jin dong', 'j', NULL, '金东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330723, 2, '330723000000', '武义县', 3307, 'wu yi', 'w', NULL, '武义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330726, 2, '330726000000', '浦江县', 3307, 'pu jiang', 'p', NULL, '浦江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330727, 2, '330727000000', '磐安县', 3307, 'pan an', 'p', NULL, '磐安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330781, 2, '330781000000', '兰溪市', 3307, 'lan xi', 'l', NULL, '兰溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330782, 2, '330782000000', '义乌市', 3307, 'yi wu', 'y', NULL, '义乌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330783, 2, '330783000000', '东阳市', 3307, 'dong yang', 'd', NULL, '东阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330784, 2, '330784000000', '永康市', 3307, 'yong kang', 'y', NULL, '永康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330802, 2, '330802000000', '柯城区', 3308, 'ke cheng', 'k', NULL, '柯城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330803, 2, '330803000000', '衢江区', 3308, 'qu jiang', 'q', NULL, '衢江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330822, 2, '330822000000', '常山县', 3308, 'chang shan', 'c', NULL, '常山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330824, 2, '330824000000', '开化县', 3308, 'kai hua', 'k', NULL, '开化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330825, 2, '330825000000', '龙游县', 3308, 'long you', 'l', NULL, '龙游');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330881, 2, '330881000000', '江山市', 3308, 'jiang shan', 'j', NULL, '江山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330902, 2, '330902000000', '定海区', 3309, 'ding hai', 'd', NULL, '定海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330903, 2, '330903000000', '普陀区', 3309, 'pu tuo', 'p', NULL, '普陀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330921, 2, '330921000000', '岱山县', 3309, 'dai shan', 'd', NULL, '岱山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (330922, 2, '330922000000', '嵊泗县', 3309, 'sheng si', 's', NULL, '嵊泗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331002, 2, '331002000000', '椒江区', 3310, 'jiao jiang', 'j', NULL, '椒江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331003, 2, '331003000000', '黄岩区', 3310, 'huang yan', 'h', NULL, '黄岩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331004, 2, '331004000000', '路桥区', 3310, 'lu qiao', 'l', NULL, '路桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331022, 2, '331022000000', '三门县', 3310, 'san men', 's', NULL, '三门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331023, 2, '331023000000', '天台县', 3310, 'tian tai', 't', NULL, '天台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331024, 2, '331024000000', '仙居县', 3310, 'xian ju', 'x', NULL, '仙居');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331081, 2, '331081000000', '温岭市', 3310, 'wen ling', 'w', NULL, '温岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331082, 2, '331082000000', '临海市', 3310, 'lin hai', 'l', NULL, '临海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331083, 2, '331083000000', '玉环市', 3310, 'yu huan', 'y', NULL, '玉环');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331102, 2, '331102000000', '莲都区', 3311, 'lian du', 'l', NULL, '莲都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331121, 2, '331121000000', '青田县', 3311, 'qing tian', 'q', NULL, '青田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331122, 2, '331122000000', '缙云县', 3311, 'jin yun', 'j', NULL, '缙云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331123, 2, '331123000000', '遂昌县', 3311, 'sui chang', 's', NULL, '遂昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331124, 2, '331124000000', '松阳县', 3311, 'song yang', 's', NULL, '松阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331125, 2, '331125000000', '云和县', 3311, 'yun he', 'y', NULL, '云和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331126, 2, '331126000000', '庆元县', 3311, 'qing yuan', 'q', NULL, '庆元');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331127, 2, '331127000000', '景宁畲族自治县', 3311, 'jing ning', 'j', NULL, '景宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (331181, 2, '331181000000', '龙泉市', 3311, 'long quan', 'l', NULL, '龙泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340102, 2, '340102000000', '瑶海区', 3401, 'yao hai', 'y', NULL, '瑶海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340103, 2, '340103000000', '庐阳区', 3401, 'lu yang', 'l', NULL, '庐阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340104, 2, '340104000000', '蜀山区', 3401, 'shu shan', 's', NULL, '蜀山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340111, 2, '340111000000', '包河区', 3401, 'bao he', 'b', NULL, '包河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340121, 2, '340121000000', '长丰县', 3401, 'chang feng', 'c', NULL, '长丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340122, 2, '340122000000', '肥东县', 3401, 'fei dong', 'f', NULL, '肥东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340123, 2, '340123000000', '肥西县', 3401, 'fei xi', 'f', NULL, '肥西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340124, 2, '340124000000', '庐江县', 3401, 'lu jiang', 'l', NULL, '庐江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340181, 2, '340181000000', '巢湖市', 3401, 'chao hu', 'c', NULL, '巢湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340202, 2, '340202000000', '镜湖区', 3402, 'jing hu', 'j', NULL, '镜湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340207, 2, '340207000000', '鸠江区', 3402, 'jiu jiang', 'j', NULL, '鸠江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340209, 2, '340209000000', '弋江区', 3402, 'yi jiang', 'y', NULL, '弋江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340210, 2, '340210000000', '湾沚区', 3402, 'wan zhi', 'w', NULL, '湾沚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340212, 2, '340212000000', '繁昌区', 3402, 'fan chang', 'f', NULL, '繁昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340223, 2, '340223000000', '南陵县', 3402, 'nan ling', 'n', NULL, '南陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340281, 2, '340281000000', '无为市', 3402, 'wu wei', 'w', NULL, '无为');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340302, 2, '340302000000', '龙子湖区', 3403, 'long zi hu', 'l', NULL, '龙子湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340303, 2, '340303000000', '蚌山区', 3403, 'beng shan', 'b', NULL, '蚌山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340304, 2, '340304000000', '禹会区', 3403, 'yu hui', 'y', NULL, '禹会');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340311, 2, '340311000000', '淮上区', 3403, 'huai shang', 'h', NULL, '淮上');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340321, 2, '340321000000', '怀远县', 3403, 'huai yuan', 'h', NULL, '怀远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340322, 2, '340322000000', '五河县', 3403, 'wu he', 'w', NULL, '五河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340323, 2, '340323000000', '固镇县', 3403, 'gu zhen', 'g', NULL, '固镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340402, 2, '340402000000', '大通区', 3404, 'da tong', 'd', NULL, '大通');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340403, 2, '340403000000', '田家庵区', 3404, 'tian jia an', 't', NULL, '田家庵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340404, 2, '340404000000', '谢家集区', 3404, 'xie jia ji', 'x', NULL, '谢家集');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340405, 2, '340405000000', '八公山区', 3404, 'ba gong shan', 'b', NULL, '八公山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340406, 2, '340406000000', '潘集区', 3404, 'pan ji', 'p', NULL, '潘集');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340421, 2, '340421000000', '凤台县', 3404, 'feng tai', 'f', NULL, '凤台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340422, 2, '340422000000', '寿县', 3404, 'shou xian', 's', NULL, '寿县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340503, 2, '340503000000', '花山区', 3405, 'hua shan', 'h', NULL, '花山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340504, 2, '340504000000', '雨山区', 3405, 'yu shan', 'y', NULL, '雨山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340506, 2, '340506000000', '博望区', 3405, 'bo wang', 'b', NULL, '博望');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340521, 2, '340521000000', '当涂县', 3405, 'dang tu', 'd', NULL, '当涂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340522, 2, '340522000000', '含山县', 3405, 'han shan', 'h', NULL, '含山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340523, 2, '340523000000', '和县', 3405, 'he xian', 'h', NULL, '和县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340602, 2, '340602000000', '杜集区', 3406, 'du ji', 'd', NULL, '杜集');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340603, 2, '340603000000', '相山区', 3406, 'xiang shan', 'x', NULL, '相山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340604, 2, '340604000000', '烈山区', 3406, 'lie shan', 'l', NULL, '烈山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340621, 2, '340621000000', '濉溪县', 3406, 'sui xi', 's', NULL, '濉溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340705, 2, '340705000000', '铜官区', 3407, 'tong guan', 't', NULL, '铜官');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340706, 2, '340706000000', '义安区', 3407, 'yi an', 'y', NULL, '义安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340711, 2, '340711000000', '郊区', 3407, 'jiao qu', 'j', NULL, '郊区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340722, 2, '340722000000', '枞阳县', 3407, 'zong yang', 'z', NULL, '枞阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340802, 2, '340802000000', '迎江区', 3408, 'ying jiang', 'y', NULL, '迎江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340803, 2, '340803000000', '大观区', 3408, 'da guan', 'd', NULL, '大观');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340811, 2, '340811000000', '宜秀区', 3408, 'yi xiu', 'y', NULL, '宜秀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340822, 2, '340822000000', '怀宁县', 3408, 'huai ning', 'h', NULL, '怀宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340825, 2, '340825000000', '太湖县', 3408, 'tai hu', 't', NULL, '太湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340826, 2, '340826000000', '宿松县', 3408, 'su song', 's', NULL, '宿松');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340827, 2, '340827000000', '望江县', 3408, 'wang jiang', 'w', NULL, '望江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340828, 2, '340828000000', '岳西县', 3408, 'yue xi', 'y', NULL, '岳西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340881, 2, '340881000000', '桐城市', 3408, 'tong cheng', 't', NULL, '桐城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (340882, 2, '340882000000', '潜山市', 3408, 'qian shan', 'q', NULL, '潜山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341002, 2, '341002000000', '屯溪区', 3410, 'tun xi', 't', NULL, '屯溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341003, 2, '341003000000', '黄山区', 3410, 'huang shan qu', 'h', NULL, '黄山区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341004, 2, '341004000000', '徽州区', 3410, 'hui zhou', 'h', NULL, '徽州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341021, 2, '341021000000', '歙县', 3410, 'she xian', 's', NULL, '歙县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341022, 2, '341022000000', '休宁县', 3410, 'xiu ning', 'x', NULL, '休宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341023, 2, '341023000000', '黟县', 3410, 'yi xian', 'y', NULL, '黟县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341024, 2, '341024000000', '祁门县', 3410, 'qi men', 'q', NULL, '祁门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341102, 2, '341102000000', '琅琊区', 3411, 'lang ya', 'l', NULL, '琅琊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341103, 2, '341103000000', '南谯区', 3411, 'nan qiao', 'n', NULL, '南谯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341122, 2, '341122000000', '来安县', 3411, 'lai an', 'l', NULL, '来安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341124, 2, '341124000000', '全椒县', 3411, 'quan jiao', 'q', NULL, '全椒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341125, 2, '341125000000', '定远县', 3411, 'ding yuan', 'd', NULL, '定远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341126, 2, '341126000000', '凤阳县', 3411, 'feng yang', 'f', NULL, '凤阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341181, 2, '341181000000', '天长市', 3411, 'tian chang', 't', NULL, '天长');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341182, 2, '341182000000', '明光市', 3411, 'ming guang', 'm', NULL, '明光');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341202, 2, '341202000000', '颍州区', 3412, 'ying zhou', 'y', NULL, '颍州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341203, 2, '341203000000', '颍东区', 3412, 'ying dong', 'y', NULL, '颍东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341204, 2, '341204000000', '颍泉区', 3412, 'ying quan', 'y', NULL, '颍泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341221, 2, '341221000000', '临泉县', 3412, 'lin quan', 'l', NULL, '临泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341222, 2, '341222000000', '太和县', 3412, 'tai he', 't', NULL, '太和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341225, 2, '341225000000', '阜南县', 3412, 'fu nan', 'f', NULL, '阜南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341226, 2, '341226000000', '颍上县', 3412, 'ying shang', 'y', NULL, '颍上');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341282, 2, '341282000000', '界首市', 3412, 'jie shou', 'j', NULL, '界首');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341302, 2, '341302000000', '埇桥区', 3413, 'yong qiao', 'y', NULL, '埇桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341321, 2, '341321000000', '砀山县', 3413, 'dang shan', 'd', NULL, '砀山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341322, 2, '341322000000', '萧县', 3413, 'xiao xian', 'x', NULL, '萧县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341323, 2, '341323000000', '灵璧县', 3413, 'ling bi', 'l', NULL, '灵璧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341324, 2, '341324000000', '泗县', 3413, 'si xian', 's', NULL, '泗县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341502, 2, '341502000000', '金安区', 3415, 'jin an', 'j', NULL, '金安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341503, 2, '341503000000', '裕安区', 3415, 'yu an', 'y', NULL, '裕安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341504, 2, '341504000000', '叶集区', 3415, 'ye ji', 'y', NULL, '叶集');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341522, 2, '341522000000', '霍邱县', 3415, 'huo qiu', 'h', NULL, '霍邱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341523, 2, '341523000000', '舒城县', 3415, 'shu cheng', 's', NULL, '舒城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341524, 2, '341524000000', '金寨县', 3415, 'jin zhai', 'j', NULL, '金寨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341525, 2, '341525000000', '霍山县', 3415, 'huo shan', 'h', NULL, '霍山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341602, 2, '341602000000', '谯城区', 3416, 'qiao cheng', 'q', NULL, '谯城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341621, 2, '341621000000', '涡阳县', 3416, 'guo yang', 'g', NULL, '涡阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341622, 2, '341622000000', '蒙城县', 3416, 'meng cheng', 'm', NULL, '蒙城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341623, 2, '341623000000', '利辛县', 3416, 'li xin', 'l', NULL, '利辛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341702, 2, '341702000000', '贵池区', 3417, 'gui chi', 'g', NULL, '贵池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341721, 2, '341721000000', '东至县', 3417, 'dong zhi', 'd', NULL, '东至');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341722, 2, '341722000000', '石台县', 3417, 'shi tai', 's', NULL, '石台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341723, 2, '341723000000', '青阳县', 3417, 'qing yang', 'q', NULL, '青阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341802, 2, '341802000000', '宣州区', 3418, 'xuan zhou', 'x', NULL, '宣州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341821, 2, '341821000000', '郎溪县', 3418, 'lang xi', 'l', NULL, '郎溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341823, 2, '341823000000', '泾县', 3418, 'jing xian', 'j', NULL, '泾县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341824, 2, '341824000000', '绩溪县', 3418, 'ji xi', 'j', NULL, '绩溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341825, 2, '341825000000', '旌德县', 3418, 'jing de', 'j', NULL, '旌德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341881, 2, '341881000000', '宁国市', 3418, 'ning guo', 'n', NULL, '宁国');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (341882, 2, '341882000000', '广德市', 3418, 'guang de', 'g', NULL, '广德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350102, 2, '350102000000', '鼓楼区', 3501, 'gu lou', 'g', NULL, '鼓楼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350103, 2, '350103000000', '台江区', 3501, 'tai jiang', 't', NULL, '台江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350104, 2, '350104000000', '仓山区', 3501, 'cang shan', 'c', NULL, '仓山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350105, 2, '350105000000', '马尾区', 3501, 'ma wei', 'm', NULL, '马尾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350111, 2, '350111000000', '晋安区', 3501, 'jin an', 'j', NULL, '晋安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350112, 2, '350112000000', '长乐区', 3501, 'chang le', 'c', NULL, '长乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350121, 2, '350121000000', '闽侯县', 3501, 'min hou', 'm', NULL, '闽侯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350122, 2, '350122000000', '连江县', 3501, 'lian jiang', 'l', NULL, '连江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350123, 2, '350123000000', '罗源县', 3501, 'luo yuan', 'l', NULL, '罗源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350124, 2, '350124000000', '闽清县', 3501, 'min qing', 'm', NULL, '闽清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350125, 2, '350125000000', '永泰县', 3501, 'yong tai', 'y', NULL, '永泰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350128, 2, '350128000000', '平潭县', 3501, 'ping tan', 'p', NULL, '平潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350181, 2, '350181000000', '福清市', 3501, 'fu qing', 'f', NULL, '福清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350203, 2, '350203000000', '思明区', 3502, 'si ming', 's', NULL, '思明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350205, 2, '350205000000', '海沧区', 3502, 'hai cang', 'h', NULL, '海沧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350206, 2, '350206000000', '湖里区', 3502, 'hu li', 'h', NULL, '湖里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350211, 2, '350211000000', '集美区', 3502, 'ji mei', 'j', NULL, '集美');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350212, 2, '350212000000', '同安区', 3502, 'tong an', 't', NULL, '同安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350213, 2, '350213000000', '翔安区', 3502, 'xiang an', 'x', NULL, '翔安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350302, 2, '350302000000', '城厢区', 3503, 'cheng xiang', 'c', NULL, '城厢');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350303, 2, '350303000000', '涵江区', 3503, 'han jiang', 'h', NULL, '涵江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350304, 2, '350304000000', '荔城区', 3503, 'li cheng', 'l', NULL, '荔城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350305, 2, '350305000000', '秀屿区', 3503, 'xiu yu', 'x', NULL, '秀屿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350322, 2, '350322000000', '仙游县', 3503, 'xian you', 'x', NULL, '仙游');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350404, 2, '350404000000', '三元区', 3504, 'san yuan', 's', NULL, '三元');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350405, 2, '350405000000', '沙县区', 3504, 'sha xian', 's', NULL, '沙县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350421, 2, '350421000000', '明溪县', 3504, 'ming xi', 'm', NULL, '明溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350423, 2, '350423000000', '清流县', 3504, 'qing liu', 'q', NULL, '清流');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350424, 2, '350424000000', '宁化县', 3504, 'ning hua', 'n', NULL, '宁化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350425, 2, '350425000000', '大田县', 3504, 'da tian', 'd', NULL, '大田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350426, 2, '350426000000', '尤溪县', 3504, 'you xi', 'y', NULL, '尤溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350428, 2, '350428000000', '将乐县', 3504, 'jiang le', 'j', NULL, '将乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350429, 2, '350429000000', '泰宁县', 3504, 'tai ning', 't', NULL, '泰宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350430, 2, '350430000000', '建宁县', 3504, 'jian ning', 'j', NULL, '建宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350481, 2, '350481000000', '永安市', 3504, 'yong an', 'y', NULL, '永安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350502, 2, '350502000000', '鲤城区', 3505, 'li cheng', 'l', NULL, '鲤城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350503, 2, '350503000000', '丰泽区', 3505, 'feng ze', 'f', NULL, '丰泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350504, 2, '350504000000', '洛江区', 3505, 'luo jiang', 'l', NULL, '洛江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350505, 2, '350505000000', '泉港区', 3505, 'quan gang', 'q', NULL, '泉港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350521, 2, '350521000000', '惠安县', 3505, 'hui an', 'h', NULL, '惠安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350524, 2, '350524000000', '安溪县', 3505, 'an xi', 'a', NULL, '安溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350525, 2, '350525000000', '永春县', 3505, 'yong chun', 'y', NULL, '永春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350526, 2, '350526000000', '德化县', 3505, 'de hua', 'd', NULL, '德化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350527, 2, '350527000000', '金门县', 3505, 'jin men', 'j', NULL, '金门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350581, 2, '350581000000', '石狮市', 3505, 'shi shi', 's', NULL, '石狮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350582, 2, '350582000000', '晋江市', 3505, 'jin jiang', 'j', NULL, '晋江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350583, 2, '350583000000', '南安市', 3505, 'nan an', 'n', NULL, '南安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350602, 2, '350602000000', '芗城区', 3506, 'xiang cheng', 'x', NULL, '芗城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350603, 2, '350603000000', '龙文区', 3506, 'long wen', 'l', NULL, '龙文');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350604, 2, '350604000000', '龙海区', 3506, 'long hai', 'l', NULL, '龙海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350605, 2, '350605000000', '长泰区', 3506, 'chang tai', 'c', NULL, '长泰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350622, 2, '350622000000', '云霄县', 3506, 'yun xiao', 'y', NULL, '云霄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350623, 2, '350623000000', '漳浦县', 3506, 'zhang pu', 'z', NULL, '漳浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350624, 2, '350624000000', '诏安县', 3506, 'zhao an', 'z', NULL, '诏安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350626, 2, '350626000000', '东山县', 3506, 'dong shan', 'd', NULL, '东山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350627, 2, '350627000000', '南靖县', 3506, 'nan jing', 'n', NULL, '南靖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350628, 2, '350628000000', '平和县', 3506, 'ping he', 'p', NULL, '平和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350629, 2, '350629000000', '华安县', 3506, 'hua an', 'h', NULL, '华安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350702, 2, '350702000000', '延平区', 3507, 'yan ping', 'y', NULL, '延平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350703, 2, '350703000000', '建阳区', 3507, 'jian yang', 'j', NULL, '建阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350721, 2, '350721000000', '顺昌县', 3507, 'shun chang', 's', NULL, '顺昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350722, 2, '350722000000', '浦城县', 3507, 'pu cheng', 'p', NULL, '浦城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350723, 2, '350723000000', '光泽县', 3507, 'guang ze', 'g', NULL, '光泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350724, 2, '350724000000', '松溪县', 3507, 'song xi', 's', NULL, '松溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350725, 2, '350725000000', '政和县', 3507, 'zheng he', 'z', NULL, '政和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350781, 2, '350781000000', '邵武市', 3507, 'shao wu', 's', NULL, '邵武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350782, 2, '350782000000', '武夷山市', 3507, 'wu yi shan', 'w', NULL, '武夷山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350783, 2, '350783000000', '建瓯市', 3507, 'jian ou', 'j', NULL, '建瓯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350802, 2, '350802000000', '新罗区', 3508, 'xin luo', 'x', NULL, '新罗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350803, 2, '350803000000', '永定区', 3508, 'yong ding', 'y', NULL, '永定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350821, 2, '350821000000', '长汀县', 3508, 'chang ting', 'c', NULL, '长汀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350823, 2, '350823000000', '上杭县', 3508, 'shang hang', 's', NULL, '上杭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350824, 2, '350824000000', '武平县', 3508, 'wu ping', 'w', NULL, '武平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350825, 2, '350825000000', '连城县', 3508, 'lian cheng', 'l', NULL, '连城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350881, 2, '350881000000', '漳平市', 3508, 'zhang ping', 'z', NULL, '漳平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350902, 2, '350902000000', '蕉城区', 3509, 'jiao cheng', 'j', NULL, '蕉城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350921, 2, '350921000000', '霞浦县', 3509, 'xia pu', 'x', NULL, '霞浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350922, 2, '350922000000', '古田县', 3509, 'gu tian', 'g', NULL, '古田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350923, 2, '350923000000', '屏南县', 3509, 'ping nan', 'p', NULL, '屏南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350924, 2, '350924000000', '寿宁县', 3509, 'shou ning', 's', NULL, '寿宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350925, 2, '350925000000', '周宁县', 3509, 'zhou ning', 'z', NULL, '周宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350926, 2, '350926000000', '柘荣县', 3509, 'zhe rong', 'z', NULL, '柘荣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350981, 2, '350981000000', '福安市', 3509, 'fu an', 'f', NULL, '福安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (350982, 2, '350982000000', '福鼎市', 3509, 'fu ding', 'f', NULL, '福鼎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360102, 2, '360102000000', '东湖区', 3601, 'dong hu', 'd', NULL, '东湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360103, 2, '360103000000', '西湖区', 3601, 'xi hu', 'x', NULL, '西湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360104, 2, '360104000000', '青云谱区', 3601, 'qing yun pu', 'q', NULL, '青云谱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360111, 2, '360111000000', '青山湖区', 3601, 'qing shan hu', 'q', NULL, '青山湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360112, 2, '360112000000', '新建区', 3601, 'xin jian', 'x', NULL, '新建');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360113, 2, '360113000000', '红谷滩区', 3601, 'hong gu tan', 'h', NULL, '红谷滩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360121, 2, '360121000000', '南昌县', 3601, 'nan chang xian', 'n', NULL, '南昌县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360123, 2, '360123000000', '安义县', 3601, 'an yi', 'a', NULL, '安义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360124, 2, '360124000000', '进贤县', 3601, 'jin xian', 'j', NULL, '进贤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360202, 2, '360202000000', '昌江区', 3602, 'chang jiang', 'c', NULL, '昌江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360203, 2, '360203000000', '珠山区', 3602, 'zhu shan', 'z', NULL, '珠山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360222, 2, '360222000000', '浮梁县', 3602, 'fu liang', 'f', NULL, '浮梁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360281, 2, '360281000000', '乐平市', 3602, 'le ping', 'l', NULL, '乐平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360302, 2, '360302000000', '安源区', 3603, 'an yuan', 'a', NULL, '安源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360313, 2, '360313000000', '湘东区', 3603, 'xiang dong', 'x', NULL, '湘东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360321, 2, '360321000000', '莲花县', 3603, 'lian hua', 'l', NULL, '莲花');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360322, 2, '360322000000', '上栗县', 3603, 'shang li', 's', NULL, '上栗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360323, 2, '360323000000', '芦溪县', 3603, 'lu xi', 'l', NULL, '芦溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360402, 2, '360402000000', '濂溪区', 3604, 'lian xi', 'l', NULL, '濂溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360403, 2, '360403000000', '浔阳区', 3604, 'xun yang', 'x', NULL, '浔阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360404, 2, '360404000000', '柴桑区', 3604, 'chai sang', 'c', NULL, '柴桑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360423, 2, '360423000000', '武宁县', 3604, 'wu ning', 'w', NULL, '武宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360424, 2, '360424000000', '修水县', 3604, 'xiu shui', 'x', NULL, '修水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360425, 2, '360425000000', '永修县', 3604, 'yong xiu', 'y', NULL, '永修');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360426, 2, '360426000000', '德安县', 3604, 'de an', 'd', NULL, '德安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360428, 2, '360428000000', '都昌县', 3604, 'du chang', 'd', NULL, '都昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360429, 2, '360429000000', '湖口县', 3604, 'hu kou', 'h', NULL, '湖口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360430, 2, '360430000000', '彭泽县', 3604, 'peng ze', 'p', NULL, '彭泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360481, 2, '360481000000', '瑞昌市', 3604, 'rui chang', 'r', NULL, '瑞昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360482, 2, '360482000000', '共青城市', 3604, 'gong qing cheng', 'g', NULL, '共青城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360483, 2, '360483000000', '庐山市', 3604, 'lu shan', 'l', NULL, '庐山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360502, 2, '360502000000', '渝水区', 3605, 'yu shui', 'y', NULL, '渝水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360521, 2, '360521000000', '分宜县', 3605, 'fen yi', 'f', NULL, '分宜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360602, 2, '360602000000', '月湖区', 3606, 'yue hu', 'y', NULL, '月湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360603, 2, '360603000000', '余江区', 3606, 'yu jiang', 'y', NULL, '余江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360681, 2, '360681000000', '贵溪市', 3606, 'gui xi', 'g', NULL, '贵溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360702, 2, '360702000000', '章贡区', 3607, 'zhang gong', 'z', NULL, '章贡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360703, 2, '360703000000', '南康区', 3607, 'nan kang', 'n', NULL, '南康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360704, 2, '360704000000', '赣县区', 3607, 'gan xian', 'g', NULL, '赣县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360722, 2, '360722000000', '信丰县', 3607, 'xin feng', 'x', NULL, '信丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360723, 2, '360723000000', '大余县', 3607, 'da yu', 'd', NULL, '大余');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360724, 2, '360724000000', '上犹县', 3607, 'shang you', 's', NULL, '上犹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360725, 2, '360725000000', '崇义县', 3607, 'chong yi', 'c', NULL, '崇义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360726, 2, '360726000000', '安远县', 3607, 'an yuan', 'a', NULL, '安远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360728, 2, '360728000000', '定南县', 3607, 'ding nan', 'd', NULL, '定南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360729, 2, '360729000000', '全南县', 3607, 'quan nan', 'q', NULL, '全南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360730, 2, '360730000000', '宁都县', 3607, 'ning du', 'n', NULL, '宁都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360731, 2, '360731000000', '于都县', 3607, 'yu du', 'y', NULL, '于都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360732, 2, '360732000000', '兴国县', 3607, 'xing guo', 'x', NULL, '兴国');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360733, 2, '360733000000', '会昌县', 3607, 'hui chang', 'h', NULL, '会昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360734, 2, '360734000000', '寻乌县', 3607, 'xun wu', 'x', NULL, '寻乌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360735, 2, '360735000000', '石城县', 3607, 'shi cheng', 's', NULL, '石城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360781, 2, '360781000000', '瑞金市', 3607, 'rui jin', 'r', NULL, '瑞金');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360783, 2, '360783000000', '龙南市', 3607, 'long nan', 'l', NULL, '龙南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360802, 2, '360802000000', '吉州区', 3608, 'ji zhou', 'j', NULL, '吉州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360803, 2, '360803000000', '青原区', 3608, 'qing yuan', 'q', NULL, '青原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360821, 2, '360821000000', '吉安县', 3608, 'ji an xian', 'j', NULL, '吉安县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360822, 2, '360822000000', '吉水县', 3608, 'ji shui', 'j', NULL, '吉水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360823, 2, '360823000000', '峡江县', 3608, 'xia jiang', 'x', NULL, '峡江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360824, 2, '360824000000', '新干县', 3608, 'xin gan', 'x', NULL, '新干');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360825, 2, '360825000000', '永丰县', 3608, 'yong feng', 'y', NULL, '永丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360826, 2, '360826000000', '泰和县', 3608, 'tai he', 't', NULL, '泰和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360827, 2, '360827000000', '遂川县', 3608, 'sui chuan', 's', NULL, '遂川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360828, 2, '360828000000', '万安县', 3608, 'wan an', 'w', NULL, '万安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360829, 2, '360829000000', '安福县', 3608, 'an fu', 'a', NULL, '安福');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360830, 2, '360830000000', '永新县', 3608, 'yong xin', 'y', NULL, '永新');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360881, 2, '360881000000', '井冈山市', 3608, 'jing gang shan', 'j', NULL, '井冈山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360902, 2, '360902000000', '袁州区', 3609, 'yuan zhou', 'y', NULL, '袁州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360921, 2, '360921000000', '奉新县', 3609, 'feng xin', 'f', NULL, '奉新');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360922, 2, '360922000000', '万载县', 3609, 'wan zai', 'w', NULL, '万载');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360923, 2, '360923000000', '上高县', 3609, 'shang gao', 's', NULL, '上高');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360924, 2, '360924000000', '宜丰县', 3609, 'yi feng', 'y', NULL, '宜丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360925, 2, '360925000000', '靖安县', 3609, 'jing an', 'j', NULL, '靖安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360926, 2, '360926000000', '铜鼓县', 3609, 'tong gu', 't', NULL, '铜鼓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360981, 2, '360981000000', '丰城市', 3609, 'feng cheng', 'f', NULL, '丰城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360982, 2, '360982000000', '樟树市', 3609, 'zhang shu', 'z', NULL, '樟树');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (360983, 2, '360983000000', '高安市', 3609, 'gao an', 'g', NULL, '高安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361002, 2, '361002000000', '临川区', 3610, 'lin chuan', 'l', NULL, '临川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361003, 2, '361003000000', '东乡区', 3610, 'dong xiang', 'd', NULL, '东乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361021, 2, '361021000000', '南城县', 3610, 'nan cheng', 'n', NULL, '南城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361022, 2, '361022000000', '黎川县', 3610, 'li chuan', 'l', NULL, '黎川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361023, 2, '361023000000', '南丰县', 3610, 'nan feng', 'n', NULL, '南丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361024, 2, '361024000000', '崇仁县', 3610, 'chong ren', 'c', NULL, '崇仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361025, 2, '361025000000', '乐安县', 3610, 'le an', 'l', NULL, '乐安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361026, 2, '361026000000', '宜黄县', 3610, 'yi huang', 'y', NULL, '宜黄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361027, 2, '361027000000', '金溪县', 3610, 'jin xi', 'j', NULL, '金溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361028, 2, '361028000000', '资溪县', 3610, 'zi xi', 'z', NULL, '资溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361030, 2, '361030000000', '广昌县', 3610, 'guang chang', 'g', NULL, '广昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361102, 2, '361102000000', '信州区', 3611, 'xin zhou', 'x', NULL, '信州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361103, 2, '361103000000', '广丰区', 3611, 'guang feng', 'g', NULL, '广丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361104, 2, '361104000000', '广信区', 3611, 'guang xin', 'g', NULL, '广信');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361123, 2, '361123000000', '玉山县', 3611, 'yu shan', 'y', NULL, '玉山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361124, 2, '361124000000', '铅山县', 3611, 'yan shan', 'y', NULL, '铅山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361125, 2, '361125000000', '横峰县', 3611, 'heng feng', 'h', NULL, '横峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361126, 2, '361126000000', '弋阳县', 3611, 'yi yang', 'y', NULL, '弋阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361127, 2, '361127000000', '余干县', 3611, 'yu gan', 'y', NULL, '余干');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361128, 2, '361128000000', '鄱阳县', 3611, 'po yang', 'p', NULL, '鄱阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361129, 2, '361129000000', '万年县', 3611, 'wan nian', 'w', NULL, '万年');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361130, 2, '361130000000', '婺源县', 3611, 'wu yuan', 'w', NULL, '婺源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (361181, 2, '361181000000', '德兴市', 3611, 'de xing', 'd', NULL, '德兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370102, 2, '370102000000', '历下区', 3701, 'li xia', 'l', NULL, '历下');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370103, 2, '370103000000', '市中区', 3701, 'shi zhong', 's', NULL, '市中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370104, 2, '370104000000', '槐荫区', 3701, 'huai yin', 'h', NULL, '槐荫');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370105, 2, '370105000000', '天桥区', 3701, 'tian qiao', 't', NULL, '天桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370112, 2, '370112000000', '历城区', 3701, 'li cheng', 'l', NULL, '历城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370113, 2, '370113000000', '长清区', 3701, 'chang qing', 'c', NULL, '长清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370114, 2, '370114000000', '章丘区', 3701, 'zhang qiu', 'z', NULL, '章丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370115, 2, '370115000000', '济阳区', 3701, 'ji yang', 'j', NULL, '济阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370116, 2, '370116000000', '莱芜区', 3701, 'lai wu', 'l', NULL, '莱芜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370117, 2, '370117000000', '钢城区', 3701, 'gang cheng', 'g', NULL, '钢城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370124, 2, '370124000000', '平阴县', 3701, 'ping yin', 'p', NULL, '平阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370126, 2, '370126000000', '商河县', 3701, 'shang he', 's', NULL, '商河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370202, 2, '370202000000', '市南区', 3702, 'shi nan', 's', NULL, '市南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370203, 2, '370203000000', '市北区', 3702, 'shi bei', 's', NULL, '市北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370211, 2, '370211000000', '黄岛区', 3702, 'huang dao', 'h', NULL, '黄岛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370212, 2, '370212000000', '崂山区', 3702, 'lao shan', 'l', NULL, '崂山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370213, 2, '370213000000', '李沧区', 3702, 'li cang', 'l', NULL, '李沧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370214, 2, '370214000000', '城阳区', 3702, 'cheng yang', 'c', NULL, '城阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370215, 2, '370215000000', '即墨区', 3702, 'ji mo', 'j', NULL, '即墨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370281, 2, '370281000000', '胶州市', 3702, 'jiao zhou', 'j', NULL, '胶州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370283, 2, '370283000000', '平度市', 3702, 'ping du', 'p', NULL, '平度');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370285, 2, '370285000000', '莱西市', 3702, 'lai xi', 'l', NULL, '莱西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370302, 2, '370302000000', '淄川区', 3703, 'zi chuan', 'z', NULL, '淄川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370303, 2, '370303000000', '张店区', 3703, 'zhang dian', 'z', NULL, '张店');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370304, 2, '370304000000', '博山区', 3703, 'bo shan', 'b', NULL, '博山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370305, 2, '370305000000', '临淄区', 3703, 'lin zi', 'l', NULL, '临淄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370306, 2, '370306000000', '周村区', 3703, 'zhou cun', 'z', NULL, '周村');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370321, 2, '370321000000', '桓台县', 3703, 'huan tai', 'h', NULL, '桓台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370322, 2, '370322000000', '高青县', 3703, 'gao qing', 'g', NULL, '高青');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370323, 2, '370323000000', '沂源县', 3703, 'yi yuan', 'y', NULL, '沂源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370402, 2, '370402000000', '市中区', 3704, 'shi zhong', 's', NULL, '市中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370403, 2, '370403000000', '薛城区', 3704, 'xue cheng', 'x', NULL, '薛城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370404, 2, '370404000000', '峄城区', 3704, 'yi cheng', 'y', NULL, '峄城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370405, 2, '370405000000', '台儿庄区', 3704, 'tai er zhuang', 't', NULL, '台儿庄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370406, 2, '370406000000', '山亭区', 3704, 'shan ting', 's', NULL, '山亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370481, 2, '370481000000', '滕州市', 3704, 'teng zhou', 't', NULL, '滕州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370502, 2, '370502000000', '东营区', 3705, 'dong ying qu', 'd', NULL, '东营区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370503, 2, '370503000000', '河口区', 3705, 'he kou', 'h', NULL, '河口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370505, 2, '370505000000', '垦利区', 3705, 'ken li', 'k', NULL, '垦利');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370522, 2, '370522000000', '利津县', 3705, 'li jin', 'l', NULL, '利津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370523, 2, '370523000000', '广饶县', 3705, 'guang rao', 'g', NULL, '广饶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370602, 2, '370602000000', '芝罘区', 3706, 'zhi fu', 'z', NULL, '芝罘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370611, 2, '370611000000', '福山区', 3706, 'fu shan', 'f', NULL, '福山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370612, 2, '370612000000', '牟平区', 3706, 'mu ping', 'm', NULL, '牟平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370613, 2, '370613000000', '莱山区', 3706, 'lai shan', 'l', NULL, '莱山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370614, 2, '370614000000', '蓬莱区', 3706, 'peng lai', 'p', NULL, '蓬莱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370681, 2, '370681000000', '龙口市', 3706, 'long kou', 'l', NULL, '龙口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370682, 2, '370682000000', '莱阳市', 3706, 'lai yang', 'l', NULL, '莱阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370683, 2, '370683000000', '莱州市', 3706, 'lai zhou', 'l', NULL, '莱州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370685, 2, '370685000000', '招远市', 3706, 'zhao yuan', 'z', NULL, '招远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370686, 2, '370686000000', '栖霞市', 3706, 'qi xia', 'q', NULL, '栖霞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370687, 2, '370687000000', '海阳市', 3706, 'hai yang', 'h', NULL, '海阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370702, 2, '370702000000', '潍城区', 3707, 'wei cheng', 'w', NULL, '潍城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370703, 2, '370703000000', '寒亭区', 3707, 'han ting', 'h', NULL, '寒亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370704, 2, '370704000000', '坊子区', 3707, 'fang zi', 'f', NULL, '坊子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370705, 2, '370705000000', '奎文区', 3707, 'kui wen', 'k', NULL, '奎文');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370724, 2, '370724000000', '临朐县', 3707, 'lin qu', 'l', NULL, '临朐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370725, 2, '370725000000', '昌乐县', 3707, 'chang le', 'c', NULL, '昌乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370781, 2, '370781000000', '青州市', 3707, 'qing zhou', 'q', NULL, '青州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370782, 2, '370782000000', '诸城市', 3707, 'zhu cheng', 'z', NULL, '诸城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370783, 2, '370783000000', '寿光市', 3707, 'shou guang', 's', NULL, '寿光');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370784, 2, '370784000000', '安丘市', 3707, 'an qiu', 'a', NULL, '安丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370785, 2, '370785000000', '高密市', 3707, 'gao mi', 'g', NULL, '高密');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370786, 2, '370786000000', '昌邑市', 3707, 'chang yi', 'c', NULL, '昌邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370811, 2, '370811000000', '任城区', 3708, 'ren cheng', 'r', NULL, '任城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370812, 2, '370812000000', '兖州区', 3708, 'yan zhou', 'y', NULL, '兖州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370826, 2, '370826000000', '微山县', 3708, 'wei shan', 'w', NULL, '微山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370827, 2, '370827000000', '鱼台县', 3708, 'yu tai', 'y', NULL, '鱼台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370828, 2, '370828000000', '金乡县', 3708, 'jin xiang', 'j', NULL, '金乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370829, 2, '370829000000', '嘉祥县', 3708, 'jia xiang', 'j', NULL, '嘉祥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370830, 2, '370830000000', '汶上县', 3708, 'wen shang', 'w', NULL, '汶上');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370831, 2, '370831000000', '泗水县', 3708, 'si shui', 's', NULL, '泗水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370832, 2, '370832000000', '梁山县', 3708, 'liang shan', 'l', NULL, '梁山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370881, 2, '370881000000', '曲阜市', 3708, 'qu fu', 'q', NULL, '曲阜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370883, 2, '370883000000', '邹城市', 3708, 'zou cheng', 'z', NULL, '邹城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370902, 2, '370902000000', '泰山区', 3709, 'tai shan', 't', NULL, '泰山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370911, 2, '370911000000', '岱岳区', 3709, 'dai yue', 'd', NULL, '岱岳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370921, 2, '370921000000', '宁阳县', 3709, 'ning yang', 'n', NULL, '宁阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370923, 2, '370923000000', '东平县', 3709, 'dong ping', 'd', NULL, '东平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370982, 2, '370982000000', '新泰市', 3709, 'xin tai', 'x', NULL, '新泰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (370983, 2, '370983000000', '肥城市', 3709, 'fei cheng', 'f', NULL, '肥城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371002, 2, '371002000000', '环翠区', 3710, 'huan cui', 'h', NULL, '环翠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371003, 2, '371003000000', '文登区', 3710, 'wen deng', 'w', NULL, '文登');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371082, 2, '371082000000', '荣成市', 3710, 'rong cheng', 'r', NULL, '荣成');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371083, 2, '371083000000', '乳山市', 3710, 'ru shan', 'r', NULL, '乳山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371102, 2, '371102000000', '东港区', 3711, 'dong gang', 'd', NULL, '东港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371103, 2, '371103000000', '岚山区', 3711, 'lan shan', 'l', NULL, '岚山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371121, 2, '371121000000', '五莲县', 3711, 'wu lian', 'w', NULL, '五莲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371122, 2, '371122000000', '莒县', 3711, 'ju xian', 'j', NULL, '莒县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371302, 2, '371302000000', '兰山区', 3713, 'lan shan', 'l', NULL, '兰山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371311, 2, '371311000000', '罗庄区', 3713, 'luo zhuang', 'l', NULL, '罗庄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371312, 2, '371312000000', '河东区', 3713, 'he dong', 'h', NULL, '河东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371321, 2, '371321000000', '沂南县', 3713, 'yi nan', 'y', NULL, '沂南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371322, 2, '371322000000', '郯城县', 3713, 'tan cheng', 't', NULL, '郯城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371323, 2, '371323000000', '沂水县', 3713, 'yi shui', 'y', NULL, '沂水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371324, 2, '371324000000', '兰陵县', 3713, 'lan ling', 'l', NULL, '兰陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371325, 2, '371325000000', '费县', 3713, 'fei xian', 'f', NULL, '费县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371326, 2, '371326000000', '平邑县', 3713, 'ping yi', 'p', NULL, '平邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371327, 2, '371327000000', '莒南县', 3713, 'ju nan', 'j', NULL, '莒南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371328, 2, '371328000000', '蒙阴县', 3713, 'meng yin', 'm', NULL, '蒙阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371329, 2, '371329000000', '临沭县', 3713, 'lin shu', 'l', NULL, '临沭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371402, 2, '371402000000', '德城区', 3714, 'de cheng', 'd', NULL, '德城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371403, 2, '371403000000', '陵城区', 3714, 'ling cheng', 'l', NULL, '陵城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371422, 2, '371422000000', '宁津县', 3714, 'ning jin', 'n', NULL, '宁津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371423, 2, '371423000000', '庆云县', 3714, 'qing yun', 'q', NULL, '庆云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371424, 2, '371424000000', '临邑县', 3714, 'lin yi', 'l', NULL, '临邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371425, 2, '371425000000', '齐河县', 3714, 'qi he', 'q', NULL, '齐河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371426, 2, '371426000000', '平原县', 3714, 'ping yuan', 'p', NULL, '平原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371427, 2, '371427000000', '夏津县', 3714, 'xia jin', 'x', NULL, '夏津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371428, 2, '371428000000', '武城县', 3714, 'wu cheng', 'w', NULL, '武城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371481, 2, '371481000000', '乐陵市', 3714, 'le ling', 'l', NULL, '乐陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371482, 2, '371482000000', '禹城市', 3714, 'yu cheng', 'y', NULL, '禹城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371502, 2, '371502000000', '东昌府区', 3715, 'dong chang fu', 'd', NULL, '东昌府');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371503, 2, '371503000000', '茌平区', 3715, 'chi ping', 'c', NULL, '茌平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371521, 2, '371521000000', '阳谷县', 3715, 'yang gu', 'y', NULL, '阳谷');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371522, 2, '371522000000', '莘县', 3715, 'shen xian', 's', NULL, '莘县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371524, 2, '371524000000', '东阿县', 3715, 'dong e', 'd', NULL, '东阿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371525, 2, '371525000000', '冠县', 3715, 'guan xian', 'g', NULL, '冠县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371526, 2, '371526000000', '高唐县', 3715, 'gao tang', 'g', NULL, '高唐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371581, 2, '371581000000', '临清市', 3715, 'lin qing', 'l', NULL, '临清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371602, 2, '371602000000', '滨城区', 3716, 'bin cheng', 'b', NULL, '滨城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371603, 2, '371603000000', '沾化区', 3716, 'zhan hua', 'z', NULL, '沾化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371621, 2, '371621000000', '惠民县', 3716, 'hui min', 'h', NULL, '惠民');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371622, 2, '371622000000', '阳信县', 3716, 'yang xin', 'y', NULL, '阳信');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371623, 2, '371623000000', '无棣县', 3716, 'wu di', 'w', NULL, '无棣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371625, 2, '371625000000', '博兴县', 3716, 'bo xing', 'b', NULL, '博兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371681, 2, '371681000000', '邹平市', 3716, 'zou ping', 'z', NULL, '邹平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371702, 2, '371702000000', '牡丹区', 3717, 'mu dan', 'm', NULL, '牡丹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371703, 2, '371703000000', '定陶区', 3717, 'ding tao', 'd', NULL, '定陶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371721, 2, '371721000000', '曹县', 3717, 'cao xian', 'c', NULL, '曹县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371722, 2, '371722000000', '单县', 3717, 'shan xian', 's', NULL, '单县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371723, 2, '371723000000', '成武县', 3717, 'cheng wu', 'c', NULL, '成武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371724, 2, '371724000000', '巨野县', 3717, 'ju ye', 'j', NULL, '巨野');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371725, 2, '371725000000', '郓城县', 3717, 'yun cheng', 'y', NULL, '郓城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371726, 2, '371726000000', '鄄城县', 3717, 'juan cheng', 'j', NULL, '鄄城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (371728, 2, '371728000000', '东明县', 3717, 'dong ming', 'd', NULL, '东明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410102, 2, '410102000000', '中原区', 4101, 'zhong yuan', 'z', NULL, '中原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410103, 2, '410103000000', '二七区', 4101, 'er qi', 'e', NULL, '二七');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410104, 2, '410104000000', '管城回族区', 4101, 'guan cheng', 'g', NULL, '管城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410105, 2, '410105000000', '金水区', 4101, 'jin shui', 'j', NULL, '金水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410106, 2, '410106000000', '上街区', 4101, 'shang jie', 's', NULL, '上街');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410108, 2, '410108000000', '惠济区', 4101, 'hui ji', 'h', NULL, '惠济');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410122, 2, '410122000000', '中牟县', 4101, 'zhong mu', 'z', NULL, '中牟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410181, 2, '410181000000', '巩义市', 4101, 'gong yi', 'g', NULL, '巩义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410182, 2, '410182000000', '荥阳市', 4101, 'xing yang', 'x', NULL, '荥阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410183, 2, '410183000000', '新密市', 4101, 'xin mi', 'x', NULL, '新密');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410184, 2, '410184000000', '新郑市', 4101, 'xin zheng', 'x', NULL, '新郑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410185, 2, '410185000000', '登封市', 4101, 'deng feng', 'd', NULL, '登封');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410202, 2, '410202000000', '龙亭区', 4102, 'long ting', 'l', NULL, '龙亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410203, 2, '410203000000', '顺河回族区', 4102, 'shun he', 's', NULL, '顺河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410204, 2, '410204000000', '鼓楼区', 4102, 'gu lou', 'g', NULL, '鼓楼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410205, 2, '410205000000', '禹王台区', 4102, 'yu wang tai', 'y', NULL, '禹王台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410212, 2, '410212000000', '祥符区', 4102, 'xiang fu', 'x', NULL, '祥符');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410221, 2, '410221000000', '杞县', 4102, 'qi xian', 'q', NULL, '杞县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410222, 2, '410222000000', '通许县', 4102, 'tong xu', 't', NULL, '通许');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410223, 2, '410223000000', '尉氏县', 4102, 'wei shi', 'w', NULL, '尉氏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410225, 2, '410225000000', '兰考县', 4102, 'lan kao', 'l', NULL, '兰考');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410302, 2, '410302000000', '老城区', 4103, 'lao cheng', 'l', NULL, '老城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410303, 2, '410303000000', '西工区', 4103, 'xi gong', 'x', NULL, '西工');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410304, 2, '410304000000', '瀍河回族区', 4103, 'chan he', 'c', NULL, '瀍河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410305, 2, '410305000000', '涧西区', 4103, 'jian xi', 'j', NULL, '涧西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410307, 2, '410307000000', '偃师区', 4103, 'yan shi', 'y', NULL, '偃师');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410308, 2, '410308000000', '孟津区', 4103, 'meng jin', 'm', NULL, '孟津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410311, 2, '410311000000', '洛龙区', 4103, 'luo long', 'l', NULL, '洛龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410323, 2, '410323000000', '新安县', 4103, 'xin an', 'x', NULL, '新安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410324, 2, '410324000000', '栾川县', 4103, 'luan chuan', 'l', NULL, '栾川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410325, 2, '410325000000', '嵩县', 4103, 'song xian', 's', NULL, '嵩县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410326, 2, '410326000000', '汝阳县', 4103, 'ru yang', 'r', NULL, '汝阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410327, 2, '410327000000', '宜阳县', 4103, 'yi yang', 'y', NULL, '宜阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410328, 2, '410328000000', '洛宁县', 4103, 'luo ning', 'l', NULL, '洛宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410329, 2, '410329000000', '伊川县', 4103, 'yi chuan', 'y', NULL, '伊川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410402, 2, '410402000000', '新华区', 4104, 'xin hua', 'x', NULL, '新华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410403, 2, '410403000000', '卫东区', 4104, 'wei dong', 'w', NULL, '卫东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410404, 2, '410404000000', '石龙区', 4104, 'shi long', 's', NULL, '石龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410411, 2, '410411000000', '湛河区', 4104, 'zhan he', 'z', NULL, '湛河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410421, 2, '410421000000', '宝丰县', 4104, 'bao feng', 'b', NULL, '宝丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410422, 2, '410422000000', '叶县', 4104, 'ye xian', 'y', NULL, '叶县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410423, 2, '410423000000', '鲁山县', 4104, 'lu shan', 'l', NULL, '鲁山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410425, 2, '410425000000', '郏县', 4104, 'jia xian', 'j', NULL, '郏县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410481, 2, '410481000000', '舞钢市', 4104, 'wu gang', 'w', NULL, '舞钢');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410482, 2, '410482000000', '汝州市', 4104, 'ru zhou', 'r', NULL, '汝州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410502, 2, '410502000000', '文峰区', 4105, 'wen feng', 'w', NULL, '文峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410503, 2, '410503000000', '北关区', 4105, 'bei guan', 'b', NULL, '北关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410505, 2, '410505000000', '殷都区', 4105, 'yin du', 'y', NULL, '殷都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410506, 2, '410506000000', '龙安区', 4105, 'long an', 'l', NULL, '龙安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410522, 2, '410522000000', '安阳县', 4105, 'an yang xian', 'a', NULL, '安阳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410523, 2, '410523000000', '汤阴县', 4105, 'tang yin', 't', NULL, '汤阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410526, 2, '410526000000', '滑县', 4105, 'hua xian', 'h', NULL, '滑县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410527, 2, '410527000000', '内黄县', 4105, 'nei huang', 'n', NULL, '内黄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410581, 2, '410581000000', '林州市', 4105, 'lin zhou', 'l', NULL, '林州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410602, 2, '410602000000', '鹤山区', 4106, 'he shan', 'h', NULL, '鹤山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410603, 2, '410603000000', '山城区', 4106, 'shan cheng', 's', NULL, '山城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410611, 2, '410611000000', '淇滨区', 4106, 'qi bin', 'q', NULL, '淇滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410621, 2, '410621000000', '浚县', 4106, 'xun xian', 'x', NULL, '浚县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410622, 2, '410622000000', '淇县', 4106, 'qi xian', 'q', NULL, '淇县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410702, 2, '410702000000', '红旗区', 4107, 'hong qi', 'h', NULL, '红旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410703, 2, '410703000000', '卫滨区', 4107, 'wei bin', 'w', NULL, '卫滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410704, 2, '410704000000', '凤泉区', 4107, 'feng quan', 'f', NULL, '凤泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410711, 2, '410711000000', '牧野区', 4107, 'mu ye', 'm', NULL, '牧野');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410721, 2, '410721000000', '新乡县', 4107, 'xin xiang xian', 'x', NULL, '新乡县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410724, 2, '410724000000', '获嘉县', 4107, 'huo jia', 'h', NULL, '获嘉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410725, 2, '410725000000', '原阳县', 4107, 'yuan yang', 'y', NULL, '原阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410726, 2, '410726000000', '延津县', 4107, 'yan jin', 'y', NULL, '延津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410727, 2, '410727000000', '封丘县', 4107, 'feng qiu', 'f', NULL, '封丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410781, 2, '410781000000', '卫辉市', 4107, 'wei hui', 'w', NULL, '卫辉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410782, 2, '410782000000', '辉县市', 4107, 'hui xian', 'h', NULL, '辉县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410783, 2, '410783000000', '长垣市', 4107, 'chang yuan', 'c', NULL, '长垣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410802, 2, '410802000000', '解放区', 4108, 'jie fang', 'j', NULL, '解放');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410803, 2, '410803000000', '中站区', 4108, 'zhong zhan', 'z', NULL, '中站');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410804, 2, '410804000000', '马村区', 4108, 'ma cun', 'm', NULL, '马村');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410811, 2, '410811000000', '山阳区', 4108, 'shan yang', 's', NULL, '山阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410821, 2, '410821000000', '修武县', 4108, 'xiu wu', 'x', NULL, '修武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410822, 2, '410822000000', '博爱县', 4108, 'bo ai', 'b', NULL, '博爱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410823, 2, '410823000000', '武陟县', 4108, 'wu zhi', 'w', NULL, '武陟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410825, 2, '410825000000', '温县', 4108, 'wen xian', 'w', NULL, '温县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410882, 2, '410882000000', '沁阳市', 4108, 'qin yang', 'q', NULL, '沁阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410883, 2, '410883000000', '孟州市', 4108, 'meng zhou', 'm', NULL, '孟州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410902, 2, '410902000000', '华龙区', 4109, 'hua long', 'h', NULL, '华龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410922, 2, '410922000000', '清丰县', 4109, 'qing feng', 'q', NULL, '清丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410923, 2, '410923000000', '南乐县', 4109, 'nan le', 'n', NULL, '南乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410926, 2, '410926000000', '范县', 4109, 'fan xian', 'f', NULL, '范县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410927, 2, '410927000000', '台前县', 4109, 'tai qian', 't', NULL, '台前');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (410928, 2, '410928000000', '濮阳县', 4109, 'pu yang xian', 'p', NULL, '濮阳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411002, 2, '411002000000', '魏都区', 4110, 'wei du', 'w', NULL, '魏都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411003, 2, '411003000000', '建安区', 4110, 'jian an', 'j', NULL, '建安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411024, 2, '411024000000', '鄢陵县', 4110, 'yan ling', 'y', NULL, '鄢陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411025, 2, '411025000000', '襄城县', 4110, 'xiang cheng', 'x', NULL, '襄城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411081, 2, '411081000000', '禹州市', 4110, 'yu zhou', 'y', NULL, '禹州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411082, 2, '411082000000', '长葛市', 4110, 'chang ge', 'c', NULL, '长葛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411102, 2, '411102000000', '源汇区', 4111, 'yuan hui', 'y', NULL, '源汇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411103, 2, '411103000000', '郾城区', 4111, 'yan cheng', 'y', NULL, '郾城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411104, 2, '411104000000', '召陵区', 4111, 'shao ling', 's', NULL, '召陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411121, 2, '411121000000', '舞阳县', 4111, 'wu yang', 'w', NULL, '舞阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411122, 2, '411122000000', '临颍县', 4111, 'lin ying', 'l', NULL, '临颍');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411202, 2, '411202000000', '湖滨区', 4112, 'hu bin', 'h', NULL, '湖滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411203, 2, '411203000000', '陕州区', 4112, 'shan zhou', 's', NULL, '陕州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411221, 2, '411221000000', '渑池县', 4112, 'mian chi', 'm', NULL, '渑池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411224, 2, '411224000000', '卢氏县', 4112, 'lu shi', 'l', NULL, '卢氏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411281, 2, '411281000000', '义马市', 4112, 'yi ma', 'y', NULL, '义马');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411282, 2, '411282000000', '灵宝市', 4112, 'ling bao', 'l', NULL, '灵宝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411302, 2, '411302000000', '宛城区', 4113, 'wan cheng', 'w', NULL, '宛城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411303, 2, '411303000000', '卧龙区', 4113, 'wo long', 'w', NULL, '卧龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411321, 2, '411321000000', '南召县', 4113, 'nan zhao', 'n', NULL, '南召');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411322, 2, '411322000000', '方城县', 4113, 'fang cheng', 'f', NULL, '方城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411323, 2, '411323000000', '西峡县', 4113, 'xi xia', 'x', NULL, '西峡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411324, 2, '411324000000', '镇平县', 4113, 'zhen ping', 'z', NULL, '镇平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411325, 2, '411325000000', '内乡县', 4113, 'nei xiang', 'n', NULL, '内乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411326, 2, '411326000000', '淅川县', 4113, 'xi chuan', 'x', NULL, '淅川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411327, 2, '411327000000', '社旗县', 4113, 'she qi', 's', NULL, '社旗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411328, 2, '411328000000', '唐河县', 4113, 'tang he', 't', NULL, '唐河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411329, 2, '411329000000', '新野县', 4113, 'xin ye', 'x', NULL, '新野');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411330, 2, '411330000000', '桐柏县', 4113, 'tong bai', 't', NULL, '桐柏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411381, 2, '411381000000', '邓州市', 4113, 'deng zhou', 'd', NULL, '邓州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411402, 2, '411402000000', '梁园区', 4114, 'liang yuan', 'l', NULL, '梁园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411403, 2, '411403000000', '睢阳区', 4114, 'sui yang', 's', NULL, '睢阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411421, 2, '411421000000', '民权县', 4114, 'min quan', 'm', NULL, '民权');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411422, 2, '411422000000', '睢县', 4114, 'sui xian', 's', NULL, '睢县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411423, 2, '411423000000', '宁陵县', 4114, 'ning ling', 'n', NULL, '宁陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411424, 2, '411424000000', '柘城县', 4114, 'zhe cheng', 'z', NULL, '柘城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411425, 2, '411425000000', '虞城县', 4114, 'yu cheng', 'y', NULL, '虞城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411426, 2, '411426000000', '夏邑县', 4114, 'xia yi', 'x', NULL, '夏邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411481, 2, '411481000000', '永城市', 4114, 'yong cheng', 'y', NULL, '永城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411502, 2, '411502000000', '浉河区', 4115, 'shi he', 's', NULL, '浉河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411503, 2, '411503000000', '平桥区', 4115, 'ping qiao', 'p', NULL, '平桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411521, 2, '411521000000', '罗山县', 4115, 'luo shan', 'l', NULL, '罗山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411522, 2, '411522000000', '光山县', 4115, 'guang shan', 'g', NULL, '光山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411523, 2, '411523000000', '新县', 4115, 'xin xian', 'x', NULL, '新县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411524, 2, '411524000000', '商城县', 4115, 'shang cheng', 's', NULL, '商城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411525, 2, '411525000000', '固始县', 4115, 'gu shi', 'g', NULL, '固始');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411526, 2, '411526000000', '潢川县', 4115, 'huang chuan', 'h', NULL, '潢川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411527, 2, '411527000000', '淮滨县', 4115, 'huai bin', 'h', NULL, '淮滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411528, 2, '411528000000', '息县', 4115, 'xi xian', 'x', NULL, '息县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411602, 2, '411602000000', '川汇区', 4116, 'chuan hui', 'c', NULL, '川汇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411603, 2, '411603000000', '淮阳区', 4116, 'huai yang', 'h', NULL, '淮阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411621, 2, '411621000000', '扶沟县', 4116, 'fu gou', 'f', NULL, '扶沟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411622, 2, '411622000000', '西华县', 4116, 'xi hua', 'x', NULL, '西华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411623, 2, '411623000000', '商水县', 4116, 'shang shui', 's', NULL, '商水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411624, 2, '411624000000', '沈丘县', 4116, 'shen qiu', 's', NULL, '沈丘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411625, 2, '411625000000', '郸城县', 4116, 'dan cheng', 'd', NULL, '郸城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411627, 2, '411627000000', '太康县', 4116, 'tai kang', 't', NULL, '太康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411628, 2, '411628000000', '鹿邑县', 4116, 'lu yi', 'l', NULL, '鹿邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411681, 2, '411681000000', '项城市', 4116, 'xiang cheng', 'x', NULL, '项城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411702, 2, '411702000000', '驿城区', 4117, 'yi cheng', 'y', NULL, '驿城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411721, 2, '411721000000', '西平县', 4117, 'xi ping', 'x', NULL, '西平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411722, 2, '411722000000', '上蔡县', 4117, 'shang cai', 's', NULL, '上蔡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411723, 2, '411723000000', '平舆县', 4117, 'ping yu', 'p', NULL, '平舆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411724, 2, '411724000000', '正阳县', 4117, 'zheng yang', 'z', NULL, '正阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411725, 2, '411725000000', '确山县', 4117, 'que shan', 'q', NULL, '确山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411726, 2, '411726000000', '泌阳县', 4117, 'bi yang', 'b', NULL, '泌阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411727, 2, '411727000000', '汝南县', 4117, 'ru nan', 'r', NULL, '汝南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411728, 2, '411728000000', '遂平县', 4117, 'sui ping', 's', NULL, '遂平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (411729, 2, '411729000000', '新蔡县', 4117, 'xin cai', 'x', NULL, '新蔡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (419001, 1, '419001000000', '济源市', 41, 'ji yuan', 'j', NULL, '济源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420102, 2, '420102000000', '江岸区', 4201, 'jiang an', 'j', NULL, '江岸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420103, 2, '420103000000', '江汉区', 4201, 'jiang han', 'j', NULL, '江汉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420104, 2, '420104000000', '硚口区', 4201, 'qiao kou', 'q', NULL, '硚口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420105, 2, '420105000000', '汉阳区', 4201, 'han yang', 'h', NULL, '汉阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420106, 2, '420106000000', '武昌区', 4201, 'wu chang', 'w', NULL, '武昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420107, 2, '420107000000', '青山区', 4201, 'qing shan', 'q', NULL, '青山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420111, 2, '420111000000', '洪山区', 4201, 'hong shan', 'h', NULL, '洪山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420112, 2, '420112000000', '东西湖区', 4201, 'dong xi hu', 'd', NULL, '东西湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420113, 2, '420113000000', '汉南区', 4201, 'han nan', 'h', NULL, '汉南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420114, 2, '420114000000', '蔡甸区', 4201, 'cai dian', 'c', NULL, '蔡甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420115, 2, '420115000000', '江夏区', 4201, 'jiang xia', 'j', NULL, '江夏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420116, 2, '420116000000', '黄陂区', 4201, 'huang pi', 'h', NULL, '黄陂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420117, 2, '420117000000', '新洲区', 4201, 'xin zhou', 'x', NULL, '新洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420202, 2, '420202000000', '黄石港区', 4202, 'huang shi gang', 'h', NULL, '黄石港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420203, 2, '420203000000', '西塞山区', 4202, 'xi sai shan', 'x', NULL, '西塞山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420204, 2, '420204000000', '下陆区', 4202, 'xia lu', 'x', NULL, '下陆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420205, 2, '420205000000', '铁山区', 4202, 'tie shan', 't', NULL, '铁山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420222, 2, '420222000000', '阳新县', 4202, 'yang xin', 'y', NULL, '阳新');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420281, 2, '420281000000', '大冶市', 4202, 'da ye', 'd', NULL, '大冶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420302, 2, '420302000000', '茅箭区', 4203, 'mao jian', 'm', NULL, '茅箭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420303, 2, '420303000000', '张湾区', 4203, 'zhang wan', 'z', NULL, '张湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420304, 2, '420304000000', '郧阳区', 4203, 'yun yang', 'y', NULL, '郧阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420322, 2, '420322000000', '郧西县', 4203, 'yun xi', 'y', NULL, '郧西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420323, 2, '420323000000', '竹山县', 4203, 'zhu shan', 'z', NULL, '竹山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420324, 2, '420324000000', '竹溪县', 4203, 'zhu xi', 'z', NULL, '竹溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420325, 2, '420325000000', '房县', 4203, 'fang xian', 'f', NULL, '房县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420381, 2, '420381000000', '丹江口市', 4203, 'dan jiang kou', 'd', NULL, '丹江口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420502, 2, '420502000000', '西陵区', 4205, 'xi ling', 'x', NULL, '西陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420503, 2, '420503000000', '伍家岗区', 4205, 'wu jia gang', 'w', NULL, '伍家岗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420504, 2, '420504000000', '点军区', 4205, 'dian jun', 'd', NULL, '点军');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420505, 2, '420505000000', '猇亭区', 4205, 'xiao ting', 'x', NULL, '猇亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420506, 2, '420506000000', '夷陵区', 4205, 'yi ling', 'y', NULL, '夷陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420525, 2, '420525000000', '远安县', 4205, 'yuan an', 'y', NULL, '远安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420526, 2, '420526000000', '兴山县', 4205, 'xing shan', 'x', NULL, '兴山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420527, 2, '420527000000', '秭归县', 4205, 'zi gui', 'z', NULL, '秭归');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420528, 2, '420528000000', '长阳土家族自治县', 4205, 'chang yang', 'c', NULL, '长阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420529, 2, '420529000000', '五峰土家族自治县', 4205, 'wu feng', 'w', NULL, '五峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420581, 2, '420581000000', '宜都市', 4205, 'yi du', 'y', NULL, '宜都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420582, 2, '420582000000', '当阳市', 4205, 'dang yang', 'd', NULL, '当阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420583, 2, '420583000000', '枝江市', 4205, 'zhi jiang', 'z', NULL, '枝江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420602, 2, '420602000000', '襄城区', 4206, 'xiang cheng', 'x', NULL, '襄城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420606, 2, '420606000000', '樊城区', 4206, 'fan cheng', 'f', NULL, '樊城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420607, 2, '420607000000', '襄州区', 4206, 'xiang zhou', 'x', NULL, '襄州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420624, 2, '420624000000', '南漳县', 4206, 'nan zhang', 'n', NULL, '南漳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420625, 2, '420625000000', '谷城县', 4206, 'gu cheng', 'g', NULL, '谷城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420626, 2, '420626000000', '保康县', 4206, 'bao kang', 'b', NULL, '保康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420682, 2, '420682000000', '老河口市', 4206, 'lao he kou', 'l', NULL, '老河口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420683, 2, '420683000000', '枣阳市', 4206, 'zao yang', 'z', NULL, '枣阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420684, 2, '420684000000', '宜城市', 4206, 'yi cheng', 'y', NULL, '宜城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420702, 2, '420702000000', '梁子湖区', 4207, 'liang zi hu', 'l', NULL, '梁子湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420703, 2, '420703000000', '华容区', 4207, 'hua rong', 'h', NULL, '华容');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420704, 2, '420704000000', '鄂城区', 4207, 'e cheng', 'e', NULL, '鄂城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420802, 2, '420802000000', '东宝区', 4208, 'dong bao', 'd', NULL, '东宝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420804, 2, '420804000000', '掇刀区', 4208, 'duo dao', 'd', NULL, '掇刀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420822, 2, '420822000000', '沙洋县', 4208, 'sha yang', 's', NULL, '沙洋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420881, 2, '420881000000', '钟祥市', 4208, 'zhong xiang', 'z', NULL, '钟祥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420882, 2, '420882000000', '京山市', 4208, 'jing shan', 'j', NULL, '京山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420902, 2, '420902000000', '孝南区', 4209, 'xiao nan', 'x', NULL, '孝南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420921, 2, '420921000000', '孝昌县', 4209, 'xiao chang', 'x', NULL, '孝昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420922, 2, '420922000000', '大悟县', 4209, 'da wu', 'd', NULL, '大悟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420923, 2, '420923000000', '云梦县', 4209, 'yun meng', 'y', NULL, '云梦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420981, 2, '420981000000', '应城市', 4209, 'ying cheng', 'y', NULL, '应城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420982, 2, '420982000000', '安陆市', 4209, 'an lu', 'a', NULL, '安陆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (420984, 2, '420984000000', '汉川市', 4209, 'han chuan', 'h', NULL, '汉川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421002, 2, '421002000000', '沙市区', 4210, 'sha shi', 's', NULL, '沙市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421003, 2, '421003000000', '荆州区', 4210, 'jing zhou qu', 'j', NULL, '荆州区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421022, 2, '421022000000', '公安县', 4210, 'gong an', 'g', NULL, '公安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421024, 2, '421024000000', '江陵县', 4210, 'jiang ling', 'j', NULL, '江陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421081, 2, '421081000000', '石首市', 4210, 'shi shou', 's', NULL, '石首');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421083, 2, '421083000000', '洪湖市', 4210, 'hong hu', 'h', NULL, '洪湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421087, 2, '421087000000', '松滋市', 4210, 'song zi', 's', NULL, '松滋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421088, 2, '421088000000', '监利市', 4210, 'jian li', 'j', NULL, '监利');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421102, 2, '421102000000', '黄州区', 4211, 'huang zhou', 'h', NULL, '黄州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421121, 2, '421121000000', '团风县', 4211, 'tuan feng', 't', NULL, '团风');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421122, 2, '421122000000', '红安县', 4211, 'hong an', 'h', NULL, '红安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421123, 2, '421123000000', '罗田县', 4211, 'luo tian', 'l', NULL, '罗田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421124, 2, '421124000000', '英山县', 4211, 'ying shan', 'y', NULL, '英山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421125, 2, '421125000000', '浠水县', 4211, 'xi shui', 'x', NULL, '浠水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421126, 2, '421126000000', '蕲春县', 4211, 'qi chun', 'q', NULL, '蕲春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421127, 2, '421127000000', '黄梅县', 4211, 'huang mei', 'h', NULL, '黄梅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421181, 2, '421181000000', '麻城市', 4211, 'ma cheng', 'm', NULL, '麻城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421182, 2, '421182000000', '武穴市', 4211, 'wu xue', 'w', NULL, '武穴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421202, 2, '421202000000', '咸安区', 4212, 'xian an', 'x', NULL, '咸安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421221, 2, '421221000000', '嘉鱼县', 4212, 'jia yu', 'j', NULL, '嘉鱼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421222, 2, '421222000000', '通城县', 4212, 'tong cheng', 't', NULL, '通城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421223, 2, '421223000000', '崇阳县', 4212, 'chong yang', 'c', NULL, '崇阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421224, 2, '421224000000', '通山县', 4212, 'tong shan', 't', NULL, '通山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421281, 2, '421281000000', '赤壁市', 4212, 'chi bi', 'c', NULL, '赤壁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421303, 2, '421303000000', '曾都区', 4213, 'zeng du', 'z', NULL, '曾都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421321, 2, '421321000000', '随县', 4213, 'sui xian', 's', NULL, '随县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (421381, 2, '421381000000', '广水市', 4213, 'guang shui', 'g', NULL, '广水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422801, 2, '422801000000', '恩施市', 4228, 'en shi shi', 'e', NULL, '恩施市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422802, 2, '422802000000', '利川市', 4228, 'li chuan', 'l', NULL, '利川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422822, 2, '422822000000', '建始县', 4228, 'jian shi', 'j', NULL, '建始');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422823, 2, '422823000000', '巴东县', 4228, 'ba dong', 'b', NULL, '巴东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422825, 2, '422825000000', '宣恩县', 4228, 'xuan en', 'x', NULL, '宣恩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422826, 2, '422826000000', '咸丰县', 4228, 'xian feng', 'x', NULL, '咸丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422827, 2, '422827000000', '来凤县', 4228, 'lai feng', 'l', NULL, '来凤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (422828, 2, '422828000000', '鹤峰县', 4228, 'he feng', 'h', NULL, '鹤峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429004, 1, '429004000000', '仙桃市', 42, 'xian tao', 'x', NULL, '仙桃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429005, 1, '429005000000', '潜江市', 42, 'qian jiang', 'q', NULL, '潜江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429006, 1, '429006000000', '天门市', 42, 'tian men', 't', NULL, '天门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429021, 1, '429021000000', '神农架林区', 42, 'shen nong jia', 's', NULL, '神农架');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430102, 2, '430102000000', '芙蓉区', 4301, 'fu rong', 'f', NULL, '芙蓉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430103, 2, '430103000000', '天心区', 4301, 'tian xin', 't', NULL, '天心');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430104, 2, '430104000000', '岳麓区', 4301, 'yue lu', 'y', NULL, '岳麓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430105, 2, '430105000000', '开福区', 4301, 'kai fu', 'k', NULL, '开福');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430111, 2, '430111000000', '雨花区', 4301, 'yu hua', 'y', NULL, '雨花');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430112, 2, '430112000000', '望城区', 4301, 'wang cheng', 'w', NULL, '望城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430121, 2, '430121000000', '长沙县', 4301, 'chang sha xian', 'c', NULL, '长沙县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430181, 2, '430181000000', '浏阳市', 4301, 'liu yang', 'l', NULL, '浏阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430182, 2, '430182000000', '宁乡市', 4301, 'ning xiang', 'n', NULL, '宁乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430202, 2, '430202000000', '荷塘区', 4302, 'he tang', 'h', NULL, '荷塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430203, 2, '430203000000', '芦淞区', 4302, 'lu song', 'l', NULL, '芦淞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430204, 2, '430204000000', '石峰区', 4302, 'shi feng', 's', NULL, '石峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430211, 2, '430211000000', '天元区', 4302, 'tian yuan', 't', NULL, '天元');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430212, 2, '430212000000', '渌口区', 4302, 'lu kou', 'l', NULL, '渌口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430223, 2, '430223000000', '攸县', 4302, 'you xian', 'y', NULL, '攸县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430224, 2, '430224000000', '茶陵县', 4302, 'cha ling', 'c', NULL, '茶陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430225, 2, '430225000000', '炎陵县', 4302, 'yan ling', 'y', NULL, '炎陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430281, 2, '430281000000', '醴陵市', 4302, 'li ling', 'l', NULL, '醴陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430302, 2, '430302000000', '雨湖区', 4303, 'yu hu', 'y', NULL, '雨湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430304, 2, '430304000000', '岳塘区', 4303, 'yue tang', 'y', NULL, '岳塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430321, 2, '430321000000', '湘潭县', 4303, 'xiang tan xian', 'x', NULL, '湘潭县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430381, 2, '430381000000', '湘乡市', 4303, 'xiang xiang', 'x', NULL, '湘乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430382, 2, '430382000000', '韶山市', 4303, 'shao shan', 's', NULL, '韶山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430405, 2, '430405000000', '珠晖区', 4304, 'zhu hui', 'z', NULL, '珠晖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430406, 2, '430406000000', '雁峰区', 4304, 'yan feng', 'y', NULL, '雁峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430407, 2, '430407000000', '石鼓区', 4304, 'shi gu', 's', NULL, '石鼓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430408, 2, '430408000000', '蒸湘区', 4304, 'zheng xiang', 'z', NULL, '蒸湘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430412, 2, '430412000000', '南岳区', 4304, 'nan yue', 'n', NULL, '南岳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430421, 2, '430421000000', '衡阳县', 4304, 'heng yang xian', 'h', NULL, '衡阳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430422, 2, '430422000000', '衡南县', 4304, 'heng nan', 'h', NULL, '衡南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430423, 2, '430423000000', '衡山县', 4304, 'heng shan', 'h', NULL, '衡山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430424, 2, '430424000000', '衡东县', 4304, 'heng dong', 'h', NULL, '衡东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430426, 2, '430426000000', '祁东县', 4304, 'qi dong', 'q', NULL, '祁东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430481, 2, '430481000000', '耒阳市', 4304, 'lei yang', 'l', NULL, '耒阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430482, 2, '430482000000', '常宁市', 4304, 'chang ning', 'c', NULL, '常宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430502, 2, '430502000000', '双清区', 4305, 'shuang qing', 's', NULL, '双清');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430503, 2, '430503000000', '大祥区', 4305, 'da xiang', 'd', NULL, '大祥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430511, 2, '430511000000', '北塔区', 4305, 'bei ta', 'b', NULL, '北塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430522, 2, '430522000000', '新邵县', 4305, 'xin shao', 'x', NULL, '新邵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430523, 2, '430523000000', '邵阳县', 4305, 'shao yang xian', 's', NULL, '邵阳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430524, 2, '430524000000', '隆回县', 4305, 'long hui', 'l', NULL, '隆回');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430525, 2, '430525000000', '洞口县', 4305, 'dong kou', 'd', NULL, '洞口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430527, 2, '430527000000', '绥宁县', 4305, 'sui ning', 's', NULL, '绥宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430528, 2, '430528000000', '新宁县', 4305, 'xin ning', 'x', NULL, '新宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430529, 2, '430529000000', '城步苗族自治县', 4305, 'cheng bu', 'c', NULL, '城步');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430581, 2, '430581000000', '武冈市', 4305, 'wu gang', 'w', NULL, '武冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430582, 2, '430582000000', '邵东市', 4305, 'shao dong', 's', NULL, '邵东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430602, 2, '430602000000', '岳阳楼区', 4306, 'yue yang lou', 'y', NULL, '岳阳楼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430603, 2, '430603000000', '云溪区', 4306, 'yun xi', 'y', NULL, '云溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430611, 2, '430611000000', '君山区', 4306, 'jun shan', 'j', NULL, '君山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430621, 2, '430621000000', '岳阳县', 4306, 'yue yang xian', 'y', NULL, '岳阳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430623, 2, '430623000000', '华容县', 4306, 'hua rong', 'h', NULL, '华容');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430624, 2, '430624000000', '湘阴县', 4306, 'xiang yin', 'x', NULL, '湘阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430626, 2, '430626000000', '平江县', 4306, 'ping jiang', 'p', NULL, '平江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430681, 2, '430681000000', '汨罗市', 4306, 'mi luo', 'm', NULL, '汨罗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430682, 2, '430682000000', '临湘市', 4306, 'lin xiang', 'l', NULL, '临湘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430702, 2, '430702000000', '武陵区', 4307, 'wu ling', 'w', NULL, '武陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430703, 2, '430703000000', '鼎城区', 4307, 'ding cheng', 'd', NULL, '鼎城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430721, 2, '430721000000', '安乡县', 4307, 'an xiang', 'a', NULL, '安乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430722, 2, '430722000000', '汉寿县', 4307, 'han shou', 'h', NULL, '汉寿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430723, 2, '430723000000', '澧县', 4307, 'li xian', 'l', NULL, '澧县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430724, 2, '430724000000', '临澧县', 4307, 'lin li', 'l', NULL, '临澧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430725, 2, '430725000000', '桃源县', 4307, 'tao yuan', 't', NULL, '桃源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430726, 2, '430726000000', '石门县', 4307, 'shi men', 's', NULL, '石门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430781, 2, '430781000000', '津市市', 4307, 'jin shi', 'j', NULL, '津市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430802, 2, '430802000000', '永定区', 4308, 'yong ding', 'y', NULL, '永定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430811, 2, '430811000000', '武陵源区', 4308, 'wu ling yuan', 'w', NULL, '武陵源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430821, 2, '430821000000', '慈利县', 4308, 'ci li', 'c', NULL, '慈利');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430822, 2, '430822000000', '桑植县', 4308, 'sang zhi', 's', NULL, '桑植');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430902, 2, '430902000000', '资阳区', 4309, 'zi yang', 'z', NULL, '资阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430903, 2, '430903000000', '赫山区', 4309, 'he shan', 'h', NULL, '赫山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430921, 2, '430921000000', '南县', 4309, 'nan xian', 'n', NULL, '南县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430922, 2, '430922000000', '桃江县', 4309, 'tao jiang', 't', NULL, '桃江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430923, 2, '430923000000', '安化县', 4309, 'an hua', 'a', NULL, '安化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (430981, 2, '430981000000', '沅江市', 4309, 'yuan jiang', 'y', NULL, '沅江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431002, 2, '431002000000', '北湖区', 4310, 'bei hu', 'b', NULL, '北湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431003, 2, '431003000000', '苏仙区', 4310, 'su xian', 's', NULL, '苏仙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431021, 2, '431021000000', '桂阳县', 4310, 'gui yang', 'g', NULL, '桂阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431022, 2, '431022000000', '宜章县', 4310, 'yi zhang', 'y', NULL, '宜章');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431023, 2, '431023000000', '永兴县', 4310, 'yong xing', 'y', NULL, '永兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431024, 2, '431024000000', '嘉禾县', 4310, 'jia he', 'j', NULL, '嘉禾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431025, 2, '431025000000', '临武县', 4310, 'lin wu', 'l', NULL, '临武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431026, 2, '431026000000', '汝城县', 4310, 'ru cheng', 'r', NULL, '汝城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431027, 2, '431027000000', '桂东县', 4310, 'gui dong', 'g', NULL, '桂东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431028, 2, '431028000000', '安仁县', 4310, 'an ren', 'a', NULL, '安仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431081, 2, '431081000000', '资兴市', 4310, 'zi xing', 'z', NULL, '资兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431102, 2, '431102000000', '零陵区', 4311, 'ling ling', 'l', NULL, '零陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431103, 2, '431103000000', '冷水滩区', 4311, 'leng shui tan', 'l', NULL, '冷水滩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431122, 2, '431122000000', '东安县', 4311, 'dong an', 'd', NULL, '东安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431123, 2, '431123000000', '双牌县', 4311, 'shuang pai', 's', NULL, '双牌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431124, 2, '431124000000', '道县', 4311, 'dao xian', 'd', NULL, '道县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431125, 2, '431125000000', '江永县', 4311, 'jiang yong', 'j', NULL, '江永');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431126, 2, '431126000000', '宁远县', 4311, 'ning yuan', 'n', NULL, '宁远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431127, 2, '431127000000', '蓝山县', 4311, 'lan shan', 'l', NULL, '蓝山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431128, 2, '431128000000', '新田县', 4311, 'xin tian', 'x', NULL, '新田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431129, 2, '431129000000', '江华瑶族自治县', 4311, 'jiang hua', 'j', NULL, '江华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431181, 2, '431181000000', '祁阳市', 4311, 'qi yang', 'q', NULL, '祁阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431202, 2, '431202000000', '鹤城区', 4312, 'he cheng', 'h', NULL, '鹤城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431221, 2, '431221000000', '中方县', 4312, 'zhong fang', 'z', NULL, '中方');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431222, 2, '431222000000', '沅陵县', 4312, 'yuan ling', 'y', NULL, '沅陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431223, 2, '431223000000', '辰溪县', 4312, 'chen xi', 'c', NULL, '辰溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431224, 2, '431224000000', '溆浦县', 4312, 'xu pu', 'x', NULL, '溆浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431225, 2, '431225000000', '会同县', 4312, 'hui tong', 'h', NULL, '会同');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431226, 2, '431226000000', '麻阳苗族自治县', 4312, 'ma yang', 'm', NULL, '麻阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431227, 2, '431227000000', '新晃侗族自治县', 4312, 'xin huang', 'x', NULL, '新晃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431228, 2, '431228000000', '芷江侗族自治县', 4312, 'zhi jiang', 'z', NULL, '芷江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431229, 2, '431229000000', '靖州苗族侗族自治县', 4312, 'jing zhou', 'j', NULL, '靖州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431230, 2, '431230000000', '通道侗族自治县', 4312, 'tong dao', 't', NULL, '通道');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431281, 2, '431281000000', '洪江市', 4312, 'hong jiang', 'h', NULL, '洪江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431302, 2, '431302000000', '娄星区', 4313, 'lou xing', 'l', NULL, '娄星');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431321, 2, '431321000000', '双峰县', 4313, 'shuang feng', 's', NULL, '双峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431322, 2, '431322000000', '新化县', 4313, 'xin hua', 'x', NULL, '新化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431381, 2, '431381000000', '冷水江市', 4313, 'leng shui jiang', 'l', NULL, '冷水江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (431382, 2, '431382000000', '涟源市', 4313, 'lian yuan', 'l', NULL, '涟源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433101, 2, '433101000000', '吉首市', 4331, 'ji shou', 'j', NULL, '吉首');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433122, 2, '433122000000', '泸溪县', 4331, 'lu xi', 'l', NULL, '泸溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433123, 2, '433123000000', '凤凰县', 4331, 'feng huang', 'f', NULL, '凤凰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433124, 2, '433124000000', '花垣县', 4331, 'hua yuan', 'h', NULL, '花垣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433125, 2, '433125000000', '保靖县', 4331, 'bao jing', 'b', NULL, '保靖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433126, 2, '433126000000', '古丈县', 4331, 'gu zhang', 'g', NULL, '古丈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433127, 2, '433127000000', '永顺县', 4331, 'yong shun', 'y', NULL, '永顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (433130, 2, '433130000000', '龙山县', 4331, 'long shan', 'l', NULL, '龙山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440103, 2, '440103000000', '荔湾区', 4401, 'li wan', 'l', NULL, '荔湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440104, 2, '440104000000', '越秀区', 4401, 'yue xiu', 'y', NULL, '越秀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440105, 2, '440105000000', '海珠区', 4401, 'hai zhu', 'h', NULL, '海珠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440106, 2, '440106000000', '天河区', 4401, 'tian he', 't', NULL, '天河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440111, 2, '440111000000', '白云区', 4401, 'bai yun', 'b', NULL, '白云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440112, 2, '440112000000', '黄埔区', 4401, 'huang pu', 'h', NULL, '黄埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440113, 2, '440113000000', '番禺区', 4401, 'pan yu', 'p', NULL, '番禺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440114, 2, '440114000000', '花都区', 4401, 'hua du', 'h', NULL, '花都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440115, 2, '440115000000', '南沙区', 4401, 'nan sha', 'n', NULL, '南沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440117, 2, '440117000000', '从化区', 4401, 'cong hua', 'c', NULL, '从化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440118, 2, '440118000000', '增城区', 4401, 'zeng cheng', 'z', NULL, '增城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440203, 2, '440203000000', '武江区', 4402, 'wu jiang', 'w', NULL, '武江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440204, 2, '440204000000', '浈江区', 4402, 'zhen jiang', 'z', NULL, '浈江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440205, 2, '440205000000', '曲江区', 4402, 'qu jiang', 'q', NULL, '曲江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440222, 2, '440222000000', '始兴县', 4402, 'shi xing', 's', NULL, '始兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440224, 2, '440224000000', '仁化县', 4402, 'ren hua', 'r', NULL, '仁化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440229, 2, '440229000000', '翁源县', 4402, 'weng yuan', 'w', NULL, '翁源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440232, 2, '440232000000', '乳源瑶族自治县', 4402, 'ru yuan', 'r', NULL, '乳源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440233, 2, '440233000000', '新丰县', 4402, 'xin feng', 'x', NULL, '新丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440281, 2, '440281000000', '乐昌市', 4402, 'le chang', 'l', NULL, '乐昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440282, 2, '440282000000', '南雄市', 4402, 'nan xiong', 'n', NULL, '南雄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440303, 2, '440303000000', '罗湖区', 4403, 'luo hu', 'l', NULL, '罗湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440304, 2, '440304000000', '福田区', 4403, 'fu tian', 'f', NULL, '福田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440305, 2, '440305000000', '南山区', 4403, 'nan shan', 'n', NULL, '南山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440306, 2, '440306000000', '宝安区', 4403, 'bao an', 'b', NULL, '宝安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440307, 2, '440307000000', '龙岗区', 4403, 'long gang', 'l', NULL, '龙岗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440308, 2, '440308000000', '盐田区', 4403, 'yan tian', 'y', NULL, '盐田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440309, 2, '440309000000', '龙华区', 4403, 'long hua', 'l', NULL, '龙华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440310, 2, '440310000000', '坪山区', 4403, 'ping shan', 'p', NULL, '坪山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440311, 2, '440311000000', '光明区', 4403, 'guang ming', 'g', NULL, '光明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440402, 2, '440402000000', '香洲区', 4404, 'xiang zhou', 'x', NULL, '香洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440403, 2, '440403000000', '斗门区', 4404, 'dou men', 'd', NULL, '斗门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440404, 2, '440404000000', '金湾区', 4404, 'jin wan', 'j', NULL, '金湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440507, 2, '440507000000', '龙湖区', 4405, 'long hu', 'l', NULL, '龙湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440511, 2, '440511000000', '金平区', 4405, 'jin ping', 'j', NULL, '金平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440512, 2, '440512000000', '濠江区', 4405, 'hao jiang', 'h', NULL, '濠江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440513, 2, '440513000000', '潮阳区', 4405, 'chao yang', 'c', NULL, '潮阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440514, 2, '440514000000', '潮南区', 4405, 'chao nan', 'c', NULL, '潮南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440515, 2, '440515000000', '澄海区', 4405, 'cheng hai', 'c', NULL, '澄海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440523, 2, '440523000000', '南澳县', 4405, 'nan ao', 'n', NULL, '南澳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440604, 2, '440604000000', '禅城区', 4406, 'chan cheng', 'c', NULL, '禅城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440605, 2, '440605000000', '南海区', 4406, 'nan hai', 'n', NULL, '南海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440606, 2, '440606000000', '顺德区', 4406, 'shun de', 's', NULL, '顺德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440607, 2, '440607000000', '三水区', 4406, 'san shui', 's', NULL, '三水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440608, 2, '440608000000', '高明区', 4406, 'gao ming', 'g', NULL, '高明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440703, 2, '440703000000', '蓬江区', 4407, 'peng jiang', 'p', NULL, '蓬江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440704, 2, '440704000000', '江海区', 4407, 'jiang hai', 'j', NULL, '江海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440705, 2, '440705000000', '新会区', 4407, 'xin hui', 'x', NULL, '新会');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440781, 2, '440781000000', '台山市', 4407, 'tai shan', 't', NULL, '台山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440783, 2, '440783000000', '开平市', 4407, 'kai ping', 'k', NULL, '开平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440784, 2, '440784000000', '鹤山市', 4407, 'he shan', 'h', NULL, '鹤山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440785, 2, '440785000000', '恩平市', 4407, 'en ping', 'e', NULL, '恩平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440802, 2, '440802000000', '赤坎区', 4408, 'chi kan', 'c', NULL, '赤坎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440803, 2, '440803000000', '霞山区', 4408, 'xia shan', 'x', NULL, '霞山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440804, 2, '440804000000', '坡头区', 4408, 'po tou', 'p', NULL, '坡头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440811, 2, '440811000000', '麻章区', 4408, 'ma zhang', 'm', NULL, '麻章');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440823, 2, '440823000000', '遂溪县', 4408, 'sui xi', 's', NULL, '遂溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440825, 2, '440825000000', '徐闻县', 4408, 'xu wen', 'x', NULL, '徐闻');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440881, 2, '440881000000', '廉江市', 4408, 'lian jiang', 'l', NULL, '廉江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440882, 2, '440882000000', '雷州市', 4408, 'lei zhou', 'l', NULL, '雷州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440883, 2, '440883000000', '吴川市', 4408, 'wu chuan', 'w', NULL, '吴川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440902, 2, '440902000000', '茂南区', 4409, 'mao nan', 'm', NULL, '茂南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440904, 2, '440904000000', '电白区', 4409, 'dian bai', 'd', NULL, '电白');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440981, 2, '440981000000', '高州市', 4409, 'gao zhou', 'g', NULL, '高州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440982, 2, '440982000000', '化州市', 4409, 'hua zhou', 'h', NULL, '化州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (440983, 2, '440983000000', '信宜市', 4409, 'xin yi', 'x', NULL, '信宜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441202, 2, '441202000000', '端州区', 4412, 'duan zhou', 'd', NULL, '端州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441203, 2, '441203000000', '鼎湖区', 4412, 'ding hu', 'd', NULL, '鼎湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441204, 2, '441204000000', '高要区', 4412, 'gao yao', 'g', NULL, '高要');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441223, 2, '441223000000', '广宁县', 4412, 'guang ning', 'g', NULL, '广宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441224, 2, '441224000000', '怀集县', 4412, 'huai ji', 'h', NULL, '怀集');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441225, 2, '441225000000', '封开县', 4412, 'feng kai', 'f', NULL, '封开');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441226, 2, '441226000000', '德庆县', 4412, 'de qing', 'd', NULL, '德庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441284, 2, '441284000000', '四会市', 4412, 'si hui', 's', NULL, '四会');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441302, 2, '441302000000', '惠城区', 4413, 'hui cheng', 'h', NULL, '惠城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441303, 2, '441303000000', '惠阳区', 4413, 'hui yang', 'h', NULL, '惠阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441322, 2, '441322000000', '博罗县', 4413, 'bo luo', 'b', NULL, '博罗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441323, 2, '441323000000', '惠东县', 4413, 'hui dong', 'h', NULL, '惠东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441324, 2, '441324000000', '龙门县', 4413, 'long men', 'l', NULL, '龙门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441402, 2, '441402000000', '梅江区', 4414, 'mei jiang', 'm', NULL, '梅江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441403, 2, '441403000000', '梅县区', 4414, 'mei xian', 'm', NULL, '梅县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441422, 2, '441422000000', '大埔县', 4414, 'da bu', 'd', NULL, '大埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441423, 2, '441423000000', '丰顺县', 4414, 'feng shun', 'f', NULL, '丰顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441424, 2, '441424000000', '五华县', 4414, 'wu hua', 'w', NULL, '五华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441426, 2, '441426000000', '平远县', 4414, 'ping yuan', 'p', NULL, '平远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441427, 2, '441427000000', '蕉岭县', 4414, 'jiao ling', 'j', NULL, '蕉岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441481, 2, '441481000000', '兴宁市', 4414, 'xing ning', 'x', NULL, '兴宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441502, 2, '441502000000', '城区', 4415, 'cheng qu', 'c', NULL, '城区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441521, 2, '441521000000', '海丰县', 4415, 'hai feng', 'h', NULL, '海丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441523, 2, '441523000000', '陆河县', 4415, 'lu he', 'l', NULL, '陆河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441581, 2, '441581000000', '陆丰市', 4415, 'lu feng', 'l', NULL, '陆丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441602, 2, '441602000000', '源城区', 4416, 'yuan cheng', 'y', NULL, '源城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441621, 2, '441621000000', '紫金县', 4416, 'zi jin', 'z', NULL, '紫金');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441622, 2, '441622000000', '龙川县', 4416, 'long chuan', 'l', NULL, '龙川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441623, 2, '441623000000', '连平县', 4416, 'lian ping', 'l', NULL, '连平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441624, 2, '441624000000', '和平县', 4416, 'he ping', 'h', NULL, '和平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441625, 2, '441625000000', '东源县', 4416, 'dong yuan', 'd', NULL, '东源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441702, 2, '441702000000', '江城区', 4417, 'jiang cheng', 'j', NULL, '江城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441704, 2, '441704000000', '阳东区', 4417, 'yang dong', 'y', NULL, '阳东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441721, 2, '441721000000', '阳西县', 4417, 'yang xi', 'y', NULL, '阳西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441781, 2, '441781000000', '阳春市', 4417, 'yang chun', 'y', NULL, '阳春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441802, 2, '441802000000', '清城区', 4418, 'qing cheng', 'q', NULL, '清城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441803, 2, '441803000000', '清新区', 4418, 'qing xin qu', 'q', NULL, '清新区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441821, 2, '441821000000', '佛冈县', 4418, 'fo gang', 'f', NULL, '佛冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441823, 2, '441823000000', '阳山县', 4418, 'yang shan', 'y', NULL, '阳山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441825, 2, '441825000000', '连山壮族瑶族自治县', 4418, 'lian shan', 'l', NULL, '连山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441826, 2, '441826000000', '连南瑶族自治县', 4418, 'lian nan', 'l', NULL, '连南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441881, 2, '441881000000', '英德市', 4418, 'ying de', 'y', NULL, '英德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441882, 2, '441882000000', '连州市', 4418, 'lian zhou', 'l', NULL, '连州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (441900, 2, '441900000000', '东莞市', 4419, 'dong guan', 'd', NULL, '东莞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (442000, 2, '442000000000', '中山市', 4420, 'zhong shan', 'z', NULL, '中山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445102, 2, '445102000000', '湘桥区', 4451, 'xiang qiao', 'x', NULL, '湘桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445103, 2, '445103000000', '潮安区', 4451, 'chao an', 'c', NULL, '潮安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445122, 2, '445122000000', '饶平县', 4451, 'rao ping', 'r', NULL, '饶平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445202, 2, '445202000000', '榕城区', 4452, 'rong cheng', 'r', NULL, '榕城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445203, 2, '445203000000', '揭东区', 4452, 'jie dong', 'j', NULL, '揭东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445222, 2, '445222000000', '揭西县', 4452, 'jie xi', 'j', NULL, '揭西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445224, 2, '445224000000', '惠来县', 4452, 'hui lai', 'h', NULL, '惠来');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445281, 2, '445281000000', '普宁市', 4452, 'pu ning', 'p', NULL, '普宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445302, 2, '445302000000', '云城区', 4453, 'yun cheng', 'y', NULL, '云城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445303, 2, '445303000000', '云安区', 4453, 'yun an', 'y', NULL, '云安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445321, 2, '445321000000', '新兴县', 4453, 'xin xing', 'x', NULL, '新兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445322, 2, '445322000000', '郁南县', 4453, 'yu nan', 'y', NULL, '郁南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (445381, 2, '445381000000', '罗定市', 4453, 'luo ding', 'l', NULL, '罗定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450102, 2, '450102000000', '兴宁区', 4501, 'xing ning', 'x', NULL, '兴宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450103, 2, '450103000000', '青秀区', 4501, 'qing xiu', 'q', NULL, '青秀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450105, 2, '450105000000', '江南区', 4501, 'jiang nan', 'j', NULL, '江南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450107, 2, '450107000000', '西乡塘区', 4501, 'xi xiang tang', 'x', NULL, '西乡塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450108, 2, '450108000000', '良庆区', 4501, 'liang qing', 'l', NULL, '良庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450109, 2, '450109000000', '邕宁区', 4501, 'yong ning', 'y', NULL, '邕宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450110, 2, '450110000000', '武鸣区', 4501, 'wu ming', 'w', NULL, '武鸣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450123, 2, '450123000000', '隆安县', 4501, 'long an', 'l', NULL, '隆安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450124, 2, '450124000000', '马山县', 4501, 'ma shan', 'm', NULL, '马山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450125, 2, '450125000000', '上林县', 4501, 'shang lin', 's', NULL, '上林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450126, 2, '450126000000', '宾阳县', 4501, 'bin yang', 'b', NULL, '宾阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450181, 2, '450181000000', '横州市', 4501, 'heng zhou', 'h', NULL, '横州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450202, 2, '450202000000', '城中区', 4502, 'cheng zhong', 'c', NULL, '城中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450203, 2, '450203000000', '鱼峰区', 4502, 'yu feng', 'y', NULL, '鱼峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450204, 2, '450204000000', '柳南区', 4502, 'liu nan', 'l', NULL, '柳南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450205, 2, '450205000000', '柳北区', 4502, 'liu bei', 'l', NULL, '柳北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450206, 2, '450206000000', '柳江区', 4502, 'liu jiang', 'l', NULL, '柳江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450222, 2, '450222000000', '柳城县', 4502, 'liu cheng', 'l', NULL, '柳城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450223, 2, '450223000000', '鹿寨县', 4502, 'lu zhai', 'l', NULL, '鹿寨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450224, 2, '450224000000', '融安县', 4502, 'rong an', 'r', NULL, '融安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450225, 2, '450225000000', '融水苗族自治县', 4502, 'rong shui', 'r', NULL, '融水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450226, 2, '450226000000', '三江侗族自治县', 4502, 'san jiang', 's', NULL, '三江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450302, 2, '450302000000', '秀峰区', 4503, 'xiu feng', 'x', NULL, '秀峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450303, 2, '450303000000', '叠彩区', 4503, 'die cai', 'd', NULL, '叠彩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450304, 2, '450304000000', '象山区', 4503, 'xiang shan', 'x', NULL, '象山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450305, 2, '450305000000', '七星区', 4503, 'qi xing', 'q', NULL, '七星');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450311, 2, '450311000000', '雁山区', 4503, 'yan shan', 'y', NULL, '雁山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450312, 2, '450312000000', '临桂区', 4503, 'lin gui', 'l', NULL, '临桂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450321, 2, '450321000000', '阳朔县', 4503, 'yang shuo', 'y', NULL, '阳朔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450323, 2, '450323000000', '灵川县', 4503, 'ling chuan', 'l', NULL, '灵川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450324, 2, '450324000000', '全州县', 4503, 'quan zhou', 'q', NULL, '全州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450325, 2, '450325000000', '兴安县', 4503, 'xing an', 'x', NULL, '兴安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450326, 2, '450326000000', '永福县', 4503, 'yong fu', 'y', NULL, '永福');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450327, 2, '450327000000', '灌阳县', 4503, 'guan yang', 'g', NULL, '灌阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450328, 2, '450328000000', '龙胜各族自治县', 4503, 'long sheng', 'l', NULL, '龙胜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450329, 2, '450329000000', '资源县', 4503, 'zi yuan', 'z', NULL, '资源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450330, 2, '450330000000', '平乐县', 4503, 'ping le', 'p', NULL, '平乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450332, 2, '450332000000', '恭城瑶族自治县', 4503, 'gong cheng', 'g', NULL, '恭城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450381, 2, '450381000000', '荔浦市', 4503, 'li pu', 'l', NULL, '荔浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450403, 2, '450403000000', '万秀区', 4504, 'wan xiu', 'w', NULL, '万秀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450405, 2, '450405000000', '长洲区', 4504, 'chang zhou', 'c', NULL, '长洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450406, 2, '450406000000', '龙圩区', 4504, 'long xu', 'l', NULL, '龙圩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450421, 2, '450421000000', '苍梧县', 4504, 'cang wu', 'c', NULL, '苍梧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450422, 2, '450422000000', '藤县', 4504, 'teng xian', 't', NULL, '藤县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450423, 2, '450423000000', '蒙山县', 4504, 'meng shan', 'm', NULL, '蒙山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450481, 2, '450481000000', '岑溪市', 4504, 'cen xi', 'c', NULL, '岑溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450502, 2, '450502000000', '海城区', 4505, 'hai cheng', 'h', NULL, '海城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450503, 2, '450503000000', '银海区', 4505, 'yin hai', 'y', NULL, '银海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450512, 2, '450512000000', '铁山港区', 4505, 'tie shan gang', 't', NULL, '铁山港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450521, 2, '450521000000', '合浦县', 4505, 'he pu', 'h', NULL, '合浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450602, 2, '450602000000', '港口区', 4506, 'gang kou', 'g', NULL, '港口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450603, 2, '450603000000', '防城区', 4506, 'fang cheng', 'f', NULL, '防城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450621, 2, '450621000000', '上思县', 4506, 'shang si', 's', NULL, '上思');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450681, 2, '450681000000', '东兴市', 4506, 'dong xing', 'd', NULL, '东兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450702, 2, '450702000000', '钦南区', 4507, 'qin nan', 'q', NULL, '钦南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450703, 2, '450703000000', '钦北区', 4507, 'qin bei', 'q', NULL, '钦北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450721, 2, '450721000000', '灵山县', 4507, 'ling shan', 'l', NULL, '灵山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450722, 2, '450722000000', '浦北县', 4507, 'pu bei', 'p', NULL, '浦北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450802, 2, '450802000000', '港北区', 4508, 'gang bei', 'g', NULL, '港北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450803, 2, '450803000000', '港南区', 4508, 'gang nan', 'g', NULL, '港南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450804, 2, '450804000000', '覃塘区', 4508, 'qin tang', 'q', NULL, '覃塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450821, 2, '450821000000', '平南县', 4508, 'ping nan', 'p', NULL, '平南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450881, 2, '450881000000', '桂平市', 4508, 'gui ping', 'g', NULL, '桂平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450902, 2, '450902000000', '玉州区', 4509, 'yu zhou', 'y', NULL, '玉州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450903, 2, '450903000000', '福绵区', 4509, 'fu mian', 'f', NULL, '福绵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450921, 2, '450921000000', '容县', 4509, 'rong xian', 'r', NULL, '容县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450922, 2, '450922000000', '陆川县', 4509, 'lu chuan', 'l', NULL, '陆川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450923, 2, '450923000000', '博白县', 4509, 'bo bai', 'b', NULL, '博白');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450924, 2, '450924000000', '兴业县', 4509, 'xing ye', 'x', NULL, '兴业');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (450981, 2, '450981000000', '北流市', 4509, 'bei liu', 'b', NULL, '北流');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451002, 2, '451002000000', '右江区', 4510, 'you jiang', 'y', NULL, '右江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451003, 2, '451003000000', '田阳区', 4510, 'tian yang', 't', NULL, '田阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451022, 2, '451022000000', '田东县', 4510, 'tian dong', 't', NULL, '田东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451024, 2, '451024000000', '德保县', 4510, 'de bao', 'd', NULL, '德保');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451026, 2, '451026000000', '那坡县', 4510, 'na po', 'n', NULL, '那坡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451027, 2, '451027000000', '凌云县', 4510, 'ling yun', 'l', NULL, '凌云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451028, 2, '451028000000', '乐业县', 4510, 'le ye', 'l', NULL, '乐业');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451029, 2, '451029000000', '田林县', 4510, 'tian lin', 't', NULL, '田林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451030, 2, '451030000000', '西林县', 4510, 'xi lin', 'x', NULL, '西林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451031, 2, '451031000000', '隆林各族自治县', 4510, 'long lin', 'l', NULL, '隆林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451081, 2, '451081000000', '靖西市', 4510, 'jing xi', 'j', NULL, '靖西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451082, 2, '451082000000', '平果市', 4510, 'ping guo', 'p', NULL, '平果');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451102, 2, '451102000000', '八步区', 4511, 'ba bu', 'b', NULL, '八步');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451103, 2, '451103000000', '平桂区', 4511, 'ping gui', 'p', NULL, '平桂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451121, 2, '451121000000', '昭平县', 4511, 'zhao ping', 'z', NULL, '昭平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451122, 2, '451122000000', '钟山县', 4511, 'zhong shan', 'z', NULL, '钟山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451123, 2, '451123000000', '富川瑶族自治县', 4511, 'fu chuan', 'f', NULL, '富川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451202, 2, '451202000000', '金城江区', 4512, 'jin cheng jiang', 'j', NULL, '金城江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451203, 2, '451203000000', '宜州区', 4512, 'yi zhou', 'y', NULL, '宜州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451221, 2, '451221000000', '南丹县', 4512, 'nan dan', 'n', NULL, '南丹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451222, 2, '451222000000', '天峨县', 4512, 'tian e', 't', NULL, '天峨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451223, 2, '451223000000', '凤山县', 4512, 'feng shan', 'f', NULL, '凤山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451224, 2, '451224000000', '东兰县', 4512, 'dong lan', 'd', NULL, '东兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451225, 2, '451225000000', '罗城仫佬族自治县', 4512, 'luo cheng', 'l', NULL, '罗城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451226, 2, '451226000000', '环江毛南族自治县', 4512, 'huan jiang', 'h', NULL, '环江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451227, 2, '451227000000', '巴马瑶族自治县', 4512, 'ba ma', 'b', NULL, '巴马');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451228, 2, '451228000000', '都安瑶族自治县', 4512, 'du an', 'd', NULL, '都安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451229, 2, '451229000000', '大化瑶族自治县', 4512, 'da hua', 'd', NULL, '大化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451302, 2, '451302000000', '兴宾区', 4513, 'xing bin', 'x', NULL, '兴宾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451321, 2, '451321000000', '忻城县', 4513, 'xin cheng', 'x', NULL, '忻城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451322, 2, '451322000000', '象州县', 4513, 'xiang zhou', 'x', NULL, '象州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451323, 2, '451323000000', '武宣县', 4513, 'wu xuan', 'w', NULL, '武宣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451324, 2, '451324000000', '金秀瑶族自治县', 4513, 'jin xiu', 'j', NULL, '金秀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451381, 2, '451381000000', '合山市', 4513, 'he shan', 'h', NULL, '合山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451402, 2, '451402000000', '江州区', 4514, 'jiang zhou', 'j', NULL, '江州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451421, 2, '451421000000', '扶绥县', 4514, 'fu sui', 'f', NULL, '扶绥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451422, 2, '451422000000', '宁明县', 4514, 'ning ming', 'n', NULL, '宁明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451423, 2, '451423000000', '龙州县', 4514, 'long zhou', 'l', NULL, '龙州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451424, 2, '451424000000', '大新县', 4514, 'da xin', 'd', NULL, '大新');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451425, 2, '451425000000', '天等县', 4514, 'tian deng', 't', NULL, '天等');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (451481, 2, '451481000000', '凭祥市', 4514, 'ping xiang', 'p', NULL, '凭祥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460105, 2, '460105000000', '秀英区', 4601, 'xiu ying', 'x', NULL, '秀英');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460106, 2, '460106000000', '龙华区', 4601, 'long hua', 'l', NULL, '龙华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460107, 2, '460107000000', '琼山区', 4601, 'qiong shan', 'q', NULL, '琼山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460108, 2, '460108000000', '美兰区', 4601, 'mei lan', 'm', NULL, '美兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460202, 2, '460202000000', '海棠区', 4602, 'hai tang', 'h', NULL, '海棠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460203, 2, '460203000000', '吉阳区', 4602, 'ji yang', 'j', NULL, '吉阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460204, 2, '460204000000', '天涯区', 4602, 'tian ya', 't', NULL, '天涯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460205, 2, '460205000000', '崖州区', 4602, 'ya zhou', 'y', NULL, '崖州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460301, 2, '460301000000', '西沙区', 4603, 'xi sha', 'x', NULL, '西沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460302, 2, '460302000000', '南沙区', 4603, 'nan sha', 'n', NULL, '南沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (460400, 2, '460400000000', '儋州市', 4604, 'dan zhou', 'd', NULL, '儋州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469001, 1, '469001000000', '五指山市', 46, 'wu zhi shan', 'w', NULL, '五指山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469002, 1, '469002000000', '琼海市', 46, 'qiong hai', 'q', NULL, '琼海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469005, 1, '469005000000', '文昌市', 46, 'wen chang', 'w', NULL, '文昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469006, 1, '469006000000', '万宁市', 46, 'wan ning', 'w', NULL, '万宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469007, 1, '469007000000', '东方市', 46, 'dong fang', 'd', NULL, '东方');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469021, 1, '469021000000', '定安县', 46, 'ding an', 'd', NULL, '定安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469022, 1, '469022000000', '屯昌县', 46, 'tun chang', 't', NULL, '屯昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469023, 1, '469023000000', '澄迈县', 46, 'cheng mai', 'c', NULL, '澄迈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469024, 1, '469024000000', '临高县', 46, 'lin gao', 'l', NULL, '临高');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469025, 1, '469025000000', '白沙黎族自治县', 46, 'bai sha', 'b', NULL, '白沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469026, 1, '469026000000', '昌江黎族自治县', 46, 'chang jiang', 'c', NULL, '昌江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469027, 1, '469027000000', '乐东黎族自治县', 46, 'le dong', 'l', NULL, '乐东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469028, 1, '469028000000', '陵水黎族自治县', 46, 'ling shui', 'l', NULL, '陵水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469029, 1, '469029000000', '保亭黎族苗族自治县', 46, 'bao ting', 'b', NULL, '保亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469030, 1, '469030000000', '琼中黎族苗族自治县', 46, 'qiong zhong', 'q', NULL, '琼中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500101, 2, '500101000000', '万州区', 5001, 'wan zhou', 'w', NULL, '万州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500102, 2, '500102000000', '涪陵区', 5001, 'fu ling', 'f', NULL, '涪陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500103, 2, '500103000000', '渝中区', 5001, 'yu zhong', 'y', NULL, '渝中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500104, 2, '500104000000', '大渡口区', 5001, 'da du kou', 'd', NULL, '大渡口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500105, 2, '500105000000', '江北区', 5001, 'jiang bei', 'j', NULL, '江北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500106, 2, '500106000000', '沙坪坝区', 5001, 'sha ping ba', 's', NULL, '沙坪坝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500107, 2, '500107000000', '九龙坡区', 5001, 'jiu long po', 'j', NULL, '九龙坡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500108, 2, '500108000000', '南岸区', 5001, 'nan an', 'n', NULL, '南岸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500109, 2, '500109000000', '北碚区', 5001, 'bei bei', 'b', NULL, '北碚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500110, 2, '500110000000', '綦江区', 5001, 'qi jiang', 'q', NULL, '綦江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500111, 2, '500111000000', '大足区', 5001, 'da zu', 'd', NULL, '大足');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500112, 2, '500112000000', '渝北区', 5001, 'yu bei', 'y', NULL, '渝北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500113, 2, '500113000000', '巴南区', 5001, 'ba nan', 'b', NULL, '巴南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500114, 2, '500114000000', '黔江区', 5001, 'qian jiang', 'q', NULL, '黔江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500115, 2, '500115000000', '长寿区', 5001, 'chang shou', 'c', NULL, '长寿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500116, 2, '500116000000', '江津区', 5001, 'jiang jin', 'j', NULL, '江津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500117, 2, '500117000000', '合川区', 5001, 'he chuan', 'h', NULL, '合川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500118, 2, '500118000000', '永川区', 5001, 'yong chuan', 'y', NULL, '永川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500119, 2, '500119000000', '南川区', 5001, 'nan chuan', 'n', NULL, '南川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500120, 2, '500120000000', '璧山区', 5001, 'bi shan', 'b', NULL, '璧山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500151, 2, '500151000000', '铜梁区', 5001, 'tong liang', 't', NULL, '铜梁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500152, 2, '500152000000', '潼南区', 5001, 'tong nan', 't', NULL, '潼南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500153, 2, '500153000000', '荣昌区', 5001, 'rong chang', 'r', NULL, '荣昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500154, 2, '500154000000', '开州区', 5001, 'kai zhou', 'k', NULL, '开州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500155, 2, '500155000000', '梁平区', 5001, 'liang ping', 'l', NULL, '梁平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500156, 2, '500156000000', '武隆区', 5001, 'wu long', 'w', NULL, '武隆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500229, 2, '500229000000', '城口县', 5002, 'cheng kou', 'c', NULL, '城口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500230, 2, '500230000000', '丰都县', 5002, 'feng du', 'f', NULL, '丰都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500231, 2, '500231000000', '垫江县', 5002, 'dian jiang', 'd', NULL, '垫江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500233, 2, '500233000000', '忠县', 5002, 'zhong xian', 'z', NULL, '忠县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500235, 2, '500235000000', '云阳县', 5002, 'yun yang', 'y', NULL, '云阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500236, 2, '500236000000', '奉节县', 5002, 'feng jie', 'f', NULL, '奉节');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500237, 2, '500237000000', '巫山县', 5002, 'wu shan', 'w', NULL, '巫山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500238, 2, '500238000000', '巫溪县', 5002, 'wu xi', 'w', NULL, '巫溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500240, 2, '500240000000', '石柱土家族自治县', 5002, 'shi zhu', 's', NULL, '石柱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500241, 2, '500241000000', '秀山土家族苗族自治县', 5002, 'xiu shan', 'x', NULL, '秀山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500242, 2, '500242000000', '酉阳土家族苗族自治县', 5002, 'you yang', 'y', NULL, '酉阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (500243, 2, '500243000000', '彭水苗族土家族自治县', 5002, 'peng shui', 'p', NULL, '彭水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510104, 2, '510104000000', '锦江区', 5101, 'jin jiang', 'j', NULL, '锦江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510105, 2, '510105000000', '青羊区', 5101, 'qing yang', 'q', NULL, '青羊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510106, 2, '510106000000', '金牛区', 5101, 'jin niu', 'j', NULL, '金牛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510107, 2, '510107000000', '武侯区', 5101, 'wu hou', 'w', NULL, '武侯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510108, 2, '510108000000', '成华区', 5101, 'cheng hua', 'c', NULL, '成华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510112, 2, '510112000000', '龙泉驿区', 5101, 'long quan yi', 'l', NULL, '龙泉驿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510113, 2, '510113000000', '青白江区', 5101, 'qing bai jiang', 'q', NULL, '青白江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510114, 2, '510114000000', '新都区', 5101, 'xin du', 'x', NULL, '新都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510115, 2, '510115000000', '温江区', 5101, 'wen jiang', 'w', NULL, '温江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510116, 2, '510116000000', '双流区', 5101, 'shuang liu', 's', NULL, '双流');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510117, 2, '510117000000', '郫都区', 5101, 'pi du', 'p', NULL, '郫都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510118, 2, '510118000000', '新津区', 5101, 'xin jin', 'x', NULL, '新津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510121, 2, '510121000000', '金堂县', 5101, 'jin tang', 'j', NULL, '金堂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510129, 2, '510129000000', '大邑县', 5101, 'da yi', 'd', NULL, '大邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510131, 2, '510131000000', '蒲江县', 5101, 'pu jiang', 'p', NULL, '蒲江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510181, 2, '510181000000', '都江堰市', 5101, 'du jiang yan', 'd', NULL, '都江堰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510182, 2, '510182000000', '彭州市', 5101, 'peng zhou', 'p', NULL, '彭州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510183, 2, '510183000000', '邛崃市', 5101, 'qiong lai', 'q', NULL, '邛崃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510184, 2, '510184000000', '崇州市', 5101, 'chong zhou', 'c', NULL, '崇州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510185, 2, '510185000000', '简阳市', 5101, 'jian yang', 'j', NULL, '简阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510302, 2, '510302000000', '自流井区', 5103, 'zi liu jing', 'z', NULL, '自流井');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510303, 2, '510303000000', '贡井区', 5103, 'gong jing', 'g', NULL, '贡井');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510304, 2, '510304000000', '大安区', 5103, 'da an', 'd', NULL, '大安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510311, 2, '510311000000', '沿滩区', 5103, 'yan tan', 'y', NULL, '沿滩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510321, 2, '510321000000', '荣县', 5103, 'rong xian', 'r', NULL, '荣县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510322, 2, '510322000000', '富顺县', 5103, 'fu shun', 'f', NULL, '富顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510402, 2, '510402000000', '东区', 5104, 'dong qu', 'd', NULL, '东区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510403, 2, '510403000000', '西区', 5104, 'xi qu', 'x', NULL, '西区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510411, 2, '510411000000', '仁和区', 5104, 'ren he', 'r', NULL, '仁和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510421, 2, '510421000000', '米易县', 5104, 'mi yi', 'm', NULL, '米易');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510422, 2, '510422000000', '盐边县', 5104, 'yan bian', 'y', NULL, '盐边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510502, 2, '510502000000', '江阳区', 5105, 'jiang yang', 'j', NULL, '江阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510503, 2, '510503000000', '纳溪区', 5105, 'na xi', 'n', NULL, '纳溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510504, 2, '510504000000', '龙马潭区', 5105, 'long ma tan', 'l', NULL, '龙马潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510521, 2, '510521000000', '泸县', 5105, 'lu xian', 'l', NULL, '泸县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510522, 2, '510522000000', '合江县', 5105, 'he jiang', 'h', NULL, '合江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510524, 2, '510524000000', '叙永县', 5105, 'xu yong', 'x', NULL, '叙永');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510525, 2, '510525000000', '古蔺县', 5105, 'gu lin', 'g', NULL, '古蔺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510603, 2, '510603000000', '旌阳区', 5106, 'jing yang', 'j', NULL, '旌阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510604, 2, '510604000000', '罗江区', 5106, 'luo jiang', 'l', NULL, '罗江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510623, 2, '510623000000', '中江县', 5106, 'zhong jiang', 'z', NULL, '中江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510681, 2, '510681000000', '广汉市', 5106, 'guang han', 'g', NULL, '广汉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510682, 2, '510682000000', '什邡市', 5106, 'shi fang', 's', NULL, '什邡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510683, 2, '510683000000', '绵竹市', 5106, 'mian zhu', 'm', NULL, '绵竹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510703, 2, '510703000000', '涪城区', 5107, 'fu cheng', 'f', NULL, '涪城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510704, 2, '510704000000', '游仙区', 5107, 'you xian', 'y', NULL, '游仙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510705, 2, '510705000000', '安州区', 5107, 'an zhou', 'a', NULL, '安州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510722, 2, '510722000000', '三台县', 5107, 'san tai', 's', NULL, '三台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510723, 2, '510723000000', '盐亭县', 5107, 'yan ting', 'y', NULL, '盐亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510725, 2, '510725000000', '梓潼县', 5107, 'zi tong', 'z', NULL, '梓潼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510726, 2, '510726000000', '北川羌族自治县', 5107, 'bei chuan', 'b', NULL, '北川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510727, 2, '510727000000', '平武县', 5107, 'ping wu', 'p', NULL, '平武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510781, 2, '510781000000', '江油市', 5107, 'jiang you', 'j', NULL, '江油');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510802, 2, '510802000000', '利州区', 5108, 'li zhou', 'l', NULL, '利州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510811, 2, '510811000000', '昭化区', 5108, 'zhao hua', 'z', NULL, '昭化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510812, 2, '510812000000', '朝天区', 5108, 'chao tian', 'c', NULL, '朝天');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510821, 2, '510821000000', '旺苍县', 5108, 'wang cang', 'w', NULL, '旺苍');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510822, 2, '510822000000', '青川县', 5108, 'qing chuan', 'q', NULL, '青川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510823, 2, '510823000000', '剑阁县', 5108, 'jian ge', 'j', NULL, '剑阁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510824, 2, '510824000000', '苍溪县', 5108, 'cang xi', 'c', NULL, '苍溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510903, 2, '510903000000', '船山区', 5109, 'chuan shan', 'c', NULL, '船山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510904, 2, '510904000000', '安居区', 5109, 'an ju', 'a', NULL, '安居');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510921, 2, '510921000000', '蓬溪县', 5109, 'peng xi', 'p', NULL, '蓬溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510923, 2, '510923000000', '大英县', 5109, 'da ying', 'd', NULL, '大英');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (510981, 2, '510981000000', '射洪市', 5109, 'she hong', 's', NULL, '射洪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511002, 2, '511002000000', '市中区', 5110, 'shi zhong', 's', NULL, '市中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511011, 2, '511011000000', '东兴区', 5110, 'dong xing', 'd', NULL, '东兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511024, 2, '511024000000', '威远县', 5110, 'wei yuan', 'w', NULL, '威远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511025, 2, '511025000000', '资中县', 5110, 'zi zhong', 'z', NULL, '资中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511083, 2, '511083000000', '隆昌市', 5110, 'long chang', 'l', NULL, '隆昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511102, 2, '511102000000', '市中区', 5111, 'shi zhong', 's', NULL, '市中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511111, 2, '511111000000', '沙湾区', 5111, 'sha wan', 's', NULL, '沙湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511112, 2, '511112000000', '五通桥区', 5111, 'wu tong qiao', 'w', NULL, '五通桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511113, 2, '511113000000', '金口河区', 5111, 'jin kou he', 'j', NULL, '金口河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511123, 2, '511123000000', '犍为县', 5111, 'qian wei', 'q', NULL, '犍为');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511124, 2, '511124000000', '井研县', 5111, 'jing yan', 'j', NULL, '井研');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511126, 2, '511126000000', '夹江县', 5111, 'jia jiang', 'j', NULL, '夹江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511129, 2, '511129000000', '沐川县', 5111, 'mu chuan', 'm', NULL, '沐川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511132, 2, '511132000000', '峨边彝族自治县', 5111, 'e bian', 'e', NULL, '峨边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511133, 2, '511133000000', '马边彝族自治县', 5111, 'ma bian', 'm', NULL, '马边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511181, 2, '511181000000', '峨眉山市', 5111, 'e mei shan', 'e', NULL, '峨眉山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511302, 2, '511302000000', '顺庆区', 5113, 'shun qing', 's', NULL, '顺庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511303, 2, '511303000000', '高坪区', 5113, 'gao ping', 'g', NULL, '高坪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511304, 2, '511304000000', '嘉陵区', 5113, 'jia ling', 'j', NULL, '嘉陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511321, 2, '511321000000', '南部县', 5113, 'nan bu', 'n', NULL, '南部');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511322, 2, '511322000000', '营山县', 5113, 'ying shan', 'y', NULL, '营山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511323, 2, '511323000000', '蓬安县', 5113, 'peng an', 'p', NULL, '蓬安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511324, 2, '511324000000', '仪陇县', 5113, 'yi long', 'y', NULL, '仪陇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511325, 2, '511325000000', '西充县', 5113, 'xi chong', 'x', NULL, '西充');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511381, 2, '511381000000', '阆中市', 5113, 'lang zhong', 'l', NULL, '阆中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511402, 2, '511402000000', '东坡区', 5114, 'dong po', 'd', NULL, '东坡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511403, 2, '511403000000', '彭山区', 5114, 'peng shan', 'p', NULL, '彭山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511421, 2, '511421000000', '仁寿县', 5114, 'ren shou', 'r', NULL, '仁寿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511423, 2, '511423000000', '洪雅县', 5114, 'hong ya', 'h', NULL, '洪雅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511424, 2, '511424000000', '丹棱县', 5114, 'dan ling', 'd', NULL, '丹棱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511425, 2, '511425000000', '青神县', 5114, 'qing shen', 'q', NULL, '青神');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511502, 2, '511502000000', '翠屏区', 5115, 'cui ping', 'c', NULL, '翠屏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511503, 2, '511503000000', '南溪区', 5115, 'nan xi', 'n', NULL, '南溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511504, 2, '511504000000', '叙州区', 5115, 'xu zhou', 'x', NULL, '叙州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511523, 2, '511523000000', '江安县', 5115, 'jiang an', 'j', NULL, '江安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511524, 2, '511524000000', '长宁县', 5115, 'chang ning', 'c', NULL, '长宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511525, 2, '511525000000', '高县', 5115, 'gao xian', 'g', NULL, '高县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511526, 2, '511526000000', '珙县', 5115, 'gong xian', 'g', NULL, '珙县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511527, 2, '511527000000', '筠连县', 5115, 'jun lian', 'j', NULL, '筠连');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511528, 2, '511528000000', '兴文县', 5115, 'xing wen', 'x', NULL, '兴文');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511529, 2, '511529000000', '屏山县', 5115, 'ping shan', 'p', NULL, '屏山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511602, 2, '511602000000', '广安区', 5116, 'guang an qu', 'g', NULL, '广安区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511603, 2, '511603000000', '前锋区', 5116, 'qian feng', 'q', NULL, '前锋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511621, 2, '511621000000', '岳池县', 5116, 'yue chi', 'y', NULL, '岳池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511622, 2, '511622000000', '武胜县', 5116, 'wu sheng', 'w', NULL, '武胜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511623, 2, '511623000000', '邻水县', 5116, 'lin shui', 'l', NULL, '邻水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511681, 2, '511681000000', '华蓥市', 5116, 'hua ying', 'h', NULL, '华蓥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511702, 2, '511702000000', '通川区', 5117, 'tong chuan', 't', NULL, '通川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511703, 2, '511703000000', '达川区', 5117, 'da chuan', 'd', NULL, '达川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511722, 2, '511722000000', '宣汉县', 5117, 'xuan han', 'x', NULL, '宣汉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511723, 2, '511723000000', '开江县', 5117, 'kai jiang', 'k', NULL, '开江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511724, 2, '511724000000', '大竹县', 5117, 'da zhu', 'd', NULL, '大竹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511725, 2, '511725000000', '渠县', 5117, 'qu xian', 'q', NULL, '渠县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511781, 2, '511781000000', '万源市', 5117, 'wan yuan', 'w', NULL, '万源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511802, 2, '511802000000', '雨城区', 5118, 'yu cheng', 'y', NULL, '雨城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511803, 2, '511803000000', '名山区', 5118, 'ming shan', 'm', NULL, '名山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511822, 2, '511822000000', '荥经县', 5118, 'ying jing', 'y', NULL, '荥经');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511823, 2, '511823000000', '汉源县', 5118, 'han yuan', 'h', NULL, '汉源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511824, 2, '511824000000', '石棉县', 5118, 'shi mian', 's', NULL, '石棉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511825, 2, '511825000000', '天全县', 5118, 'tian quan', 't', NULL, '天全');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511826, 2, '511826000000', '芦山县', 5118, 'lu shan', 'l', NULL, '芦山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511827, 2, '511827000000', '宝兴县', 5118, 'bao xing', 'b', NULL, '宝兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511902, 2, '511902000000', '巴州区', 5119, 'ba zhou', 'b', NULL, '巴州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511903, 2, '511903000000', '恩阳区', 5119, 'en yang', 'e', NULL, '恩阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511921, 2, '511921000000', '通江县', 5119, 'tong jiang', 't', NULL, '通江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511922, 2, '511922000000', '南江县', 5119, 'nan jiang', 'n', NULL, '南江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (511923, 2, '511923000000', '平昌县', 5119, 'ping chang', 'p', NULL, '平昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (512002, 2, '512002000000', '雁江区', 5120, 'yan jiang', 'y', NULL, '雁江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (512021, 2, '512021000000', '安岳县', 5120, 'an yue', 'a', NULL, '安岳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (512022, 2, '512022000000', '乐至县', 5120, 'le zhi', 'l', NULL, '乐至');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513201, 2, '513201000000', '马尔康市', 5132, 'ma er kang', 'm', NULL, '马尔康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513221, 2, '513221000000', '汶川县', 5132, 'wen chuan', 'w', NULL, '汶川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513222, 2, '513222000000', '理县', 5132, 'li xian', 'l', NULL, '理县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513223, 2, '513223000000', '茂县', 5132, 'mao xian', 'm', NULL, '茂县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513224, 2, '513224000000', '松潘县', 5132, 'song pan', 's', NULL, '松潘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513225, 2, '513225000000', '九寨沟县', 5132, 'jiu zhai gou', 'j', NULL, '九寨沟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513226, 2, '513226000000', '金川县', 5132, 'jin chuan', 'j', NULL, '金川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513227, 2, '513227000000', '小金县', 5132, 'xiao jin', 'x', NULL, '小金');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513228, 2, '513228000000', '黑水县', 5132, 'hei shui', 'h', NULL, '黑水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513230, 2, '513230000000', '壤塘县', 5132, 'rang tang', 'r', NULL, '壤塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513231, 2, '513231000000', '阿坝县', 5132, 'a ba xian', 'a', NULL, '阿坝县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513232, 2, '513232000000', '若尔盖县', 5132, 'ruo er gai', 'r', NULL, '若尔盖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513233, 2, '513233000000', '红原县', 5132, 'hong yuan', 'h', NULL, '红原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513301, 2, '513301000000', '康定市', 5133, 'kang ding', 'k', NULL, '康定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513322, 2, '513322000000', '泸定县', 5133, 'lu ding', 'l', NULL, '泸定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513323, 2, '513323000000', '丹巴县', 5133, 'dan ba', 'd', NULL, '丹巴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513324, 2, '513324000000', '九龙县', 5133, 'jiu long', 'j', NULL, '九龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513325, 2, '513325000000', '雅江县', 5133, 'ya jiang', 'y', NULL, '雅江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513326, 2, '513326000000', '道孚县', 5133, 'dao fu', 'd', NULL, '道孚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513327, 2, '513327000000', '炉霍县', 5133, 'lu huo', 'l', NULL, '炉霍');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513328, 2, '513328000000', '甘孜县', 5133, 'gan zi xian', 'g', NULL, '甘孜县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513329, 2, '513329000000', '新龙县', 5133, 'xin long', 'x', NULL, '新龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513330, 2, '513330000000', '德格县', 5133, 'de ge', 'd', NULL, '德格');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513331, 2, '513331000000', '白玉县', 5133, 'bai yu', 'b', NULL, '白玉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513332, 2, '513332000000', '石渠县', 5133, 'shi qu', 's', NULL, '石渠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513333, 2, '513333000000', '色达县', 5133, 'se da', 's', NULL, '色达');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513334, 2, '513334000000', '理塘县', 5133, 'li tang', 'l', NULL, '理塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513335, 2, '513335000000', '巴塘县', 5133, 'ba tang', 'b', NULL, '巴塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513336, 2, '513336000000', '乡城县', 5133, 'xiang cheng', 'x', NULL, '乡城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513337, 2, '513337000000', '稻城县', 5133, 'dao cheng', 'd', NULL, '稻城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513338, 2, '513338000000', '得荣县', 5133, 'de rong', 'd', NULL, '得荣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513401, 2, '513401000000', '西昌市', 5134, 'xi chang', 'x', NULL, '西昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513402, 2, '513402000000', '会理市', 5134, 'hui li', 'h', NULL, '会理');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513422, 2, '513422000000', '木里藏族自治县', 5134, 'mu li', 'm', NULL, '木里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513423, 2, '513423000000', '盐源县', 5134, 'yan yuan', 'y', NULL, '盐源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513424, 2, '513424000000', '德昌县', 5134, 'de chang', 'd', NULL, '德昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513426, 2, '513426000000', '会东县', 5134, 'hui dong', 'h', NULL, '会东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513427, 2, '513427000000', '宁南县', 5134, 'ning nan', 'n', NULL, '宁南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513428, 2, '513428000000', '普格县', 5134, 'pu ge', 'p', NULL, '普格');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513429, 2, '513429000000', '布拖县', 5134, 'bu tuo', 'b', NULL, '布拖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513430, 2, '513430000000', '金阳县', 5134, 'jin yang', 'j', NULL, '金阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513431, 2, '513431000000', '昭觉县', 5134, 'zhao jue', 'z', NULL, '昭觉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513432, 2, '513432000000', '喜德县', 5134, 'xi de', 'x', NULL, '喜德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513433, 2, '513433000000', '冕宁县', 5134, 'mian ning', 'm', NULL, '冕宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513434, 2, '513434000000', '越西县', 5134, 'yue xi', 'y', NULL, '越西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513435, 2, '513435000000', '甘洛县', 5134, 'gan luo', 'g', NULL, '甘洛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513436, 2, '513436000000', '美姑县', 5134, 'mei gu', 'm', NULL, '美姑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (513437, 2, '513437000000', '雷波县', 5134, 'lei bo', 'l', NULL, '雷波');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520102, 2, '520102000000', '南明区', 5201, 'nan ming', 'n', NULL, '南明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520103, 2, '520103000000', '云岩区', 5201, 'yun yan', 'y', NULL, '云岩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520111, 2, '520111000000', '花溪区', 5201, 'hua xi', 'h', NULL, '花溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520112, 2, '520112000000', '乌当区', 5201, 'wu dang', 'w', NULL, '乌当');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520113, 2, '520113000000', '白云区', 5201, 'bai yun', 'b', NULL, '白云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520115, 2, '520115000000', '观山湖区', 5201, 'guan shan hu', 'g', NULL, '观山湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520121, 2, '520121000000', '开阳县', 5201, 'kai yang', 'k', NULL, '开阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520122, 2, '520122000000', '息烽县', 5201, 'xi feng', 'x', NULL, '息烽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520123, 2, '520123000000', '修文县', 5201, 'xiu wen', 'x', NULL, '修文');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520181, 2, '520181000000', '清镇市', 5201, 'qing zhen', 'q', NULL, '清镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520201, 2, '520201000000', '钟山区', 5202, 'zhong shan', 'z', NULL, '钟山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520203, 2, '520203000000', '六枝特区', 5202, 'liu zhi te', 'l', NULL, '六枝特');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520204, 2, '520204000000', '水城区', 5202, 'shui cheng', 's', NULL, '水城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520281, 2, '520281000000', '盘州市', 5202, 'pan zhou', 'p', NULL, '盘州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520302, 2, '520302000000', '红花岗区', 5203, 'hong hua gang', 'h', NULL, '红花岗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520303, 2, '520303000000', '汇川区', 5203, 'hui chuan', 'h', NULL, '汇川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520304, 2, '520304000000', '播州区', 5203, 'bo zhou', 'b', NULL, '播州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520322, 2, '520322000000', '桐梓县', 5203, 'tong zi', 't', NULL, '桐梓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520323, 2, '520323000000', '绥阳县', 5203, 'sui yang', 's', NULL, '绥阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520324, 2, '520324000000', '正安县', 5203, 'zheng an', 'z', NULL, '正安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520325, 2, '520325000000', '道真仡佬族苗族自治县', 5203, 'dao zhen', 'd', NULL, '道真');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520326, 2, '520326000000', '务川仡佬族苗族自治县', 5203, 'wu chuan', 'w', NULL, '务川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520327, 2, '520327000000', '凤冈县', 5203, 'feng gang', 'f', NULL, '凤冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520328, 2, '520328000000', '湄潭县', 5203, 'mei tan', 'm', NULL, '湄潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520329, 2, '520329000000', '余庆县', 5203, 'yu qing', 'y', NULL, '余庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520330, 2, '520330000000', '习水县', 5203, 'xi shui', 'x', NULL, '习水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520381, 2, '520381000000', '赤水市', 5203, 'chi shui', 'c', NULL, '赤水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520382, 2, '520382000000', '仁怀市', 5203, 'ren huai', 'r', NULL, '仁怀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520402, 2, '520402000000', '西秀区', 5204, 'xi xiu', 'x', NULL, '西秀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520403, 2, '520403000000', '平坝区', 5204, 'ping ba', 'p', NULL, '平坝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520422, 2, '520422000000', '普定县', 5204, 'pu ding', 'p', NULL, '普定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520423, 2, '520423000000', '镇宁布依族苗族自治县', 5204, 'zhen ning', 'z', NULL, '镇宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520424, 2, '520424000000', '关岭布依族苗族自治县', 5204, 'guan ling', 'g', NULL, '关岭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520425, 2, '520425000000', '紫云苗族布依族自治县', 5204, 'zi yun', 'z', NULL, '紫云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520502, 2, '520502000000', '七星关区', 5205, 'qi xing guan', 'q', NULL, '七星关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520521, 2, '520521000000', '大方县', 5205, 'da fang', 'd', NULL, '大方');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520523, 2, '520523000000', '金沙县', 5205, 'jin sha', 'j', NULL, '金沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520524, 2, '520524000000', '织金县', 5205, 'zhi jin', 'z', NULL, '织金');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520525, 2, '520525000000', '纳雍县', 5205, 'na yong', 'n', NULL, '纳雍');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520526, 2, '520526000000', '威宁彝族回族苗族自治县', 5205, 'wei ning', 'w', NULL, '威宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520527, 2, '520527000000', '赫章县', 5205, 'he zhang', 'h', NULL, '赫章');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520581, 2, '520581000000', '黔西市', 5205, 'qian xi', 'q', NULL, '黔西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520602, 2, '520602000000', '碧江区', 5206, 'bi jiang', 'b', NULL, '碧江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520603, 2, '520603000000', '万山区', 5206, 'wan shan', 'w', NULL, '万山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520621, 2, '520621000000', '江口县', 5206, 'jiang kou', 'j', NULL, '江口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520622, 2, '520622000000', '玉屏侗族自治县', 5206, 'yu ping', 'y', NULL, '玉屏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520623, 2, '520623000000', '石阡县', 5206, 'shi qian', 's', NULL, '石阡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520624, 2, '520624000000', '思南县', 5206, 'si nan', 's', NULL, '思南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520625, 2, '520625000000', '印江土家族苗族自治县', 5206, 'yin jiang', 'y', NULL, '印江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520626, 2, '520626000000', '德江县', 5206, 'de jiang', 'd', NULL, '德江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520627, 2, '520627000000', '沿河土家族自治县', 5206, 'yan he', 'y', NULL, '沿河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (520628, 2, '520628000000', '松桃苗族自治县', 5206, 'song tao', 's', NULL, '松桃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522301, 2, '522301000000', '兴义市', 5223, 'xing yi', 'x', NULL, '兴义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522302, 2, '522302000000', '兴仁市', 5223, 'xing ren', 'x', NULL, '兴仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522323, 2, '522323000000', '普安县', 5223, 'pu an', 'p', NULL, '普安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522324, 2, '522324000000', '晴隆县', 5223, 'qing long', 'q', NULL, '晴隆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522325, 2, '522325000000', '贞丰县', 5223, 'zhen feng', 'z', NULL, '贞丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522326, 2, '522326000000', '望谟县', 5223, 'wang mo', 'w', NULL, '望谟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522327, 2, '522327000000', '册亨县', 5223, 'ce heng', 'c', NULL, '册亨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522328, 2, '522328000000', '安龙县', 5223, 'an long', 'a', NULL, '安龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522601, 2, '522601000000', '凯里市', 5226, 'kai li', 'k', NULL, '凯里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522622, 2, '522622000000', '黄平县', 5226, 'huang ping', 'h', NULL, '黄平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522623, 2, '522623000000', '施秉县', 5226, 'shi bing', 's', NULL, '施秉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522624, 2, '522624000000', '三穗县', 5226, 'san sui', 's', NULL, '三穗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522625, 2, '522625000000', '镇远县', 5226, 'zhen yuan', 'z', NULL, '镇远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522626, 2, '522626000000', '岑巩县', 5226, 'cen gong', 'c', NULL, '岑巩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522627, 2, '522627000000', '天柱县', 5226, 'tian zhu', 't', NULL, '天柱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522628, 2, '522628000000', '锦屏县', 5226, 'jin ping', 'j', NULL, '锦屏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522629, 2, '522629000000', '剑河县', 5226, 'jian he', 'j', NULL, '剑河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522630, 2, '522630000000', '台江县', 5226, 'tai jiang', 't', NULL, '台江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522631, 2, '522631000000', '黎平县', 5226, 'li ping', 'l', NULL, '黎平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522632, 2, '522632000000', '榕江县', 5226, 'rong jiang', 'r', NULL, '榕江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522633, 2, '522633000000', '从江县', 5226, 'cong jiang', 'c', NULL, '从江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522634, 2, '522634000000', '雷山县', 5226, 'lei shan', 'l', NULL, '雷山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522635, 2, '522635000000', '麻江县', 5226, 'ma jiang', 'm', NULL, '麻江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522636, 2, '522636000000', '丹寨县', 5226, 'dan zhai', 'd', NULL, '丹寨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522701, 2, '522701000000', '都匀市', 5227, 'du yun', 'd', NULL, '都匀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522702, 2, '522702000000', '福泉市', 5227, 'fu quan', 'f', NULL, '福泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522722, 2, '522722000000', '荔波县', 5227, 'li bo', 'l', NULL, '荔波');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522723, 2, '522723000000', '贵定县', 5227, 'gui ding', 'g', NULL, '贵定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522725, 2, '522725000000', '瓮安县', 5227, 'weng an', 'w', NULL, '瓮安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522726, 2, '522726000000', '独山县', 5227, 'du shan', 'd', NULL, '独山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522727, 2, '522727000000', '平塘县', 5227, 'ping tang', 'p', NULL, '平塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522728, 2, '522728000000', '罗甸县', 5227, 'luo dian', 'l', NULL, '罗甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522729, 2, '522729000000', '长顺县', 5227, 'chang shun', 'c', NULL, '长顺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522730, 2, '522730000000', '龙里县', 5227, 'long li', 'l', NULL, '龙里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522731, 2, '522731000000', '惠水县', 5227, 'hui shui', 'h', NULL, '惠水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (522732, 2, '522732000000', '三都水族自治县', 5227, 'san du', 's', NULL, '三都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530102, 2, '530102000000', '五华区', 5301, 'wu hua', 'w', NULL, '五华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530103, 2, '530103000000', '盘龙区', 5301, 'pan long', 'p', NULL, '盘龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530111, 2, '530111000000', '官渡区', 5301, 'guan du', 'g', NULL, '官渡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530112, 2, '530112000000', '西山区', 5301, 'xi shan', 'x', NULL, '西山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530113, 2, '530113000000', '东川区', 5301, 'dong chuan', 'd', NULL, '东川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530114, 2, '530114000000', '呈贡区', 5301, 'cheng gong', 'c', NULL, '呈贡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530115, 2, '530115000000', '晋宁区', 5301, 'jin ning', 'j', NULL, '晋宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530124, 2, '530124000000', '富民县', 5301, 'fu min', 'f', NULL, '富民');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530125, 2, '530125000000', '宜良县', 5301, 'yi liang', 'y', NULL, '宜良');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530126, 2, '530126000000', '石林彝族自治县', 5301, 'shi lin', 's', NULL, '石林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530127, 2, '530127000000', '嵩明县', 5301, 'song ming', 's', NULL, '嵩明');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530128, 2, '530128000000', '禄劝彝族苗族自治县', 5301, 'lu quan', 'l', NULL, '禄劝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530129, 2, '530129000000', '寻甸回族彝族自治县', 5301, 'xun dian', 'x', NULL, '寻甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530181, 2, '530181000000', '安宁市', 5301, 'an ning', 'a', NULL, '安宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530302, 2, '530302000000', '麒麟区', 5303, 'qi lin', 'q', NULL, '麒麟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530303, 2, '530303000000', '沾益区', 5303, 'zhan yi', 'z', NULL, '沾益');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530304, 2, '530304000000', '马龙区', 5303, 'ma long', 'm', NULL, '马龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530322, 2, '530322000000', '陆良县', 5303, 'lu liang', 'l', NULL, '陆良');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530323, 2, '530323000000', '师宗县', 5303, 'shi zong', 's', NULL, '师宗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530324, 2, '530324000000', '罗平县', 5303, 'luo ping', 'l', NULL, '罗平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530325, 2, '530325000000', '富源县', 5303, 'fu yuan', 'f', NULL, '富源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530326, 2, '530326000000', '会泽县', 5303, 'hui ze', 'h', NULL, '会泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530381, 2, '530381000000', '宣威市', 5303, 'xuan wei', 'x', NULL, '宣威');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530402, 2, '530402000000', '红塔区', 5304, 'hong ta', 'h', NULL, '红塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530403, 2, '530403000000', '江川区', 5304, 'jiang chuan', 'j', NULL, '江川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530423, 2, '530423000000', '通海县', 5304, 'tong hai', 't', NULL, '通海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530424, 2, '530424000000', '华宁县', 5304, 'hua ning', 'h', NULL, '华宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530425, 2, '530425000000', '易门县', 5304, 'yi men', 'y', NULL, '易门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530426, 2, '530426000000', '峨山彝族自治县', 5304, 'e shan', 'e', NULL, '峨山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530427, 2, '530427000000', '新平彝族傣族自治县', 5304, 'xin ping', 'x', NULL, '新平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530428, 2, '530428000000', '元江哈尼族彝族傣族自治县', 5304, 'yuan jiang', 'y', NULL, '元江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530481, 2, '530481000000', '澄江市', 5304, 'cheng jiang', 'c', NULL, '澄江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530502, 2, '530502000000', '隆阳区', 5305, 'long yang', 'l', NULL, '隆阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530521, 2, '530521000000', '施甸县', 5305, 'shi dian', 's', NULL, '施甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530523, 2, '530523000000', '龙陵县', 5305, 'long ling', 'l', NULL, '龙陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530524, 2, '530524000000', '昌宁县', 5305, 'chang ning', 'c', NULL, '昌宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530581, 2, '530581000000', '腾冲市', 5305, 'teng chong', 't', NULL, '腾冲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530602, 2, '530602000000', '昭阳区', 5306, 'zhao yang', 'z', NULL, '昭阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530621, 2, '530621000000', '鲁甸县', 5306, 'lu dian', 'l', NULL, '鲁甸');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530622, 2, '530622000000', '巧家县', 5306, 'qiao jia', 'q', NULL, '巧家');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530623, 2, '530623000000', '盐津县', 5306, 'yan jin', 'y', NULL, '盐津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530624, 2, '530624000000', '大关县', 5306, 'da guan', 'd', NULL, '大关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530625, 2, '530625000000', '永善县', 5306, 'yong shan', 'y', NULL, '永善');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530626, 2, '530626000000', '绥江县', 5306, 'sui jiang', 's', NULL, '绥江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530627, 2, '530627000000', '镇雄县', 5306, 'zhen xiong', 'z', NULL, '镇雄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530628, 2, '530628000000', '彝良县', 5306, 'yi liang', 'y', NULL, '彝良');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530629, 2, '530629000000', '威信县', 5306, 'wei xin', 'w', NULL, '威信');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530681, 2, '530681000000', '水富市', 5306, 'shui fu', 's', NULL, '水富');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530702, 2, '530702000000', '古城区', 5307, 'gu cheng', 'g', NULL, '古城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530721, 2, '530721000000', '玉龙纳西族自治县', 5307, 'yu long', 'y', NULL, '玉龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530722, 2, '530722000000', '永胜县', 5307, 'yong sheng', 'y', NULL, '永胜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530723, 2, '530723000000', '华坪县', 5307, 'hua ping', 'h', NULL, '华坪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530724, 2, '530724000000', '宁蒗彝族自治县', 5307, 'ning lang', 'n', NULL, '宁蒗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530802, 2, '530802000000', '思茅区', 5308, 'si mao', 's', NULL, '思茅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530821, 2, '530821000000', '宁洱哈尼族彝族自治县', 5308, 'ning er', 'n', NULL, '宁洱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530822, 2, '530822000000', '墨江哈尼族自治县', 5308, 'mo jiang', 'm', NULL, '墨江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530823, 2, '530823000000', '景东彝族自治县', 5308, 'jing dong', 'j', NULL, '景东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530824, 2, '530824000000', '景谷傣族彝族自治县', 5308, 'jing gu', 'j', NULL, '景谷');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530825, 2, '530825000000', '镇沅彝族哈尼族拉祜族自治县', 5308, 'zhen yuan', 'z', NULL, '镇沅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530826, 2, '530826000000', '江城哈尼族彝族自治县', 5308, 'jiang cheng', 'j', NULL, '江城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530827, 2, '530827000000', '孟连傣族拉祜族佤族自治县', 5308, 'meng lian', 'm', NULL, '孟连');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530828, 2, '530828000000', '澜沧拉祜族自治县', 5308, 'lan cang', 'l', NULL, '澜沧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530829, 2, '530829000000', '西盟佤族自治县', 5308, 'xi meng', 'x', NULL, '西盟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530902, 2, '530902000000', '临翔区', 5309, 'lin xiang', 'l', NULL, '临翔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530921, 2, '530921000000', '凤庆县', 5309, 'feng qing', 'f', NULL, '凤庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530922, 2, '530922000000', '云县', 5309, 'yun xian', 'y', NULL, '云县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530923, 2, '530923000000', '永德县', 5309, 'yong de', 'y', NULL, '永德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530924, 2, '530924000000', '镇康县', 5309, 'zhen kang', 'z', NULL, '镇康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530925, 2, '530925000000', '双江拉祜族佤族布朗族傣族自治县', 5309, 'shuang jiang', 's', NULL, '双江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530926, 2, '530926000000', '耿马傣族佤族自治县', 5309, 'geng ma', 'g', NULL, '耿马');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (530927, 2, '530927000000', '沧源佤族自治县', 5309, 'cang yuan', 'c', NULL, '沧源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532301, 2, '532301000000', '楚雄市', 5323, 'chu xiong shi', 'c', NULL, '楚雄市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532302, 2, '532302000000', '禄丰市', 5323, 'lu feng', 'l', NULL, '禄丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532322, 2, '532322000000', '双柏县', 5323, 'shuang bai', 's', NULL, '双柏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532323, 2, '532323000000', '牟定县', 5323, 'mou ding', 'm', NULL, '牟定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532324, 2, '532324000000', '南华县', 5323, 'nan hua', 'n', NULL, '南华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532325, 2, '532325000000', '姚安县', 5323, 'yao an', 'y', NULL, '姚安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532326, 2, '532326000000', '大姚县', 5323, 'da yao', 'd', NULL, '大姚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532327, 2, '532327000000', '永仁县', 5323, 'yong ren', 'y', NULL, '永仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532328, 2, '532328000000', '元谋县', 5323, 'yuan mou', 'y', NULL, '元谋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532329, 2, '532329000000', '武定县', 5323, 'wu ding', 'w', NULL, '武定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532501, 2, '532501000000', '个旧市', 5325, 'ge jiu', 'g', NULL, '个旧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532502, 2, '532502000000', '开远市', 5325, 'kai yuan', 'k', NULL, '开远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532503, 2, '532503000000', '蒙自市', 5325, 'meng zi', 'm', NULL, '蒙自');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532504, 2, '532504000000', '弥勒市', 5325, 'mi le', 'm', NULL, '弥勒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532523, 2, '532523000000', '屏边苗族自治县', 5325, 'ping bian', 'p', NULL, '屏边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532524, 2, '532524000000', '建水县', 5325, 'jian shui', 'j', NULL, '建水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532525, 2, '532525000000', '石屏县', 5325, 'shi ping', 's', NULL, '石屏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532527, 2, '532527000000', '泸西县', 5325, 'lu xi', 'l', NULL, '泸西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532528, 2, '532528000000', '元阳县', 5325, 'yuan yang', 'y', NULL, '元阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532529, 2, '532529000000', '红河县', 5325, 'hong he xian', 'h', NULL, '红河县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532530, 2, '532530000000', '金平苗族瑶族傣族自治县', 5325, 'jin ping', 'j', NULL, '金平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532531, 2, '532531000000', '绿春县', 5325, 'lv chun', 'l', NULL, '绿春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532532, 2, '532532000000', '河口瑶族自治县', 5325, 'he kou', 'h', NULL, '河口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532601, 2, '532601000000', '文山市', 5326, 'wen shan shi', 'w', NULL, '文山市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532622, 2, '532622000000', '砚山县', 5326, 'yan shan', 'y', NULL, '砚山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532623, 2, '532623000000', '西畴县', 5326, 'xi chou', 'x', NULL, '西畴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532624, 2, '532624000000', '麻栗坡县', 5326, 'ma li po', 'm', NULL, '麻栗坡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532625, 2, '532625000000', '马关县', 5326, 'ma guan', 'm', NULL, '马关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532626, 2, '532626000000', '丘北县', 5326, 'qiu bei', 'q', NULL, '丘北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532627, 2, '532627000000', '广南县', 5326, 'guang nan', 'g', NULL, '广南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532628, 2, '532628000000', '富宁县', 5326, 'fu ning', 'f', NULL, '富宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532801, 2, '532801000000', '景洪市', 5328, 'jing hong', 'j', NULL, '景洪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532822, 2, '532822000000', '勐海县', 5328, 'meng hai', 'm', NULL, '勐海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532823, 2, '532823000000', '勐腊县', 5328, 'meng la', 'm', NULL, '勐腊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532901, 2, '532901000000', '大理市', 5329, 'da li shi', 'd', NULL, '大理市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532922, 2, '532922000000', '漾濞彝族自治县', 5329, 'yang bi', 'y', NULL, '漾濞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532923, 2, '532923000000', '祥云县', 5329, 'xiang yun', 'x', NULL, '祥云');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532924, 2, '532924000000', '宾川县', 5329, 'bin chuan', 'b', NULL, '宾川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532925, 2, '532925000000', '弥渡县', 5329, 'mi du', 'm', NULL, '弥渡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532926, 2, '532926000000', '南涧彝族自治县', 5329, 'nan jian', 'n', NULL, '南涧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532927, 2, '532927000000', '巍山彝族回族自治县', 5329, 'wei shan', 'w', NULL, '巍山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532928, 2, '532928000000', '永平县', 5329, 'yong ping', 'y', NULL, '永平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532929, 2, '532929000000', '云龙县', 5329, 'yun long', 'y', NULL, '云龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532930, 2, '532930000000', '洱源县', 5329, 'er yuan', 'e', NULL, '洱源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532931, 2, '532931000000', '剑川县', 5329, 'jian chuan', 'j', NULL, '剑川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (532932, 2, '532932000000', '鹤庆县', 5329, 'he qing', 'h', NULL, '鹤庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533102, 2, '533102000000', '瑞丽市', 5331, 'rui li', 'r', NULL, '瑞丽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533103, 2, '533103000000', '芒市', 5331, 'mang shi', 'm', NULL, '芒市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533122, 2, '533122000000', '梁河县', 5331, 'liang he', 'l', NULL, '梁河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533123, 2, '533123000000', '盈江县', 5331, 'ying jiang', 'y', NULL, '盈江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533124, 2, '533124000000', '陇川县', 5331, 'long chuan', 'l', NULL, '陇川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533301, 2, '533301000000', '泸水市', 5333, 'lu shui', 'l', NULL, '泸水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533323, 2, '533323000000', '福贡县', 5333, 'fu gong', 'f', NULL, '福贡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533324, 2, '533324000000', '贡山独龙族怒族自治县', 5333, 'gong shan', 'g', NULL, '贡山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533325, 2, '533325000000', '兰坪白族普米族自治县', 5333, 'lan ping', 'l', NULL, '兰坪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533401, 2, '533401000000', '香格里拉市', 5334, 'xiang ge li la', 'x', NULL, '香格里拉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533422, 2, '533422000000', '德钦县', 5334, 'de qin', 'd', NULL, '德钦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (533423, 2, '533423000000', '维西傈僳族自治县', 5334, 'wei xi', 'w', NULL, '维西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540102, 2, '540102000000', '城关区', 5401, 'cheng guan', 'c', NULL, '城关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540103, 2, '540103000000', '堆龙德庆区', 5401, 'dui long de qing qu', 'd', NULL, '堆龙德庆区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540104, 2, '540104000000', '达孜区', 5401, 'da zi', 'd', NULL, '达孜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540121, 2, '540121000000', '林周县', 5401, 'lin zhou', 'l', NULL, '林周');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540122, 2, '540122000000', '当雄县', 5401, 'dang xiong', 'd', NULL, '当雄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540123, 2, '540123000000', '尼木县', 5401, 'ni mu', 'n', NULL, '尼木');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540124, 2, '540124000000', '曲水县', 5401, 'qu shui', 'q', NULL, '曲水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540127, 2, '540127000000', '墨竹工卡县', 5401, 'mo zhu gong ka', 'm', NULL, '墨竹工卡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540202, 2, '540202000000', '桑珠孜区', 5402, 'sang zhu zi', 's', NULL, '桑珠孜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540221, 2, '540221000000', '南木林县', 5402, 'nan mu lin', 'n', NULL, '南木林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540222, 2, '540222000000', '江孜县', 5402, 'jiang zi', 'j', NULL, '江孜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540223, 2, '540223000000', '定日县', 5402, 'ding ri', 'd', NULL, '定日');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540224, 2, '540224000000', '萨迦县', 5402, 'sa jia', 's', NULL, '萨迦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540225, 2, '540225000000', '拉孜县', 5402, 'la zi', 'l', NULL, '拉孜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540226, 2, '540226000000', '昂仁县', 5402, 'ang ren', 'a', NULL, '昂仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540227, 2, '540227000000', '谢通门县', 5402, 'xie tong men', 'x', NULL, '谢通门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540228, 2, '540228000000', '白朗县', 5402, 'bai lang', 'b', NULL, '白朗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540229, 2, '540229000000', '仁布县', 5402, 'ren bu', 'r', NULL, '仁布');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540230, 2, '540230000000', '康马县', 5402, 'kang ma', 'k', NULL, '康马');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540231, 2, '540231000000', '定结县', 5402, 'ding jie', 'd', NULL, '定结');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540232, 2, '540232000000', '仲巴县', 5402, 'zhong ba', 'z', NULL, '仲巴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540233, 2, '540233000000', '亚东县', 5402, 'ya dong', 'y', NULL, '亚东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540234, 2, '540234000000', '吉隆县', 5402, 'ji long', 'j', NULL, '吉隆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540235, 2, '540235000000', '聂拉木县', 5402, 'nie la mu', 'n', NULL, '聂拉木');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540236, 2, '540236000000', '萨嘎县', 5402, 'sa ga', 's', NULL, '萨嘎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540237, 2, '540237000000', '岗巴县', 5402, 'gang ba', 'g', NULL, '岗巴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540302, 2, '540302000000', '卡若区', 5403, 'ka ruo', 'k', NULL, '卡若');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540321, 2, '540321000000', '江达县', 5403, 'jiang da', 'j', NULL, '江达');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540322, 2, '540322000000', '贡觉县', 5403, 'gong jue', 'g', NULL, '贡觉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540323, 2, '540323000000', '类乌齐县', 5403, 'lei wu qi', 'l', NULL, '类乌齐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540324, 2, '540324000000', '丁青县', 5403, 'ding qing', 'd', NULL, '丁青');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540325, 2, '540325000000', '察雅县', 5403, 'cha ya', 'c', NULL, '察雅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540326, 2, '540326000000', '八宿县', 5403, 'ba su', 'b', NULL, '八宿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540327, 2, '540327000000', '左贡县', 5403, 'zuo gong', 'z', NULL, '左贡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540328, 2, '540328000000', '芒康县', 5403, 'mang kang', 'm', NULL, '芒康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540329, 2, '540329000000', '洛隆县', 5403, 'luo long', 'l', NULL, '洛隆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540330, 2, '540330000000', '边坝县', 5403, 'bian ba', 'b', NULL, '边坝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540402, 2, '540402000000', '巴宜区', 5404, 'ba yi', 'b', NULL, '巴宜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540421, 2, '540421000000', '工布江达县', 5404, 'gong bu jiang da', 'g', NULL, '工布江达');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540422, 2, '540422000000', '米林市', 5404, 'mi lin', 'm', NULL, '米林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540423, 2, '540423000000', '墨脱县', 5404, 'mo tuo', 'm', NULL, '墨脱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540424, 2, '540424000000', '波密县', 5404, 'bo mi', 'b', NULL, '波密');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540425, 2, '540425000000', '察隅县', 5404, 'cha yu', 'c', NULL, '察隅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540426, 2, '540426000000', '朗县', 5404, 'lang xian', 'l', NULL, '朗县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540502, 2, '540502000000', '乃东区', 5405, 'nai dong', 'n', NULL, '乃东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540521, 2, '540521000000', '扎囊县', 5405, 'zha nang', 'z', NULL, '扎囊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540522, 2, '540522000000', '贡嘎县', 5405, 'gong ga', 'g', NULL, '贡嘎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540523, 2, '540523000000', '桑日县', 5405, 'sang ri', 's', NULL, '桑日');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540524, 2, '540524000000', '琼结县', 5405, 'qiong jie', 'q', NULL, '琼结');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540525, 2, '540525000000', '曲松县', 5405, 'qu song', 'q', NULL, '曲松');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540526, 2, '540526000000', '措美县', 5405, 'cuo mei', 'c', NULL, '措美');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540527, 2, '540527000000', '洛扎县', 5405, 'luo zha', 'l', NULL, '洛扎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540528, 2, '540528000000', '加查县', 5405, 'jia cha', 'j', NULL, '加查');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540529, 2, '540529000000', '隆子县', 5405, 'long zi', 'l', NULL, '隆子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540530, 2, '540530000000', '错那市', 5405, 'cuo na', 'c', NULL, '错那');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540531, 2, '540531000000', '浪卡子县', 5405, 'lang ka zi', 'l', NULL, '浪卡子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540602, 2, '540602000000', '色尼区', 5406, 'se ni', 's', NULL, '色尼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540621, 2, '540621000000', '嘉黎县', 5406, 'jia li', 'j', NULL, '嘉黎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540622, 2, '540622000000', '比如县', 5406, 'bi ru', 'b', NULL, '比如');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540623, 2, '540623000000', '聂荣县', 5406, 'nie rong', 'n', NULL, '聂荣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540624, 2, '540624000000', '安多县', 5406, 'an duo', 'a', NULL, '安多');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540625, 2, '540625000000', '申扎县', 5406, 'shen zha', 's', NULL, '申扎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540626, 2, '540626000000', '索县', 5406, 'suo xian', 's', NULL, '索县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540627, 2, '540627000000', '班戈县', 5406, 'ban ge', 'b', NULL, '班戈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540628, 2, '540628000000', '巴青县', 5406, 'ba qing', 'b', NULL, '巴青');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540629, 2, '540629000000', '尼玛县', 5406, 'ni ma', 'n', NULL, '尼玛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (540630, 2, '540630000000', '双湖县', 5406, 'shuang hu', 's', NULL, '双湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (542521, 2, '542521000000', '普兰县', 5425, 'pu lan', 'p', NULL, '普兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (542522, 2, '542522000000', '札达县', 5425, 'zha da', 'z', NULL, '札达');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (542523, 2, '542523000000', '噶尔县', 5425, 'ga er', 'g', NULL, '噶尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (542524, 2, '542524000000', '日土县', 5425, 'ri tu', 'r', NULL, '日土');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (542525, 2, '542525000000', '革吉县', 5425, 'ge ji', 'g', NULL, '革吉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (542526, 2, '542526000000', '改则县', 5425, 'gai ze', 'g', NULL, '改则');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (542527, 2, '542527000000', '措勤县', 5425, 'cuo qin', 'c', NULL, '措勤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610102, 2, '610102000000', '新城区', 6101, 'xin cheng', 'x', NULL, '新城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610103, 2, '610103000000', '碑林区', 6101, 'bei lin', 'b', NULL, '碑林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610104, 2, '610104000000', '莲湖区', 6101, 'lian hu', 'l', NULL, '莲湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610111, 2, '610111000000', '灞桥区', 6101, 'ba qiao', 'b', NULL, '灞桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610112, 2, '610112000000', '未央区', 6101, 'wei yang', 'w', NULL, '未央');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610113, 2, '610113000000', '雁塔区', 6101, 'yan ta', 'y', NULL, '雁塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610114, 2, '610114000000', '阎良区', 6101, 'yan liang', 'y', NULL, '阎良');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610115, 2, '610115000000', '临潼区', 6101, 'lin tong', 'l', NULL, '临潼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610116, 2, '610116000000', '长安区', 6101, 'chang an', 'c', NULL, '长安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610117, 2, '610117000000', '高陵区', 6101, 'gao ling', 'g', NULL, '高陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610118, 2, '610118000000', '鄠邑区', 6101, 'hu yi', 'h', NULL, '鄠邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610122, 2, '610122000000', '蓝田县', 6101, 'lan tian', 'l', NULL, '蓝田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610124, 2, '610124000000', '周至县', 6101, 'zhou zhi', 'z', NULL, '周至');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610202, 2, '610202000000', '王益区', 6102, 'wang yi', 'w', NULL, '王益');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610203, 2, '610203000000', '印台区', 6102, 'yin tai', 'y', NULL, '印台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610204, 2, '610204000000', '耀州区', 6102, 'yao zhou', 'y', NULL, '耀州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610222, 2, '610222000000', '宜君县', 6102, 'yi jun', 'y', NULL, '宜君');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610302, 2, '610302000000', '渭滨区', 6103, 'wei bin', 'w', NULL, '渭滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610303, 2, '610303000000', '金台区', 6103, 'jin tai', 'j', NULL, '金台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610304, 2, '610304000000', '陈仓区', 6103, 'chen cang', 'c', NULL, '陈仓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610305, 2, '610305000000', '凤翔区', 6103, 'feng xiang', 'f', NULL, '凤翔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610323, 2, '610323000000', '岐山县', 6103, 'qi shan', 'q', NULL, '岐山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610324, 2, '610324000000', '扶风县', 6103, 'fu feng', 'f', NULL, '扶风');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610326, 2, '610326000000', '眉县', 6103, 'mei xian', 'm', NULL, '眉县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610327, 2, '610327000000', '陇县', 6103, 'long xian', 'l', NULL, '陇县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610328, 2, '610328000000', '千阳县', 6103, 'qian yang', 'q', NULL, '千阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610329, 2, '610329000000', '麟游县', 6103, 'lin you', 'l', NULL, '麟游');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610330, 2, '610330000000', '凤县', 6103, 'feng xian', 'f', NULL, '凤县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610331, 2, '610331000000', '太白县', 6103, 'tai bai', 't', NULL, '太白');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610402, 2, '610402000000', '秦都区', 6104, 'qin du', 'q', NULL, '秦都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610403, 2, '610403000000', '杨陵区', 6104, 'yang ling', 'y', NULL, '杨陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610404, 2, '610404000000', '渭城区', 6104, 'wei cheng', 'w', NULL, '渭城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610422, 2, '610422000000', '三原县', 6104, 'san yuan', 's', NULL, '三原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610423, 2, '610423000000', '泾阳县', 6104, 'jing yang', 'j', NULL, '泾阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610424, 2, '610424000000', '乾县', 6104, 'qian xian', 'q', NULL, '乾县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610425, 2, '610425000000', '礼泉县', 6104, 'li quan', 'l', NULL, '礼泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610426, 2, '610426000000', '永寿县', 6104, 'yong shou', 'y', NULL, '永寿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610428, 2, '610428000000', '长武县', 6104, 'chang wu', 'c', NULL, '长武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610429, 2, '610429000000', '旬邑县', 6104, 'xun yi', 'x', NULL, '旬邑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610430, 2, '610430000000', '淳化县', 6104, 'chun hua', 'c', NULL, '淳化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610431, 2, '610431000000', '武功县', 6104, 'wu gong', 'w', NULL, '武功');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610481, 2, '610481000000', '兴平市', 6104, 'xing ping', 'x', NULL, '兴平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610482, 2, '610482000000', '彬州市', 6104, 'bin zhou', 'b', NULL, '彬州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610502, 2, '610502000000', '临渭区', 6105, 'lin wei', 'l', NULL, '临渭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610503, 2, '610503000000', '华州区', 6105, 'hua zhou', 'h', NULL, '华州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610522, 2, '610522000000', '潼关县', 6105, 'tong guan', 't', NULL, '潼关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610523, 2, '610523000000', '大荔县', 6105, 'da li', 'd', NULL, '大荔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610524, 2, '610524000000', '合阳县', 6105, 'he yang', 'h', NULL, '合阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610525, 2, '610525000000', '澄城县', 6105, 'cheng cheng', 'c', NULL, '澄城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610526, 2, '610526000000', '蒲城县', 6105, 'pu cheng', 'p', NULL, '蒲城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610527, 2, '610527000000', '白水县', 6105, 'bai shui', 'b', NULL, '白水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610528, 2, '610528000000', '富平县', 6105, 'fu ping', 'f', NULL, '富平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610581, 2, '610581000000', '韩城市', 6105, 'han cheng', 'h', NULL, '韩城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610582, 2, '610582000000', '华阴市', 6105, 'hua yin', 'h', NULL, '华阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610602, 2, '610602000000', '宝塔区', 6106, 'bao ta', 'b', NULL, '宝塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610603, 2, '610603000000', '安塞区', 6106, 'an sai', 'a', NULL, '安塞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610621, 2, '610621000000', '延长县', 6106, 'yan chang', 'y', NULL, '延长');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610622, 2, '610622000000', '延川县', 6106, 'yan chuan', 'y', NULL, '延川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610625, 2, '610625000000', '志丹县', 6106, 'zhi dan', 'z', NULL, '志丹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610626, 2, '610626000000', '吴起县', 6106, 'wu qi', 'w', NULL, '吴起');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610627, 2, '610627000000', '甘泉县', 6106, 'gan quan', 'g', NULL, '甘泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610628, 2, '610628000000', '富县', 6106, 'fu xian', 'f', NULL, '富县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610629, 2, '610629000000', '洛川县', 6106, 'luo chuan', 'l', NULL, '洛川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610630, 2, '610630000000', '宜川县', 6106, 'yi chuan', 'y', NULL, '宜川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610631, 2, '610631000000', '黄龙县', 6106, 'huang long', 'h', NULL, '黄龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610632, 2, '610632000000', '黄陵县', 6106, 'huang ling', 'h', NULL, '黄陵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610681, 2, '610681000000', '子长市', 6106, 'zi chang', 'z', NULL, '子长');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610702, 2, '610702000000', '汉台区', 6107, 'han tai', 'h', NULL, '汉台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610703, 2, '610703000000', '南郑区', 6107, 'nan zheng', 'n', NULL, '南郑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610722, 2, '610722000000', '城固县', 6107, 'cheng gu', 'c', NULL, '城固');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610723, 2, '610723000000', '洋县', 6107, 'yang xian', 'y', NULL, '洋县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610724, 2, '610724000000', '西乡县', 6107, 'xi xiang', 'x', NULL, '西乡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610725, 2, '610725000000', '勉县', 6107, 'mian xian', 'm', NULL, '勉县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610726, 2, '610726000000', '宁强县', 6107, 'ning qiang', 'n', NULL, '宁强');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610727, 2, '610727000000', '略阳县', 6107, 'lue yang', 'l', NULL, '略阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610728, 2, '610728000000', '镇巴县', 6107, 'zhen ba', 'z', NULL, '镇巴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610729, 2, '610729000000', '留坝县', 6107, 'liu ba', 'l', NULL, '留坝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610730, 2, '610730000000', '佛坪县', 6107, 'fo ping', 'f', NULL, '佛坪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610802, 2, '610802000000', '榆阳区', 6108, 'yu yang', 'y', NULL, '榆阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610803, 2, '610803000000', '横山区', 6108, 'heng shan', 'h', NULL, '横山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610822, 2, '610822000000', '府谷县', 6108, 'fu gu', 'f', NULL, '府谷');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610824, 2, '610824000000', '靖边县', 6108, 'jing bian', 'j', NULL, '靖边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610825, 2, '610825000000', '定边县', 6108, 'ding bian', 'd', NULL, '定边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610826, 2, '610826000000', '绥德县', 6108, 'sui de', 's', NULL, '绥德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610827, 2, '610827000000', '米脂县', 6108, 'mi zhi', 'm', NULL, '米脂');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610828, 2, '610828000000', '佳县', 6108, 'jia xian', 'j', NULL, '佳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610829, 2, '610829000000', '吴堡县', 6108, 'wu bu', 'w', NULL, '吴堡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610830, 2, '610830000000', '清涧县', 6108, 'qing jian', 'q', NULL, '清涧');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610831, 2, '610831000000', '子洲县', 6108, 'zi zhou', 'z', NULL, '子洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610881, 2, '610881000000', '神木市', 6108, 'shen mu', 's', NULL, '神木');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610902, 2, '610902000000', '汉滨区', 6109, 'han bin', 'h', NULL, '汉滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610921, 2, '610921000000', '汉阴县', 6109, 'han yin', 'h', NULL, '汉阴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610922, 2, '610922000000', '石泉县', 6109, 'shi quan', 's', NULL, '石泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610923, 2, '610923000000', '宁陕县', 6109, 'ning shan', 'n', NULL, '宁陕');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610924, 2, '610924000000', '紫阳县', 6109, 'zi yang', 'z', NULL, '紫阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610925, 2, '610925000000', '岚皋县', 6109, 'lan gao', 'l', NULL, '岚皋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610926, 2, '610926000000', '平利县', 6109, 'ping li', 'p', NULL, '平利');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610927, 2, '610927000000', '镇坪县', 6109, 'zhen ping', 'z', NULL, '镇坪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610929, 2, '610929000000', '白河县', 6109, 'bai he', 'b', NULL, '白河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (610981, 2, '610981000000', '旬阳市', 6109, 'xun yang', 'x', NULL, '旬阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (611002, 2, '611002000000', '商州区', 6110, 'shang zhou', 's', NULL, '商州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (611021, 2, '611021000000', '洛南县', 6110, 'luo nan', 'l', NULL, '洛南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (611022, 2, '611022000000', '丹凤县', 6110, 'dan feng', 'd', NULL, '丹凤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (611023, 2, '611023000000', '商南县', 6110, 'shang nan', 's', NULL, '商南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (611024, 2, '611024000000', '山阳县', 6110, 'shan yang', 's', NULL, '山阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (611025, 2, '611025000000', '镇安县', 6110, 'zhen an', 'z', NULL, '镇安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (611026, 2, '611026000000', '柞水县', 6110, 'zha shui', 'z', NULL, '柞水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620102, 2, '620102000000', '城关区', 6201, 'cheng guan', 'c', NULL, '城关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620103, 2, '620103000000', '七里河区', 6201, 'qi li he', 'q', NULL, '七里河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620104, 2, '620104000000', '西固区', 6201, 'xi gu', 'x', NULL, '西固');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620105, 2, '620105000000', '安宁区', 6201, 'an ning', 'a', NULL, '安宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620111, 2, '620111000000', '红古区', 6201, 'hong gu', 'h', NULL, '红古');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620121, 2, '620121000000', '永登县', 6201, 'yong deng', 'y', NULL, '永登');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620122, 2, '620122000000', '皋兰县', 6201, 'gao lan', 'g', NULL, '皋兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620123, 2, '620123000000', '榆中县', 6201, 'yu zhong', 'y', NULL, '榆中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620200, 2, '620200000000', '嘉峪关市', 6202, 'jia yu guan', 'j', NULL, '嘉峪关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620302, 2, '620302000000', '金川区', 6203, 'jin chuan', 'j', NULL, '金川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620321, 2, '620321000000', '永昌县', 6203, 'yong chang', 'y', NULL, '永昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620402, 2, '620402000000', '白银区', 6204, 'bai yin qu', 'b', NULL, '白银区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620403, 2, '620403000000', '平川区', 6204, 'ping chuan', 'p', NULL, '平川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620421, 2, '620421000000', '靖远县', 6204, 'jing yuan', 'j', NULL, '靖远');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620422, 2, '620422000000', '会宁县', 6204, 'hui ning', 'h', NULL, '会宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620423, 2, '620423000000', '景泰县', 6204, 'jing tai', 'j', NULL, '景泰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620502, 2, '620502000000', '秦州区', 6205, 'qin zhou', 'q', NULL, '秦州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620503, 2, '620503000000', '麦积区', 6205, 'mai ji', 'm', NULL, '麦积');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620521, 2, '620521000000', '清水县', 6205, 'qing shui', 'q', NULL, '清水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620522, 2, '620522000000', '秦安县', 6205, 'qin an', 'q', NULL, '秦安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620523, 2, '620523000000', '甘谷县', 6205, 'gan gu', 'g', NULL, '甘谷');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620524, 2, '620524000000', '武山县', 6205, 'wu shan', 'w', NULL, '武山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620525, 2, '620525000000', '张家川回族自治县', 6205, 'zhang jia chuan', 'z', NULL, '张家川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620602, 2, '620602000000', '凉州区', 6206, 'liang zhou', 'l', NULL, '凉州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620621, 2, '620621000000', '民勤县', 6206, 'min qin', 'm', NULL, '民勤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620622, 2, '620622000000', '古浪县', 6206, 'gu lang', 'g', NULL, '古浪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620623, 2, '620623000000', '天祝藏族自治县', 6206, 'tian zhu', 't', NULL, '天祝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620702, 2, '620702000000', '甘州区', 6207, 'gan zhou', 'g', NULL, '甘州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620721, 2, '620721000000', '肃南裕固族自治县', 6207, 'su nan', 's', NULL, '肃南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620722, 2, '620722000000', '民乐县', 6207, 'min le', 'm', NULL, '民乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620723, 2, '620723000000', '临泽县', 6207, 'lin ze', 'l', NULL, '临泽');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620724, 2, '620724000000', '高台县', 6207, 'gao tai', 'g', NULL, '高台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620725, 2, '620725000000', '山丹县', 6207, 'shan dan', 's', NULL, '山丹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620802, 2, '620802000000', '崆峒区', 6208, 'kong tong', 'k', NULL, '崆峒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620821, 2, '620821000000', '泾川县', 6208, 'jing chuan', 'j', NULL, '泾川');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620822, 2, '620822000000', '灵台县', 6208, 'ling tai', 'l', NULL, '灵台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620823, 2, '620823000000', '崇信县', 6208, 'chong xin', 'c', NULL, '崇信');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620825, 2, '620825000000', '庄浪县', 6208, 'zhuang lang', 'z', NULL, '庄浪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620826, 2, '620826000000', '静宁县', 6208, 'jing ning', 'j', NULL, '静宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620881, 2, '620881000000', '华亭市', 6208, 'hua ting', 'h', NULL, '华亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620902, 2, '620902000000', '肃州区', 6209, 'su zhou', 's', NULL, '肃州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620921, 2, '620921000000', '金塔县', 6209, 'jin ta', 'j', NULL, '金塔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620922, 2, '620922000000', '瓜州县', 6209, 'gua zhou', 'g', NULL, '瓜州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620923, 2, '620923000000', '肃北蒙古族自治县', 6209, 'su bei', 's', NULL, '肃北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620924, 2, '620924000000', '阿克塞哈萨克族自治县', 6209, 'a ke sai', 'a', NULL, '阿克塞');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620981, 2, '620981000000', '玉门市', 6209, 'yu men', 'y', NULL, '玉门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (620982, 2, '620982000000', '敦煌市', 6209, 'dun huang', 'd', NULL, '敦煌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621002, 2, '621002000000', '西峰区', 6210, 'xi feng', 'x', NULL, '西峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621021, 2, '621021000000', '庆城县', 6210, 'qing cheng', 'q', NULL, '庆城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621022, 2, '621022000000', '环县', 6210, 'huan xian', 'h', NULL, '环县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621023, 2, '621023000000', '华池县', 6210, 'hua chi', 'h', NULL, '华池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621024, 2, '621024000000', '合水县', 6210, 'he shui', 'h', NULL, '合水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621025, 2, '621025000000', '正宁县', 6210, 'zheng ning', 'z', NULL, '正宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621026, 2, '621026000000', '宁县', 6210, 'ning xian', 'n', NULL, '宁县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621027, 2, '621027000000', '镇原县', 6210, 'zhen yuan', 'z', NULL, '镇原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621102, 2, '621102000000', '安定区', 6211, 'an ding', 'a', NULL, '安定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621121, 2, '621121000000', '通渭县', 6211, 'tong wei', 't', NULL, '通渭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621122, 2, '621122000000', '陇西县', 6211, 'long xi', 'l', NULL, '陇西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621123, 2, '621123000000', '渭源县', 6211, 'wei yuan', 'w', NULL, '渭源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621124, 2, '621124000000', '临洮县', 6211, 'lin tao', 'l', NULL, '临洮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621125, 2, '621125000000', '漳县', 6211, 'zhang xian', 'z', NULL, '漳县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621126, 2, '621126000000', '岷县', 6211, 'min xian', 'm', NULL, '岷县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621202, 2, '621202000000', '武都区', 6212, 'wu du', 'w', NULL, '武都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621221, 2, '621221000000', '成县', 6212, 'cheng xian', 'c', NULL, '成县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621222, 2, '621222000000', '文县', 6212, 'wen xian', 'w', NULL, '文县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621223, 2, '621223000000', '宕昌县', 6212, 'tan chang', 't', NULL, '宕昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621224, 2, '621224000000', '康县', 6212, 'kang xian', 'k', NULL, '康县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621225, 2, '621225000000', '西和县', 6212, 'xi he', 'x', NULL, '西和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621226, 2, '621226000000', '礼县', 6212, 'li xian', 'l', NULL, '礼县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621227, 2, '621227000000', '徽县', 6212, 'hui xian', 'h', NULL, '徽县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (621228, 2, '621228000000', '两当县', 6212, 'liang dang', 'l', NULL, '两当');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622901, 2, '622901000000', '临夏市', 6229, 'lin xia shi', 'l', NULL, '临夏市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622921, 2, '622921000000', '临夏县', 6229, 'lin xia xian', 'l', NULL, '临夏县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622922, 2, '622922000000', '康乐县', 6229, 'kang le', 'k', NULL, '康乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622923, 2, '622923000000', '永靖县', 6229, 'yong jing', 'y', NULL, '永靖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622924, 2, '622924000000', '广河县', 6229, 'guang he', 'g', NULL, '广河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622925, 2, '622925000000', '和政县', 6229, 'he zheng', 'h', NULL, '和政');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622926, 2, '622926000000', '东乡族自治县', 6229, 'dong xiang zu zi zhi xian', 'd', NULL, '东乡族自治县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (622927, 2, '622927000000', '积石山保安族东乡族撒拉族自治县', 6229, 'ji shi shan', 'j', NULL, '积石山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623001, 2, '623001000000', '合作市', 6230, 'he zuo', 'h', NULL, '合作');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623021, 2, '623021000000', '临潭县', 6230, 'lin tan', 'l', NULL, '临潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623022, 2, '623022000000', '卓尼县', 6230, 'zhuo ni', 'z', NULL, '卓尼');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623023, 2, '623023000000', '舟曲县', 6230, 'zhou qu', 'z', NULL, '舟曲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623024, 2, '623024000000', '迭部县', 6230, 'die bu', 'd', NULL, '迭部');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623025, 2, '623025000000', '玛曲县', 6230, 'ma qu', 'm', NULL, '玛曲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623026, 2, '623026000000', '碌曲县', 6230, 'lu qu', 'l', NULL, '碌曲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (623027, 2, '623027000000', '夏河县', 6230, 'xia he', 'x', NULL, '夏河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630102, 2, '630102000000', '城东区', 6301, 'cheng dong', 'c', NULL, '城东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630103, 2, '630103000000', '城中区', 6301, 'cheng zhong', 'c', NULL, '城中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630104, 2, '630104000000', '城西区', 6301, 'cheng xi', 'c', NULL, '城西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630105, 2, '630105000000', '城北区', 6301, 'cheng bei', 'c', NULL, '城北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630106, 2, '630106000000', '湟中区', 6301, 'huang zhong', 'h', NULL, '湟中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630121, 2, '630121000000', '大通回族土族自治县', 6301, 'da tong', 'd', NULL, '大通');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630123, 2, '630123000000', '湟源县', 6301, 'huang yuan', 'h', NULL, '湟源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630202, 2, '630202000000', '乐都区', 6302, 'le du', 'l', NULL, '乐都');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630203, 2, '630203000000', '平安区', 6302, 'ping an', 'p', NULL, '平安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630222, 2, '630222000000', '民和回族土族自治县', 6302, 'min he', 'm', NULL, '民和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630223, 2, '630223000000', '互助土族自治县', 6302, 'hu zhu', 'h', NULL, '互助');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630224, 2, '630224000000', '化隆回族自治县', 6302, 'hua long', 'h', NULL, '化隆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (630225, 2, '630225000000', '循化撒拉族自治县', 6302, 'xun hua', 'x', NULL, '循化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632221, 2, '632221000000', '门源回族自治县', 6322, 'men yuan', 'm', NULL, '门源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632222, 2, '632222000000', '祁连县', 6322, 'qi lian', 'q', NULL, '祁连');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632223, 2, '632223000000', '海晏县', 6322, 'hai yan', 'h', NULL, '海晏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632224, 2, '632224000000', '刚察县', 6322, 'gang cha', 'g', NULL, '刚察');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632301, 2, '632301000000', '同仁市', 6323, 'tong ren', 't', NULL, '同仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632322, 2, '632322000000', '尖扎县', 6323, 'jian zha', 'j', NULL, '尖扎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632323, 2, '632323000000', '泽库县', 6323, 'ze ku', 'z', NULL, '泽库');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632324, 2, '632324000000', '河南蒙古族自治县', 6323, 'he nan', 'h', NULL, '河南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632521, 2, '632521000000', '共和县', 6325, 'gong he', 'g', NULL, '共和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632522, 2, '632522000000', '同德县', 6325, 'tong de', 't', NULL, '同德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632523, 2, '632523000000', '贵德县', 6325, 'gui de', 'g', NULL, '贵德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632524, 2, '632524000000', '兴海县', 6325, 'xing hai', 'x', NULL, '兴海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632525, 2, '632525000000', '贵南县', 6325, 'gui nan', 'g', NULL, '贵南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632621, 2, '632621000000', '玛沁县', 6326, 'ma qin', 'm', NULL, '玛沁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632622, 2, '632622000000', '班玛县', 6326, 'ban ma', 'b', NULL, '班玛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632623, 2, '632623000000', '甘德县', 6326, 'gan de', 'g', NULL, '甘德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632624, 2, '632624000000', '达日县', 6326, 'da ri', 'd', NULL, '达日');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632625, 2, '632625000000', '久治县', 6326, 'jiu zhi', 'j', NULL, '久治');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632626, 2, '632626000000', '玛多县', 6326, 'ma duo', 'm', NULL, '玛多');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632701, 2, '632701000000', '玉树市', 6327, 'yu shu shi', 'y', NULL, '玉树市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632722, 2, '632722000000', '杂多县', 6327, 'za duo', 'z', NULL, '杂多');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632723, 2, '632723000000', '称多县', 6327, 'cheng duo', 'c', NULL, '称多');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632724, 2, '632724000000', '治多县', 6327, 'zhi duo', 'z', NULL, '治多');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632725, 2, '632725000000', '囊谦县', 6327, 'nang qian', 'n', NULL, '囊谦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632726, 2, '632726000000', '曲麻莱县', 6327, 'qu ma lai', 'q', NULL, '曲麻莱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632801, 2, '632801000000', '格尔木市', 6328, 'ge er mu', 'g', NULL, '格尔木');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632802, 2, '632802000000', '德令哈市', 6328, 'de ling ha', 'd', NULL, '德令哈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632803, 2, '632803000000', '茫崖市', 6328, 'mang ya', 'm', NULL, '茫崖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632821, 2, '632821000000', '乌兰县', 6328, 'wu lan', 'w', NULL, '乌兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632822, 2, '632822000000', '都兰县', 6328, 'du lan', 'd', NULL, '都兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632823, 2, '632823000000', '天峻县', 6328, 'tian jun', 't', NULL, '天峻');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (632825, 2, '632825000000', '大柴旦行政委员会', 6328, 'da chai dan xing zheng wei yuan hui', 'd', NULL, '大柴旦行政委员会');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640104, 2, '640104000000', '兴庆区', 6401, 'xing qing', 'x', NULL, '兴庆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640105, 2, '640105000000', '西夏区', 6401, 'xi xia', 'x', NULL, '西夏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640106, 2, '640106000000', '金凤区', 6401, 'jin feng', 'j', NULL, '金凤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640121, 2, '640121000000', '永宁县', 6401, 'yong ning', 'y', NULL, '永宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640122, 2, '640122000000', '贺兰县', 6401, 'he lan', 'h', NULL, '贺兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640181, 2, '640181000000', '灵武市', 6401, 'ling wu', 'l', NULL, '灵武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640202, 2, '640202000000', '大武口区', 6402, 'da wu kou', 'd', NULL, '大武口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640205, 2, '640205000000', '惠农区', 6402, 'hui nong', 'h', NULL, '惠农');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640221, 2, '640221000000', '平罗县', 6402, 'ping luo', 'p', NULL, '平罗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640302, 2, '640302000000', '利通区', 6403, 'li tong', 'l', NULL, '利通');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640303, 2, '640303000000', '红寺堡区', 6403, 'hong si bu', 'h', NULL, '红寺堡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640323, 2, '640323000000', '盐池县', 6403, 'yan chi', 'y', NULL, '盐池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640324, 2, '640324000000', '同心县', 6403, 'tong xin', 't', NULL, '同心');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640381, 2, '640381000000', '青铜峡市', 6403, 'qing tong xia', 'q', NULL, '青铜峡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640402, 2, '640402000000', '原州区', 6404, 'yuan zhou', 'y', NULL, '原州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640422, 2, '640422000000', '西吉县', 6404, 'xi ji', 'x', NULL, '西吉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640423, 2, '640423000000', '隆德县', 6404, 'long de', 'l', NULL, '隆德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640424, 2, '640424000000', '泾源县', 6404, 'jing yuan', 'j', NULL, '泾源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640425, 2, '640425000000', '彭阳县', 6404, 'peng yang', 'p', NULL, '彭阳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640502, 2, '640502000000', '沙坡头区', 6405, 'sha po tou', 's', NULL, '沙坡头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640521, 2, '640521000000', '中宁县', 6405, 'zhong ning', 'z', NULL, '中宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (640522, 2, '640522000000', '海原县', 6405, 'hai yuan', 'h', NULL, '海原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650102, 2, '650102000000', '天山区', 6501, 'tian shan', 't', NULL, '天山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650103, 2, '650103000000', '沙依巴克区', 6501, 'sha yi ba ke qu', 's', NULL, '沙依巴克区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650104, 2, '650104000000', '新市区', 6501, 'xin shi', 'x', NULL, '新市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650105, 2, '650105000000', '水磨沟区', 6501, 'shui mo gou', 's', NULL, '水磨沟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650106, 2, '650106000000', '头屯河区', 6501, 'tou tun he', 't', NULL, '头屯河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650107, 2, '650107000000', '达坂城区', 6501, 'da ban cheng', 'd', NULL, '达坂城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650109, 2, '650109000000', '米东区', 6501, 'mi dong', 'm', NULL, '米东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650121, 2, '650121000000', '乌鲁木齐县', 6501, 'wu lu mu qi xian', 'w', NULL, '乌鲁木齐县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650202, 2, '650202000000', '独山子区', 6502, 'du shan zi', 'd', NULL, '独山子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650203, 2, '650203000000', '克拉玛依区', 6502, 'ke la ma yi qu', 'k', NULL, '克拉玛依区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650204, 2, '650204000000', '白碱滩区', 6502, 'bai jian tan', 'b', NULL, '白碱滩');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650205, 2, '650205000000', '乌尔禾区', 6502, 'wu er he', 'w', NULL, '乌尔禾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650402, 2, '650402000000', '高昌区', 6504, 'gao chang', 'g', NULL, '高昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650421, 2, '650421000000', '鄯善县', 6504, 'shan shan', 's', NULL, '鄯善');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650422, 2, '650422000000', '托克逊县', 6504, 'tuo ke xun', 't', NULL, '托克逊');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650502, 2, '650502000000', '伊州区', 6505, 'yi zhou', 'y', NULL, '伊州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650521, 2, '650521000000', '巴里坤哈萨克自治县', 6505, 'ba li kun', 'b', NULL, '巴里坤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (650522, 2, '650522000000', '伊吾县', 6505, 'yi wu', 'y', NULL, '伊吾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652301, 2, '652301000000', '昌吉市', 6523, 'chang ji shi', 'c', NULL, '昌吉市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652302, 2, '652302000000', '阜康市', 6523, 'fu kang', 'f', NULL, '阜康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652323, 2, '652323000000', '呼图壁县', 6523, 'hu tu bi', 'h', NULL, '呼图壁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652324, 2, '652324000000', '玛纳斯县', 6523, 'ma na si', 'm', NULL, '玛纳斯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652325, 2, '652325000000', '奇台县', 6523, 'qi tai', 'q', NULL, '奇台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652327, 2, '652327000000', '吉木萨尔县', 6523, 'ji mu sa er', 'j', NULL, '吉木萨尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652328, 2, '652328000000', '木垒哈萨克自治县', 6523, 'mu lei', 'm', NULL, '木垒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652701, 2, '652701000000', '博乐市', 6527, 'bo le', 'b', NULL, '博乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652702, 2, '652702000000', '阿拉山口市', 6527, 'a la shan kou', 'a', NULL, '阿拉山口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652722, 2, '652722000000', '精河县', 6527, 'jing he', 'j', NULL, '精河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652723, 2, '652723000000', '温泉县', 6527, 'wen quan', 'w', NULL, '温泉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652801, 2, '652801000000', '库尔勒市', 6528, 'ku er le', 'k', NULL, '库尔勒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652822, 2, '652822000000', '轮台县', 6528, 'lun tai', 'l', NULL, '轮台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652823, 2, '652823000000', '尉犁县', 6528, 'yu li', 'y', NULL, '尉犁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652824, 2, '652824000000', '若羌县', 6528, 'ruo qiang', 'r', NULL, '若羌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652825, 2, '652825000000', '且末县', 6528, 'qie mo', 'q', NULL, '且末');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652826, 2, '652826000000', '焉耆回族自治县', 6528, 'yan qi', 'y', NULL, '焉耆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652827, 2, '652827000000', '和静县', 6528, 'he jing', 'h', NULL, '和静');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652828, 2, '652828000000', '和硕县', 6528, 'he shuo', 'h', NULL, '和硕');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652829, 2, '652829000000', '博湖县', 6528, 'bo hu', 'b', NULL, '博湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652901, 2, '652901000000', '阿克苏市', 6529, 'a ke su shi', 'a', NULL, '阿克苏市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652902, 2, '652902000000', '库车市', 6529, 'ku che', 'k', NULL, '库车');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652922, 2, '652922000000', '温宿县', 6529, 'wen su', 'w', NULL, '温宿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652924, 2, '652924000000', '沙雅县', 6529, 'sha ya', 's', NULL, '沙雅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652925, 2, '652925000000', '新和县', 6529, 'xin he', 'x', NULL, '新和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652926, 2, '652926000000', '拜城县', 6529, 'bai cheng', 'b', NULL, '拜城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652927, 2, '652927000000', '乌什县', 6529, 'wu shi', 'w', NULL, '乌什');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652928, 2, '652928000000', '阿瓦提县', 6529, 'a wa ti', 'a', NULL, '阿瓦提');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (652929, 2, '652929000000', '柯坪县', 6529, 'ke ping', 'k', NULL, '柯坪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653001, 2, '653001000000', '阿图什市', 6530, 'a tu shi', 'a', NULL, '阿图什');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653022, 2, '653022000000', '阿克陶县', 6530, 'a ke tao', 'a', NULL, '阿克陶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653023, 2, '653023000000', '阿合奇县', 6530, 'a he qi', 'a', NULL, '阿合奇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653024, 2, '653024000000', '乌恰县', 6530, 'wu qia', 'w', NULL, '乌恰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653101, 2, '653101000000', '喀什市', 6531, 'ka shi shi', 'k', NULL, '喀什市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653121, 2, '653121000000', '疏附县', 6531, 'shu fu', 's', NULL, '疏附');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653122, 2, '653122000000', '疏勒县', 6531, 'shu le', 's', NULL, '疏勒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653123, 2, '653123000000', '英吉沙县', 6531, 'ying ji sha', 'y', NULL, '英吉沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653124, 2, '653124000000', '泽普县', 6531, 'ze pu', 'z', NULL, '泽普');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653125, 2, '653125000000', '莎车县', 6531, 'sha che', 's', NULL, '莎车');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653126, 2, '653126000000', '叶城县', 6531, 'ye cheng', 'y', NULL, '叶城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653127, 2, '653127000000', '麦盖提县', 6531, 'mai gai ti', 'm', NULL, '麦盖提');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653128, 2, '653128000000', '岳普湖县', 6531, 'yue pu hu', 'y', NULL, '岳普湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653129, 2, '653129000000', '伽师县', 6531, 'jia shi', 'j', NULL, '伽师');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653130, 2, '653130000000', '巴楚县', 6531, 'ba chu', 'b', NULL, '巴楚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653131, 2, '653131000000', '塔什库尔干塔吉克自治县', 6531, 'ta shi ku er gan', 't', NULL, '塔什库尔干');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653201, 2, '653201000000', '和田市', 6532, 'he tian shi', 'h', NULL, '和田市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653221, 2, '653221000000', '和田县', 6532, 'he tian xian', 'h', NULL, '和田县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653222, 2, '653222000000', '墨玉县', 6532, 'mo yu', 'm', NULL, '墨玉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653223, 2, '653223000000', '皮山县', 6532, 'pi shan', 'p', NULL, '皮山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653224, 2, '653224000000', '洛浦县', 6532, 'luo pu', 'l', NULL, '洛浦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653225, 2, '653225000000', '策勒县', 6532, 'ce le', 'c', NULL, '策勒');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653226, 2, '653226000000', '于田县', 6532, 'yu tian', 'y', NULL, '于田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (653227, 2, '653227000000', '民丰县', 6532, 'min feng', 'm', NULL, '民丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654002, 2, '654002000000', '伊宁市', 6540, 'yi ning shi', 'y', NULL, '伊宁市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654003, 2, '654003000000', '奎屯市', 6540, 'kui tun', 'k', NULL, '奎屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654004, 2, '654004000000', '霍尔果斯市', 6540, 'huo er guo si', 'h', NULL, '霍尔果斯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654021, 2, '654021000000', '伊宁县', 6540, 'yi ning xian', 'y', NULL, '伊宁县');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654022, 2, '654022000000', '察布查尔锡伯自治县', 6540, 'cha bu cha er', 'c', NULL, '察布查尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654023, 2, '654023000000', '霍城县', 6540, 'huo cheng', 'h', NULL, '霍城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654024, 2, '654024000000', '巩留县', 6540, 'gong liu', 'g', NULL, '巩留');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654025, 2, '654025000000', '新源县', 6540, 'xin yuan', 'x', NULL, '新源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654026, 2, '654026000000', '昭苏县', 6540, 'zhao su', 'z', NULL, '昭苏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654027, 2, '654027000000', '特克斯县', 6540, 'te ke si', 't', NULL, '特克斯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654028, 2, '654028000000', '尼勒克县', 6540, 'ni le ke', 'n', NULL, '尼勒克');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654201, 2, '654201000000', '塔城市', 6542, 'ta cheng shi', 't', NULL, '塔城市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654202, 2, '654202000000', '乌苏市', 6542, 'wu su', 'w', NULL, '乌苏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654203, 2, '654203000000', '沙湾市', 6542, 'sha wan', 's', NULL, '沙湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654221, 2, '654221000000', '额敏县', 6542, 'e min', 'e', NULL, '额敏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654224, 2, '654224000000', '托里县', 6542, 'tuo li', 't', NULL, '托里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654225, 2, '654225000000', '裕民县', 6542, 'yu min', 'y', NULL, '裕民');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654226, 2, '654226000000', '和布克赛尔蒙古自治县', 6542, 'he bu ke sai er', 'h', NULL, '和布克赛尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654301, 2, '654301000000', '阿勒泰市', 6543, 'a le tai shi', 'a', NULL, '阿勒泰市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654321, 2, '654321000000', '布尔津县', 6543, 'bu er jin', 'b', NULL, '布尔津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654322, 2, '654322000000', '富蕴县', 6543, 'fu yun', 'f', NULL, '富蕴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654323, 2, '654323000000', '福海县', 6543, 'fu hai', 'f', NULL, '福海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654324, 2, '654324000000', '哈巴河县', 6543, 'ha ba he', 'h', NULL, '哈巴河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654325, 2, '654325000000', '青河县', 6543, 'qing he', 'q', NULL, '青河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (654326, 2, '654326000000', '吉木乃县', 6543, 'ji mu nai', 'j', NULL, '吉木乃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659001, 1, '659001000000', '石河子市', 65, 'shi he zi', 's', NULL, '石河子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659002, 1, '659002000000', '阿拉尔市', 65, 'a la er', 'a', NULL, '阿拉尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659003, 1, '659003000000', '图木舒克市', 65, 'tu mu shu ke', 't', NULL, '图木舒克');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659004, 1, '659004000000', '五家渠市', 65, 'wu jia qu', 'w', NULL, '五家渠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659005, 1, '659005000000', '北屯市', 65, 'bei tun', 'b', NULL, '北屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659006, 1, '659006000000', '铁门关市', 65, 'tie men guan', 't', NULL, '铁门关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659007, 1, '659007000000', '双河市', 65, 'shuang he', 's', NULL, '双河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659008, 1, '659008000000', '可克达拉市', 65, 'ke ke da la', 'k', NULL, '可克达拉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659009, 1, '659009000000', '昆玉市', 65, 'kun yu', 'k', NULL, '昆玉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659010, 1, '659010000000', '胡杨河市', 65, 'hu yang he', 'h', NULL, '胡杨河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659011, 1, '659011000000', '新星市', 65, 'xin xing', 'x', NULL, '新星');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710101, 2, '710101000000', '中正区', 7101, 'zhong zheng', 'z', NULL, '中正');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710102, 2, '710102000000', '大同区', 7101, 'da tong', 'd', NULL, '大同');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710103, 2, '710103000000', '中山区', 7101, 'zhong shan', 'z', NULL, '中山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710104, 2, '710104000000', '松山区', 7101, 'song shan', 's', NULL, '松山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710105, 2, '710105000000', '大安区', 7101, 'da an', 'd', NULL, '大安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710106, 2, '710106000000', '万华区', 7101, 'wan hua', 'w', NULL, '万华');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710107, 2, '710107000000', '信义区', 7101, 'xin yi', 'x', NULL, '信义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710108, 2, '710108000000', '士林区', 7101, 'shi lin', 's', NULL, '士林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710109, 2, '710109000000', '北投区', 7101, 'bei tou', 'b', NULL, '北投');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710110, 2, '710110000000', '内湖区', 7101, 'nei hu', 'n', NULL, '内湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710111, 2, '710111000000', '南港区', 7101, 'nan gang', 'n', NULL, '南港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710112, 2, '710112000000', '文山区', 7101, 'wen shan', 'w', NULL, '文山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710201, 2, '710201000000', '新兴区', 7102, 'xin xing', 'x', NULL, '新兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710202, 2, '710202000000', '前金区', 7102, 'qian jin', 'q', NULL, '前金');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710203, 2, '710203000000', '苓雅区', 7102, 'ling ya', 'l', NULL, '苓雅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710204, 2, '710204000000', '盐埕区', 7102, 'yan cheng', 'y', NULL, '盐埕');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710205, 2, '710205000000', '鼓山区', 7102, 'gu shan', 'g', NULL, '鼓山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710206, 2, '710206000000', '旗津区', 7102, 'qi jin', 'q', NULL, '旗津');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710207, 2, '710207000000', '前镇区', 7102, 'qian zhen', 'q', NULL, '前镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710208, 2, '710208000000', '三民区', 7102, 'san min', 's', NULL, '三民');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710209, 2, '710209000000', '左营区', 7102, 'zuo ying', 'z', NULL, '左营');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710210, 2, '710210000000', '楠梓区', 7102, 'nan zi', 'n', NULL, '楠梓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710211, 2, '710211000000', '小港区', 7102, 'xiao gang', 'x', NULL, '小港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710242, 2, '710242000000', '仁武区', 7102, 'ren wu', 'r', NULL, '仁武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710243, 2, '710243000000', '大社区', 7102, 'da she', 'd', NULL, '大社');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710244, 2, '710244000000', '冈山区', 7102, 'gang shan', 'g', NULL, '冈山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710245, 2, '710245000000', '路竹区', 7102, 'lu zhu', 'l', NULL, '路竹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710246, 2, '710246000000', '阿莲区', 7102, 'a lian', 'a', NULL, '阿莲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710247, 2, '710247000000', '田寮区', 7102, 'tian liao', 't', NULL, '田寮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710248, 2, '710248000000', '燕巢区', 7102, 'yan chao', 'y', NULL, '燕巢');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710249, 2, '710249000000', '桥头区', 7102, 'qiao tou', 'q', NULL, '桥头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710250, 2, '710250000000', '梓官区', 7102, 'zi guan', 'z', NULL, '梓官');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710251, 2, '710251000000', '弥陀区', 7102, 'mi tuo', 'm', NULL, '弥陀');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710252, 2, '710252000000', '永安区', 7102, 'yong an', 'y', NULL, '永安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710253, 2, '710253000000', '湖内区', 7102, 'hu nei', 'h', NULL, '湖内');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710254, 2, '710254000000', '凤山区', 7102, 'feng shan', 'f', NULL, '凤山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710255, 2, '710255000000', '大寮区', 7102, 'da liao', 'd', NULL, '大寮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710256, 2, '710256000000', '林园区', 7102, 'lin yuan', 'l', NULL, '林园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710257, 2, '710257000000', '鸟松区', 7102, 'niao song', 'n', NULL, '鸟松');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710258, 2, '710258000000', '大树区', 7102, 'da shu', 'd', NULL, '大树');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710259, 2, '710259000000', '旗山区', 7102, 'qi shan', 'q', NULL, '旗山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710260, 2, '710260000000', '美浓区', 7102, 'mei nong', 'm', NULL, '美浓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710261, 2, '710261000000', '六龟区', 7102, 'liu gui', 'l', NULL, '六龟');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710262, 2, '710262000000', '内门区', 7102, 'nei men', 'n', NULL, '内门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710263, 2, '710263000000', '杉林区', 7102, 'shan lin', 's', NULL, '杉林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710264, 2, '710264000000', '甲仙区', 7102, 'jia xian', 'j', NULL, '甲仙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710265, 2, '710265000000', '桃源区', 7102, 'tao yuan', 't', NULL, '桃源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710266, 2, '710266000000', '那玛夏区', 7102, 'na ma xia', 'n', NULL, '那玛夏');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710267, 2, '710267000000', '茂林区', 7102, 'mao lin', 'm', NULL, '茂林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710268, 2, '710268000000', '茄萣区', 7102, 'qie ding', 'q', NULL, '茄萣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710301, 2, '710301000000', '中西区', 7103, 'zhong xi', 'z', NULL, '中西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710302, 2, '710302000000', '东区', 7103, 'dong qu', 'd', NULL, '东区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710303, 2, '710303000000', '南区', 7103, 'nan qu', 'n', NULL, '南区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710304, 2, '710304000000', '北区', 7103, 'bei qu', 'b', NULL, '北区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710305, 2, '710305000000', '安平区', 7103, 'an ping', 'a', NULL, '安平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710306, 2, '710306000000', '安南区', 7103, 'an nan', 'a', NULL, '安南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710339, 2, '710339000000', '永康区', 7103, 'yong kang', 'y', NULL, '永康');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710340, 2, '710340000000', '归仁区', 7103, 'gui ren', 'g', NULL, '归仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710341, 2, '710341000000', '新化区', 7103, 'xin hua', 'x', NULL, '新化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710342, 2, '710342000000', '左镇区', 7103, 'zuo zhen', 'z', NULL, '左镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710343, 2, '710343000000', '玉井区', 7103, 'yu jing', 'y', NULL, '玉井');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710344, 2, '710344000000', '楠西区', 7103, 'nan xi', 'n', NULL, '楠西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710345, 2, '710345000000', '南化区', 7103, 'nan hua', 'n', NULL, '南化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710346, 2, '710346000000', '仁德区', 7103, 'ren de', 'r', NULL, '仁德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710347, 2, '710347000000', '关庙区', 7103, 'guan miao', 'g', NULL, '关庙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710348, 2, '710348000000', '龙崎区', 7103, 'long qi', 'l', NULL, '龙崎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710349, 2, '710349000000', '官田区', 7103, 'guan tian', 'g', NULL, '官田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710350, 2, '710350000000', '麻豆区', 7103, 'ma dou', 'm', NULL, '麻豆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710351, 2, '710351000000', '佳里区', 7103, 'jia li', 'j', NULL, '佳里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710352, 2, '710352000000', '西港区', 7103, 'xi gang', 'x', NULL, '西港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710353, 2, '710353000000', '七股区', 7103, 'qi gu', 'q', NULL, '七股');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710354, 2, '710354000000', '将军区', 7103, 'jiang jun', 'j', NULL, '将军');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710355, 2, '710355000000', '学甲区', 7103, 'xue jia', 'x', NULL, '学甲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710356, 2, '710356000000', '北门区', 7103, 'bei men', 'b', NULL, '北门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710357, 2, '710357000000', '新营区', 7103, 'xin ying', 'x', NULL, '新营');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710358, 2, '710358000000', '后壁区', 7103, 'hou bi', 'h', NULL, '后壁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710359, 2, '710359000000', '白河区', 7103, 'bai he', 'b', NULL, '白河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710360, 2, '710360000000', '东山区', 7103, 'dong shan', 'd', NULL, '东山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710361, 2, '710361000000', '六甲区', 7103, 'liu jia', 'l', NULL, '六甲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710362, 2, '710362000000', '下营区', 7103, 'xia ying', 'x', NULL, '下营');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710363, 2, '710363000000', '柳营区', 7103, 'liu ying', 'l', NULL, '柳营');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710364, 2, '710364000000', '盐水区', 7103, 'yan shui', 'y', NULL, '盐水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710365, 2, '710365000000', '善化区', 7103, 'shan hua', 's', NULL, '善化');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710366, 2, '710366000000', '大内区', 7103, 'da nei', 'd', NULL, '大内');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710367, 2, '710367000000', '山上区', 7103, 'shan shang', 's', NULL, '山上');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710368, 2, '710368000000', '新市区', 7103, 'xin shi', 'x', NULL, '新市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710369, 2, '710369000000', '安定区', 7103, 'an ding', 'a', NULL, '安定');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710401, 2, '710401000000', '中区', 7104, 'zhong qu', 'z', NULL, '中区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710402, 2, '710402000000', '东区', 7104, 'dong qu', 'd', NULL, '东区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710403, 2, '710403000000', '南区', 7104, 'nan qu', 'n', NULL, '南区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710404, 2, '710404000000', '西区', 7104, 'xi qu', 'x', NULL, '西区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710405, 2, '710405000000', '北区', 7104, 'bei qu', 'b', NULL, '北区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710406, 2, '710406000000', '北屯区', 7104, 'bei tun', 'b', NULL, '北屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710407, 2, '710407000000', '西屯区', 7104, 'xi tun', 'x', NULL, '西屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710408, 2, '710408000000', '南屯区', 7104, 'nan tun', 'n', NULL, '南屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710431, 2, '710431000000', '太平区', 7104, 'tai ping', 't', NULL, '太平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710432, 2, '710432000000', '大里区', 7104, 'da li', 'd', NULL, '大里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710433, 2, '710433000000', '雾峰区', 7104, 'wu feng', 'w', NULL, '雾峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710434, 2, '710434000000', '乌日区', 7104, 'wu ri', 'w', NULL, '乌日');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710435, 2, '710435000000', '丰原区', 7104, 'feng yuan', 'f', NULL, '丰原');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710436, 2, '710436000000', '后里区', 7104, 'hou li', 'h', NULL, '后里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710437, 2, '710437000000', '石冈区', 7104, 'shi gang', 's', NULL, '石冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710438, 2, '710438000000', '东势区', 7104, 'dong shi', 'd', NULL, '东势');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710439, 2, '710439000000', '和平区', 7104, 'he ping', 'h', NULL, '和平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710440, 2, '710440000000', '新社区', 7104, 'xin she', 'x', NULL, '新社');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710441, 2, '710441000000', '潭子区', 7104, 'tan zi', 't', NULL, '潭子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710442, 2, '710442000000', '大雅区', 7104, 'da ya', 'd', NULL, '大雅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710443, 2, '710443000000', '神冈区', 7104, 'shen gang', 's', NULL, '神冈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710444, 2, '710444000000', '大肚区', 7104, 'da du', 'd', NULL, '大肚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710445, 2, '710445000000', '沙鹿区', 7104, 'sha lu', 's', NULL, '沙鹿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710446, 2, '710446000000', '龙井区', 7104, 'long jing', 'l', NULL, '龙井');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710447, 2, '710447000000', '梧栖区', 7104, 'wu qi', 'w', NULL, '梧栖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710448, 2, '710448000000', '清水区', 7104, 'qing shui', 'q', NULL, '清水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710449, 2, '710449000000', '大甲区', 7104, 'da jia', 'd', NULL, '大甲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710450, 2, '710450000000', '外埔区', 7104, 'wai bu', 'w', NULL, '外埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710451, 2, '710451000000', '大安区', 7104, 'da an', 'd', NULL, '大安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710614, 2, '710614000000', '南投市', 7106, 'nan tou shi', 'n', NULL, '南投市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710615, 2, '710615000000', '中寮乡', 7106, 'zhong liao', 'z', NULL, '中寮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710616, 2, '710616000000', '草屯镇', 7106, 'cao tun', 'c', NULL, '草屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710617, 2, '710617000000', '国姓乡', 7106, 'guo xing', 'g', NULL, '国姓');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710618, 2, '710618000000', '埔里镇', 7106, 'bu li', 'b', NULL, '埔里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710619, 2, '710619000000', '仁爱乡', 7106, 'ren ai', 'r', NULL, '仁爱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710620, 2, '710620000000', '名间乡', 7106, 'ming jian', 'm', NULL, '名间');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710621, 2, '710621000000', '集集镇', 7106, 'ji ji', 'j', NULL, '集集');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710622, 2, '710622000000', '水里乡', 7106, 'shui li', 's', NULL, '水里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710623, 2, '710623000000', '鱼池乡', 7106, 'yu chi', 'y', NULL, '鱼池');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710624, 2, '710624000000', '信义乡', 7106, 'xin yi', 'x', NULL, '信义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710625, 2, '710625000000', '竹山镇', 7106, 'zhu shan', 'z', NULL, '竹山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710626, 2, '710626000000', '鹿谷乡', 7106, 'lu gu', 'l', NULL, '鹿谷');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710701, 2, '710701000000', '仁爱区', 7107, 'ren ai', 'r', NULL, '仁爱');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710702, 2, '710702000000', '信义区', 7107, 'xin yi', 'x', NULL, '信义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710703, 2, '710703000000', '中正区', 7107, 'zhong zheng', 'z', NULL, '中正');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710704, 2, '710704000000', '中山区', 7107, 'zhong shan', 'z', NULL, '中山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710705, 2, '710705000000', '安乐区', 7107, 'an le', 'a', NULL, '安乐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710706, 2, '710706000000', '暖暖区', 7107, 'nuan nuan', 'n', NULL, '暖暖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710707, 2, '710707000000', '七堵区', 7107, 'qi du', 'q', NULL, '七堵');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710801, 2, '710801000000', '东区', 7108, 'dong qu', 'd', NULL, '东区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710802, 2, '710802000000', '北区', 7108, 'bei qu', 'b', NULL, '北区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710803, 2, '710803000000', '香山区', 7108, 'xiang shan', 'x', NULL, '香山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710901, 2, '710901000000', '东区', 7109, 'dong qu', 'd', NULL, '东区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (710902, 2, '710902000000', '西区', 7109, 'xi qu', 'x', NULL, '西区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711130, 2, '711130000000', '万里区', 7111, 'wan li', 'w', NULL, '万里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711131, 2, '711131000000', '金山区', 7111, 'jin shan', 'j', NULL, '金山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711132, 2, '711132000000', '板桥区', 7111, 'ban qiao', 'b', NULL, '板桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711133, 2, '711133000000', '汐止区', 7111, 'xi zhi', 'x', NULL, '汐止');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711134, 2, '711134000000', '深坑区', 7111, 'shen keng', 's', NULL, '深坑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711135, 2, '711135000000', '石碇区', 7111, 'shi ding', 's', NULL, '石碇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711136, 2, '711136000000', '瑞芳区', 7111, 'rui fang', 'r', NULL, '瑞芳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711137, 2, '711137000000', '平溪区', 7111, 'ping xi', 'p', NULL, '平溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711138, 2, '711138000000', '双溪区', 7111, 'shuang xi', 's', NULL, '双溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711139, 2, '711139000000', '贡寮区', 7111, 'gong liao', 'g', NULL, '贡寮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711140, 2, '711140000000', '新店区', 7111, 'xin dian', 'x', NULL, '新店');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711141, 2, '711141000000', '坪林区', 7111, 'ping lin', 'p', NULL, '坪林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711142, 2, '711142000000', '乌来区', 7111, 'wu lai', 'w', NULL, '乌来');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711143, 2, '711143000000', '永和区', 7111, 'yong he', 'y', NULL, '永和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711144, 2, '711144000000', '中和区', 7111, 'zhong he', 'z', NULL, '中和');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711145, 2, '711145000000', '土城区', 7111, 'tu cheng', 't', NULL, '土城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711146, 2, '711146000000', '三峡区', 7111, 'san xia', 's', NULL, '三峡');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711147, 2, '711147000000', '树林区', 7111, 'shu lin', 's', NULL, '树林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711148, 2, '711148000000', '莺歌区', 7111, 'ying ge', 'y', NULL, '莺歌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711149, 2, '711149000000', '三重区', 7111, 'san chong', 's', NULL, '三重');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711150, 2, '711150000000', '新庄区', 7111, 'xin zhuang', 'x', NULL, '新庄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711151, 2, '711151000000', '泰山区', 7111, 'tai shan', 't', NULL, '泰山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711152, 2, '711152000000', '林口区', 7111, 'lin kou', 'l', NULL, '林口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711153, 2, '711153000000', '芦洲区', 7111, 'lu zhou', 'l', NULL, '芦洲');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711154, 2, '711154000000', '五股区', 7111, 'wu gu', 'w', NULL, '五股');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711155, 2, '711155000000', '八里区', 7111, 'ba li', 'b', NULL, '八里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711156, 2, '711156000000', '淡水区', 7111, 'dan shui', 'd', NULL, '淡水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711157, 2, '711157000000', '三芝区', 7111, 'san zhi', 's', NULL, '三芝');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711158, 2, '711158000000', '石门区', 7111, 'shi men', 's', NULL, '石门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711214, 2, '711214000000', '宜兰市', 7112, 'yi lan shi', 'y', NULL, '宜兰市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711215, 2, '711215000000', '头城镇', 7112, 'tou cheng', 't', NULL, '头城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711216, 2, '711216000000', '礁溪乡', 7112, 'jiao xi', 'j', NULL, '礁溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711217, 2, '711217000000', '壮围乡', 7112, 'zhuang wei', 'z', NULL, '壮围');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711218, 2, '711218000000', '员山乡', 7112, 'yuan shan', 'y', NULL, '员山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711219, 2, '711219000000', '罗东镇', 7112, 'luo dong', 'l', NULL, '罗东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711220, 2, '711220000000', '三星乡', 7112, 'san xing', 's', NULL, '三星');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711221, 2, '711221000000', '大同乡', 7112, 'da tong', 'd', NULL, '大同');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711222, 2, '711222000000', '五结乡', 7112, 'wu jie', 'w', NULL, '五结');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711223, 2, '711223000000', '冬山乡', 7112, 'dong shan', 'd', NULL, '冬山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711224, 2, '711224000000', '苏澳镇', 7112, 'su ao', 's', NULL, '苏澳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711225, 2, '711225000000', '南澳乡', 7112, 'nan ao', 'n', NULL, '南澳');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711314, 2, '711314000000', '竹北市', 7113, 'zhu bei', 'z', NULL, '竹北');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711315, 2, '711315000000', '湖口乡', 7113, 'hu kou', 'h', NULL, '湖口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711316, 2, '711316000000', '新丰乡', 7113, 'xin feng', 'x', NULL, '新丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711317, 2, '711317000000', '新埔镇', 7113, 'xin bu', 'x', NULL, '新埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711318, 2, '711318000000', '关西镇', 7113, 'guan xi', 'g', NULL, '关西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711319, 2, '711319000000', '芎林乡', 7113, 'xiong lin', 'x', NULL, '芎林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711320, 2, '711320000000', '宝山乡', 7113, 'bao shan', 'b', NULL, '宝山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711321, 2, '711321000000', '竹东镇', 7113, 'zhu dong', 'z', NULL, '竹东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711322, 2, '711322000000', '五峰乡', 7113, 'wu feng', 'w', NULL, '五峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711323, 2, '711323000000', '横山乡', 7113, 'heng shan', 'h', NULL, '横山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711324, 2, '711324000000', '尖石乡', 7113, 'jian shi', 'j', NULL, '尖石');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711325, 2, '711325000000', '北埔乡', 7113, 'bei bu', 'b', NULL, '北埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711326, 2, '711326000000', '峨眉乡', 7113, 'e mei', 'e', NULL, '峨眉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711414, 2, '711414000000', '中坜区', 7114, 'zhong li', 'z', NULL, '中坜');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711415, 2, '711415000000', '平镇区', 7114, 'ping zhen', 'p', NULL, '平镇');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711416, 2, '711416000000', '龙潭区', 7114, 'long tan', 'l', NULL, '龙潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711417, 2, '711417000000', '杨梅区', 7114, 'yang mei', 'y', NULL, '杨梅');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711418, 2, '711418000000', '新屋区', 7114, 'xin wu', 'x', NULL, '新屋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711419, 2, '711419000000', '观音区', 7114, 'guan yin', 'g', NULL, '观音');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711420, 2, '711420000000', '桃园区', 7114, 'tao yuan qu', 't', NULL, '桃园区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711421, 2, '711421000000', '龟山区', 7114, 'gui shan', 'g', NULL, '龟山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711422, 2, '711422000000', '八德区', 7114, 'ba de', 'b', NULL, '八德');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711423, 2, '711423000000', '大溪区', 7114, 'da xi', 'd', NULL, '大溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711424, 2, '711424000000', '复兴区', 7114, 'fu xing', 'f', NULL, '复兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711425, 2, '711425000000', '大园区', 7114, 'da yuan', 'd', NULL, '大园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711426, 2, '711426000000', '芦竹区', 7114, 'lu zhu', 'l', NULL, '芦竹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711519, 2, '711519000000', '竹南镇', 7115, 'zhu nan', 'z', NULL, '竹南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711520, 2, '711520000000', '头份市', 7115, 'tou fen', 't', NULL, '头份');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711521, 2, '711521000000', '三湾乡', 7115, 'san wan', 's', NULL, '三湾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711522, 2, '711522000000', '南庄乡', 7115, 'nan zhuang', 'n', NULL, '南庄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711523, 2, '711523000000', '狮潭乡', 7115, 'shi tan', 's', NULL, '狮潭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711524, 2, '711524000000', '后龙镇', 7115, 'hou long', 'h', NULL, '后龙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711525, 2, '711525000000', '通霄镇', 7115, 'tong xiao', 't', NULL, '通霄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711526, 2, '711526000000', '苑里镇', 7115, 'yuan li', 'y', NULL, '苑里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711527, 2, '711527000000', '苗栗市', 7115, 'miao li shi', 'm', NULL, '苗栗市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711528, 2, '711528000000', '造桥乡', 7115, 'zao qiao', 'z', NULL, '造桥');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711529, 2, '711529000000', '头屋乡', 7115, 'tou wu', 't', NULL, '头屋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711530, 2, '711530000000', '公馆乡', 7115, 'gong guan', 'g', NULL, '公馆');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711531, 2, '711531000000', '大湖乡', 7115, 'da hu', 'd', NULL, '大湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711532, 2, '711532000000', '泰安乡', 7115, 'tai an', 't', NULL, '泰安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711533, 2, '711533000000', '铜锣乡', 7115, 'tong luo', 't', NULL, '铜锣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711534, 2, '711534000000', '三义乡', 7115, 'san yi', 's', NULL, '三义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711535, 2, '711535000000', '西湖乡', 7115, 'xi hu', 'x', NULL, '西湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711536, 2, '711536000000', '卓兰镇', 7115, 'zhuo lan', 'z', NULL, '卓兰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711727, 2, '711727000000', '彰化市', 7117, 'zhang hua shi', 'z', NULL, '彰化市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711728, 2, '711728000000', '芬园乡', 7117, 'fen yuan', 'f', NULL, '芬园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711729, 2, '711729000000', '花坛乡', 7117, 'hua tan', 'h', NULL, '花坛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711730, 2, '711730000000', '秀水乡', 7117, 'xiu shui', 'x', NULL, '秀水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711731, 2, '711731000000', '鹿港镇', 7117, 'lu gang', 'l', NULL, '鹿港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711732, 2, '711732000000', '福兴乡', 7117, 'fu xing', 'f', NULL, '福兴');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711733, 2, '711733000000', '线西乡', 7117, 'xian xi', 'x', NULL, '线西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711734, 2, '711734000000', '和美镇', 7117, 'he mei', 'h', NULL, '和美');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711735, 2, '711735000000', '伸港乡', 7117, 'shen gang', 's', NULL, '伸港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711736, 2, '711736000000', '员林市', 7117, 'yuan lin', 'y', NULL, '员林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711737, 2, '711737000000', '社头乡', 7117, 'she tou', 's', NULL, '社头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711738, 2, '711738000000', '永靖乡', 7117, 'yong jing', 'y', NULL, '永靖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711739, 2, '711739000000', '埔心乡', 7117, 'bu xin', 'b', NULL, '埔心');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711740, 2, '711740000000', '溪湖镇', 7117, 'xi hu', 'x', NULL, '溪湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711741, 2, '711741000000', '大村乡', 7117, 'da cun', 'd', NULL, '大村');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711742, 2, '711742000000', '埔盐乡', 7117, 'bu yan', 'b', NULL, '埔盐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711743, 2, '711743000000', '田中镇', 7117, 'tian zhong', 't', NULL, '田中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711744, 2, '711744000000', '北斗镇', 7117, 'bei dou', 'b', NULL, '北斗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711745, 2, '711745000000', '田尾乡', 7117, 'tian wei', 't', NULL, '田尾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711746, 2, '711746000000', '埤头乡', 7117, 'pi tou', 'p', NULL, '埤头');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711747, 2, '711747000000', '溪州乡', 7117, 'xi zhou', 'x', NULL, '溪州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711748, 2, '711748000000', '竹塘乡', 7117, 'zhu tang', 'z', NULL, '竹塘');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711749, 2, '711749000000', '二林镇', 7117, 'er lin', 'e', NULL, '二林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711750, 2, '711750000000', '大城乡', 7117, 'da cheng', 'd', NULL, '大城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711751, 2, '711751000000', '芳苑乡', 7117, 'fang yuan', 'f', NULL, '芳苑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711752, 2, '711752000000', '二水乡', 7117, 'er shui', 'e', NULL, '二水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711919, 2, '711919000000', '番路乡', 7119, 'fan lu', 'f', NULL, '番路');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711920, 2, '711920000000', '梅山乡', 7119, 'mei shan', 'm', NULL, '梅山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711921, 2, '711921000000', '竹崎乡', 7119, 'zhu qi', 'z', NULL, '竹崎');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711922, 2, '711922000000', '阿里山乡', 7119, 'a li shan', 'a', NULL, '阿里山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711923, 2, '711923000000', '中埔乡', 7119, 'zhong bu', 'z', NULL, '中埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711924, 2, '711924000000', '大埔乡', 7119, 'da bu', 'd', NULL, '大埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711925, 2, '711925000000', '水上乡', 7119, 'shui shang', 's', NULL, '水上');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711926, 2, '711926000000', '鹿草乡', 7119, 'lu cao', 'l', NULL, '鹿草');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711927, 2, '711927000000', '太保市', 7119, 'tai bao', 't', NULL, '太保');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711928, 2, '711928000000', '朴子市', 7119, 'piao zi', 'p', NULL, '朴子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711929, 2, '711929000000', '东石乡', 7119, 'dong shi', 'd', NULL, '东石');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711930, 2, '711930000000', '六脚乡', 7119, 'liu jiao', 'l', NULL, '六脚');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711931, 2, '711931000000', '新港乡', 7119, 'xin gang', 'x', NULL, '新港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711932, 2, '711932000000', '民雄乡', 7119, 'min xiong', 'm', NULL, '民雄');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711933, 2, '711933000000', '大林镇', 7119, 'da lin', 'd', NULL, '大林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711934, 2, '711934000000', '溪口乡', 7119, 'xi kou', 'x', NULL, '溪口');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711935, 2, '711935000000', '义竹乡', 7119, 'yi zhu', 'y', NULL, '义竹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (711936, 2, '711936000000', '布袋镇', 7119, 'bu dai', 'b', NULL, '布袋');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712121, 2, '712121000000', '斗南镇', 7121, 'dou nan', 'd', NULL, '斗南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712122, 2, '712122000000', '大埤乡', 7121, 'da pi', 'd', NULL, '大埤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712123, 2, '712123000000', '虎尾镇', 7121, 'hu wei', 'h', NULL, '虎尾');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712124, 2, '712124000000', '土库镇', 7121, 'tu ku', 't', NULL, '土库');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712125, 2, '712125000000', '褒忠乡', 7121, 'bao zhong', 'b', NULL, '褒忠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712126, 2, '712126000000', '东势乡', 7121, 'dong shi', 'd', NULL, '东势');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712127, 2, '712127000000', '台西乡', 7121, 'tai xi', 't', NULL, '台西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712128, 2, '712128000000', '仑背乡', 7121, 'lun bei', 'l', NULL, '仑背');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712129, 2, '712129000000', '麦寮乡', 7121, 'mai liao', 'm', NULL, '麦寮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712130, 2, '712130000000', '斗六市', 7121, 'dou liu', 'd', NULL, '斗六');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712131, 2, '712131000000', '林内乡', 7121, 'lin nei', 'l', NULL, '林内');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712132, 2, '712132000000', '古坑乡', 7121, 'gu keng', 'g', NULL, '古坑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712133, 2, '712133000000', '莿桐乡', 7121, 'ci tong', 'c', NULL, '莿桐');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712134, 2, '712134000000', '西螺镇', 7121, 'xi luo', 'x', NULL, '西螺');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712135, 2, '712135000000', '二仑乡', 7121, 'er lun', 'e', NULL, '二仑');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712136, 2, '712136000000', '北港镇', 7121, 'bei gang', 'b', NULL, '北港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712137, 2, '712137000000', '水林乡', 7121, 'shui lin', 's', NULL, '水林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712138, 2, '712138000000', '口湖乡', 7121, 'kou hu', 'k', NULL, '口湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712139, 2, '712139000000', '四湖乡', 7121, 'si hu', 's', NULL, '四湖');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712140, 2, '712140000000', '元长乡', 7121, 'yuan chang', 'y', NULL, '元长');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712434, 2, '712434000000', '屏东市', 7124, 'ping dong shi', 'p', NULL, '屏东市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712435, 2, '712435000000', '三地门乡', 7124, 'san di men', 's', NULL, '三地门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712436, 2, '712436000000', '雾台乡', 7124, 'wu tai', 'w', NULL, '雾台');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712437, 2, '712437000000', '玛家乡', 7124, 'ma jia', 'm', NULL, '玛家');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712438, 2, '712438000000', '九如乡', 7124, 'jiu ru', 'j', NULL, '九如');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712439, 2, '712439000000', '里港乡', 7124, 'li gang', 'l', NULL, '里港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712440, 2, '712440000000', '高树乡', 7124, 'gao shu', 'g', NULL, '高树');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712441, 2, '712441000000', '盐埔乡', 7124, 'yan bu', 'y', NULL, '盐埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712442, 2, '712442000000', '长治乡', 7124, 'chang zhi', 'c', NULL, '长治');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712443, 2, '712443000000', '麟洛乡', 7124, 'lin luo', 'l', NULL, '麟洛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712444, 2, '712444000000', '竹田乡', 7124, 'zhu tian', 'z', NULL, '竹田');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712445, 2, '712445000000', '内埔乡', 7124, 'nei bu', 'n', NULL, '内埔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712446, 2, '712446000000', '万丹乡', 7124, 'wan dan', 'w', NULL, '万丹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712447, 2, '712447000000', '潮州镇', 7124, 'chao zhou', 'c', NULL, '潮州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712448, 2, '712448000000', '泰武乡', 7124, 'tai wu', 't', NULL, '泰武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712449, 2, '712449000000', '来义乡', 7124, 'lai yi', 'l', NULL, '来义');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712450, 2, '712450000000', '万峦乡', 7124, 'wan luan', 'w', NULL, '万峦');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712451, 2, '712451000000', '崁顶乡', 7124, 'kan ding', 'k', NULL, '崁顶');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712452, 2, '712452000000', '新埤乡', 7124, 'xin pi', 'x', NULL, '新埤');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712453, 2, '712453000000', '南州乡', 7124, 'nan zhou', 'n', NULL, '南州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712454, 2, '712454000000', '林边乡', 7124, 'lin bian', 'l', NULL, '林边');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712455, 2, '712455000000', '东港镇', 7124, 'dong gang', 'd', NULL, '东港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712456, 2, '712456000000', '琉球乡', 7124, 'liu qiu', 'l', NULL, '琉球');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712457, 2, '712457000000', '佳冬乡', 7124, 'jia dong', 'j', NULL, '佳冬');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712458, 2, '712458000000', '新园乡', 7124, 'xin yuan', 'x', NULL, '新园');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712459, 2, '712459000000', '枋寮乡', 7124, 'fang liao', 'f', NULL, '枋寮');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712460, 2, '712460000000', '枋山乡', 7124, 'fang shan', 'f', NULL, '枋山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712461, 2, '712461000000', '春日乡', 7124, 'chun ri', 'c', NULL, '春日');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712462, 2, '712462000000', '狮子乡', 7124, 'shi zi', 's', NULL, '狮子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712463, 2, '712463000000', '车城乡', 7124, 'che cheng', 'c', NULL, '车城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712464, 2, '712464000000', '牡丹乡', 7124, 'mu dan', 'm', NULL, '牡丹');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712465, 2, '712465000000', '恒春镇', 7124, 'heng chun', 'h', NULL, '恒春');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712466, 2, '712466000000', '满州乡', 7124, 'man zhou', 'm', NULL, '满州');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712517, 2, '712517000000', '台东市', 7125, 'tai dong shi', 't', NULL, '台东市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712518, 2, '712518000000', '绿岛乡', 7125, 'lv dao', 'l', NULL, '绿岛');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712519, 2, '712519000000', '兰屿乡', 7125, 'lan yu', 'l', NULL, '兰屿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712520, 2, '712520000000', '延平乡', 7125, 'yan ping', 'y', NULL, '延平');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712521, 2, '712521000000', '卑南乡', 7125, 'bei nan', 'b', NULL, '卑南');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712522, 2, '712522000000', '鹿野乡', 7125, 'lu ye', 'l', NULL, '鹿野');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712523, 2, '712523000000', '关山镇', 7125, 'guan shan', 'g', NULL, '关山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712524, 2, '712524000000', '海端乡', 7125, 'hai duan', 'h', NULL, '海端');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712525, 2, '712525000000', '池上乡', 7125, 'chi shang', 'c', NULL, '池上');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712526, 2, '712526000000', '东河乡', 7125, 'dong he', 'd', NULL, '东河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712527, 2, '712527000000', '成功镇', 7125, 'cheng gong', 'c', NULL, '成功');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712528, 2, '712528000000', '长滨乡', 7125, 'chang bin', 'c', NULL, '长滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712529, 2, '712529000000', '金峰乡', 7125, 'jin feng', 'j', NULL, '金峰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712530, 2, '712530000000', '大武乡', 7125, 'da wu', 'd', NULL, '大武');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712531, 2, '712531000000', '达仁乡', 7125, 'da ren', 'd', NULL, '达仁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712532, 2, '712532000000', '太麻里乡', 7125, 'tai ma li', 't', NULL, '太麻里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712615, 2, '712615000000', '花莲市', 7126, 'hua lian shi', 'h', NULL, '花莲市');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712616, 2, '712616000000', '新城乡', 7126, 'xin cheng', 'x', NULL, '新城');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712618, 2, '712618000000', '秀林乡', 7126, 'xiu lin', 'x', NULL, '秀林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712619, 2, '712619000000', '吉安乡', 7126, 'ji an', 'j', NULL, '吉安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712620, 2, '712620000000', '寿丰乡', 7126, 'shou feng', 's', NULL, '寿丰');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712621, 2, '712621000000', '凤林镇', 7126, 'feng lin', 'f', NULL, '凤林');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712622, 2, '712622000000', '光复乡', 7126, 'guang fu', 'g', NULL, '光复');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712623, 2, '712623000000', '丰滨乡', 7126, 'feng bin', 'f', NULL, '丰滨');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712624, 2, '712624000000', '瑞穗乡', 7126, 'rui sui', 'r', NULL, '瑞穗');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712625, 2, '712625000000', '万荣乡', 7126, 'wan rong', 'w', NULL, '万荣');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712626, 2, '712626000000', '玉里镇', 7126, 'yu li', 'y', NULL, '玉里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712627, 2, '712627000000', '卓溪乡', 7126, 'zhuo xi', 'z', NULL, '卓溪');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712628, 2, '712628000000', '富里乡', 7126, 'fu li', 'f', NULL, '富里');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712707, 2, '712707000000', '马公市', 7127, 'ma gong', 'm', NULL, '马公');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712708, 2, '712708000000', '西屿乡', 7127, 'xi yu', 'x', NULL, '西屿');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712709, 2, '712709000000', '望安乡', 7127, 'wang an', 'w', NULL, '望安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712710, 2, '712710000000', '七美乡', 7127, 'qi mei', 'q', NULL, '七美');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712711, 2, '712711000000', '白沙乡', 7127, 'bai sha', 'b', NULL, '白沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (712712, 2, '712712000000', '湖西乡', 7127, 'hu xi', 'h', NULL, '湖西');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (810000, 2, '810000000000', '香港特别行政区', 8100, 'xiang gang', 'x', NULL, '香港');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (820000, 2, '820000000000', '澳门特别行政区', 8200, 'ao men', 'a', NULL, '澳门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (910000, 2, '0', '国外', 9100, 'guo wai', 'g', NULL, '国外');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (419001000, 2, '419001000000', '济源市', 419001, 'ji yuan', 'j', NULL, '济源');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429004000, 2, '429004000000', '仙桃市', 429004, 'xian tao', 'x', NULL, '仙桃');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429005000, 2, '429005000000', '潜江市', 429005, 'qian jiang', 'q', NULL, '潜江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429006000, 2, '429006000000', '天门市', 429006, 'tian men', 't', NULL, '天门');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (429021000, 2, '429021000000', '神农架林区', 429021, 'shen nong jia lin qu', 's', NULL, '神农架林区');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469001000, 2, '469001000000', '五指山市', 469001, 'wu zhi shan', 'w', NULL, '五指山');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469002000, 2, '469002000000', '琼海市', 469002, 'qiong hai', 'q', NULL, '琼海');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469005000, 2, '469005000000', '文昌市', 469005, 'wen chang', 'w', NULL, '文昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469006000, 2, '469006000000', '万宁市', 469006, 'wan ning', 'w', NULL, '万宁');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469007000, 2, '469007000000', '东方市', 469007, 'dong fang', 'd', NULL, '东方');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469021000, 2, '469021000000', '定安县', 469021, 'ding an', 'd', NULL, '定安');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469022000, 2, '469022000000', '屯昌县', 469022, 'tun chang', 't', NULL, '屯昌');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469023000, 2, '469023000000', '澄迈县', 469023, 'cheng mai', 'c', NULL, '澄迈');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469024000, 2, '469024000000', '临高县', 469024, 'lin gao', 'l', NULL, '临高');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469025000, 2, '469025000000', '白沙黎族自治县', 469025, 'bai sha', 'b', NULL, '白沙');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469026000, 2, '469026000000', '昌江黎族自治县', 469026, 'chang jiang', 'c', NULL, '昌江');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469027000, 2, '469027000000', '乐东黎族自治县', 469027, 'le dong', 'l', NULL, '乐东');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469028000, 2, '469028000000', '陵水黎族自治县', 469028, 'ling shui', 'l', NULL, '陵水');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469029000, 2, '469029000000', '保亭黎族苗族自治县', 469029, 'bao ting', 'b', NULL, '保亭');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (469030000, 2, '469030000000', '琼中黎族苗族自治县', 469030, 'qiong zhong', 'q', NULL, '琼中');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659001000, 2, '659001000000', '石河子市', 659001, 'shi he zi', 's', NULL, '石河子');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659002000, 2, '659002000000', '阿拉尔市', 659002, 'a la er', 'a', NULL, '阿拉尔');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659003000, 2, '659003000000', '图木舒克市', 659003, 'tu mu shu ke', 't', NULL, '图木舒克');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659004000, 2, '659004000000', '五家渠市', 659004, 'wu jia qu', 'w', NULL, '五家渠');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659005000, 2, '659005000000', '北屯市', 659005, 'bei tun', 'b', NULL, '北屯');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659006000, 2, '659006000000', '铁门关市', 659006, 'tie men guan', 't', NULL, '铁门关');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659007000, 2, '659007000000', '双河市', 659007, 'shuang he', 's', NULL, '双河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659008000, 2, '659008000000', '可克达拉市', 659008, 'ke ke da la', 'k', NULL, '可克达拉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659009000, 2, '659009000000', '昆玉市', 659009, 'kun yu', 'k', NULL, '昆玉');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659010000, 2, '659010000000', '胡杨河市', 659010, 'hu yang he', 'h', NULL, '胡杨河');
INSERT INTO `provinces` (`id`, `type`, `ext_id`, `ext_name`, `parent_id`, `pinyin`, `pinyin_prefix`, `remark`, `name`) VALUES (659011000, 2, '659011000000', '新星市', 659011, 'xin xing', 'x', NULL, '新星');
COMMIT;

-- ----------------------------
-- Table structure for sys_config
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config` (
  `config_id` int(5) NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数名称',
  `config_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键名',
  `config_value` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '参数键值',
  `config_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='参数配置表';

-- ----------------------------
-- Records of sys_config
-- ----------------------------
BEGIN;
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1, '主框架页-默认皮肤样式名称', 'sys.index.skinName', 'skin-blue', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '蓝色 skin-blue、绿色 skin-green、紫色 skin-purple、红色 skin-red、黄色 skin-yellow');
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2, '用户管理-账号初始密码', 'sys.user.initPassword', '123456', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '初始化密码 123456');
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3, '主框架页-侧边栏主题', 'sys.index.sideTheme', 'theme-dark', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '深色主题theme-dark，浅色主题theme-light');
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (4, '账号自助-验证码开关', 'sys.account.captchaEnabled', 'true', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '是否开启验证码功能（true开启，false关闭）');
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (5, '账号自助-是否开启用户注册功能', 'sys.account.registerUser', 'true', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '是否开启注册用户功能（true开启，false关闭）');
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (6, '用户登录-黑名单列表', 'sys.login.blackIPList', '', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '设置登录IP黑名单限制，多个匹配项以;分隔，支持匹配（*通配、网段）');
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (7, '用户管理-初始密码修改策略', 'sys.account.initPasswordModify', '1', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '0：初始密码修改策略关闭，没有任何提示，1：提醒用户，如果未修改初始密码，则在登录时就会提醒修改密码对话框');
INSERT INTO `sys_config` (`config_id`, `config_name`, `config_key`, `config_value`, `config_type`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (8, '用户管理-账号密码更新周期', 'sys.account.passwordValidateDays', '0', 'Y', 'admin', '2025-09-15 09:59:51', '', NULL, '密码更新周期（填写数字，数据初始化值为0不限制，若修改必须为大于0小于365的正整数），如果超过这个周期登录系统时，则在登录时就会提醒修改密码对话框');
COMMIT;

-- ----------------------------
-- Table structure for sys_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept` (
  `dept_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父部门id',
  `ancestors` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '祖级列表',
  `dept_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `order_num` int(4) DEFAULT '0' COMMENT '显示顺序',
  `leader` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '负责人',
  `phone` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '联系电话',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '邮箱',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='部门表';

-- ----------------------------
-- Records of sys_dept
-- ----------------------------
BEGIN;
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (100, 0, '0', '校园修车铺', 0, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (101, 100, '0,100', '深圳总公司', 1, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (102, 100, '0,100', '长沙分公司', 2, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (103, 101, '0,100,101', '研发部门', 1, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (104, 101, '0,100,101', '市场部门', 2, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (105, 101, '0,100,101', '测试部门', 3, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (106, 101, '0,100,101', '财务部门', 4, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (107, 101, '0,100,101', '运维部门', 5, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (108, 102, '0,100,102', '市场部门', 1, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
INSERT INTO `sys_dept` (`dept_id`, `parent_id`, `ancestors`, `dept_name`, `order_num`, `leader`, `phone`, `email`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`) VALUES (109, 102, '0,100,102', '财务部门', 2, '管理员', '15888888888', 'demo@example.com', '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL);
COMMIT;

-- ----------------------------
-- Table structure for sys_dict_data
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data` (
  `dict_code` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` int(4) DEFAULT '0' COMMENT '字典排序',
  `dict_label` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典标签',
  `dict_value` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典键值',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `css_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '样式属性（其他样式扩展）',
  `list_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '表格回显样式',
  `is_default` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`)
) ENGINE=InnoDB AUTO_INCREMENT=107 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典数据表';

-- ----------------------------
-- Records of sys_dict_data
-- ----------------------------
BEGIN;
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1, 1, '男', '0', 'sys_user_sex', '', '', 'Y', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '性别男');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2, 2, '女', '1', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '性别女');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3, 3, '未知', '2', 'sys_user_sex', '', '', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '性别未知');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (4, 1, '显示', '0', 'sys_show_hide', '', 'primary', 'Y', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '显示菜单');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (5, 2, '隐藏', '1', 'sys_show_hide', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '隐藏菜单');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (6, 1, '正常', '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (7, 2, '停用', '1', 'sys_normal_disable', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (8, 1, '正常', '0', 'sys_job_status', '', 'primary', 'Y', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (9, 2, '暂停', '1', 'sys_job_status', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (10, 1, '默认', 'DEFAULT', 'sys_job_group', '', '', 'Y', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '默认分组');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (11, 2, '系统', 'SYSTEM', 'sys_job_group', '', '', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '系统分组');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (12, 1, '是', 'Y', 'sys_yes_no', '', 'primary', 'Y', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '系统默认是');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (13, 2, '否', 'N', 'sys_yes_no', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '系统默认否');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (14, 1, '通知', '1', 'sys_notice_type', '', 'warning', 'Y', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '通知');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (15, 2, '公告', '2', 'sys_notice_type', '', 'success', 'N', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '公告');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (16, 1, '正常', '0', 'sys_notice_status', '', 'primary', 'Y', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (17, 2, '关闭', '1', 'sys_notice_status', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '关闭状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (18, 99, '其他', '0', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '其他操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (19, 1, '新增', '1', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '新增操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (20, 2, '修改', '2', 'sys_oper_type', '', 'info', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '修改操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (21, 3, '删除', '3', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '删除操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (22, 4, '授权', '4', 'sys_oper_type', '', 'primary', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '授权操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (23, 5, '导出', '5', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '导出操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (24, 6, '导入', '6', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '导入操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (25, 7, '强退', '7', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '强退操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (26, 8, '生成代码', '8', 'sys_oper_type', '', 'warning', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '生成操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (27, 9, '清空数据', '9', 'sys_oper_type', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '清空操作');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (28, 1, '成功', '0', 'sys_common_status', '', 'primary', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (29, 2, '失败', '1', 'sys_common_status', '', 'danger', 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '停用状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (100, 1, '华南（广东、广西、海南、香港、澳门）', '1', 'sys_common_area', NULL, NULL, 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (101, 2, '华北（河北、山西、内蒙古、北京、天津）', '2', 'sys_common_area', NULL, NULL, 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (102, 3, '华东（山东、江苏、浙江、安徽、江西、福建、台湾、上海）', '3', 'sys_common_area', NULL, NULL, 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (103, 4, '华中（湖南、湖北、河南）', '4', 'sys_common_area', NULL, NULL, 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (104, 5, '东北（辽宁、吉林、黑龙江）', '5', 'sys_common_area', NULL, NULL, 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (105, 6, '西北（甘肃、陕西、宁夏、青海、新疆）', '6', 'sys_common_area', NULL, NULL, 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
INSERT INTO `sys_dict_data` (`dict_code`, `dict_sort`, `dict_label`, `dict_value`, `dict_type`, `css_class`, `list_class`, `is_default`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (106, 7, '西南（四川、重庆、贵州、云南、西藏）', '7', 'sys_common_area', NULL, NULL, 'N', '0', 'admin', '2025-09-15 09:59:51', '', NULL, '正常状态');
COMMIT;

-- ----------------------------
-- Table structure for sys_dict_type
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type` (
  `dict_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典名称',
  `dict_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '字典类型',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`),
  UNIQUE KEY `dict_type` (`dict_type`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='字典类型表';

-- ----------------------------
-- Records of sys_dict_type
-- ----------------------------
BEGIN;
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1, '用户性别', 'sys_user_sex', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '用户性别列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2, '菜单状态', 'sys_show_hide', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '菜单状态列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3, '系统开关', 'sys_normal_disable', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '系统开关列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (4, '任务状态', 'sys_job_status', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '任务状态列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (5, '任务分组', 'sys_job_group', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '任务分组列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (6, '系统是否', 'sys_yes_no', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '系统是否列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (7, '通知类型', 'sys_notice_type', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '通知类型列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (8, '通知状态', 'sys_notice_status', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '通知状态列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (9, '操作类型', 'sys_oper_type', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '操作类型列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (10, '系统状态', 'sys_common_status', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '登录状态列表');
INSERT INTO `sys_dict_type` (`dict_id`, `dict_name`, `dict_type`, `status`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (100, '所属区域', 'sys_common_area', '0', 'admin', '2025-09-15 09:59:50', '', NULL, '区域');
COMMIT;

-- ----------------------------
-- Table structure for sys_job
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job` (
  `job_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `cron_expression` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '3' COMMENT '计划执行错误策略（1立即执行 2执行一次 3放弃执行）',
  `concurrent` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度表';

-- ----------------------------
-- Records of sys_job
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_job_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log` (
  `job_log_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务名称',
  `job_group` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '任务组名',
  `invoke_target` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '调用目标字符串',
  `job_message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '日志信息',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '异常信息',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='定时任务调度日志表';

-- ----------------------------
-- Records of sys_job_log
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_logininfor
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor` (
  `info_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户账号',
  `ipaddr` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录IP地址',
  `login_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '登录地点',
  `browser` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '浏览器类型',
  `os` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作系统',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '提示消息',
  `login_time` datetime DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`) USING BTREE,
  KEY `idx_sys_logininfor_s` (`status`) USING BTREE,
  KEY `idx_sys_logininfor_lt` (`login_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=455 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='系统访问记录';

-- ----------------------------
-- Records of sys_logininfor
-- ----------------------------

-- ----------------------------
-- Table structure for sys_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
  `menu_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '菜单名称',
  `parent_id` bigint(20) DEFAULT '0' COMMENT '父菜单ID',
  `order_num` int(4) DEFAULT '0' COMMENT '显示顺序',
  `path` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由地址',
  `component` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '组件路径',
  `query` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '路由参数',
  `route_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '路由名称',
  `is_frame` int(1) DEFAULT '1' COMMENT '是否为外链（0是 1否）',
  `is_cache` int(1) DEFAULT '0' COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '权限标识',
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '#' COMMENT '菜单图标',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3010 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='菜单权限表';

-- ----------------------------
-- Records of sys_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1, '系统管理', 0, 100, 'system', NULL, '', '', 1, 0, 'M', '0', '0', '', 'system', 'admin', '2025-09-15 09:59:46', 'admin', '2026-06-11 09:27:17', '系统管理目录');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2, '系统监控', 0, 102, 'monitor', NULL, '', '', 1, 0, 'M', '0', '0', '', 'monitor', 'admin', '2025-09-15 09:59:46', 'admin', '2026-06-11 09:27:41', '系统监控目录');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3, '系统工具', 0, 101, 'tool', NULL, '', '', 1, 0, 'M', '0', '0', '', 'tool', 'admin', '2025-09-15 09:59:46', 'admin', '2026-06-11 09:27:29', '系统工具目录');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (100, '用户管理', 1, 1, 'user', 'system/user/index', '', '', 1, 0, 'C', '0', '0', 'system:user:list', 'user', 'admin', '2025-09-15 09:59:46', '', NULL, '用户管理菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (101, '角色管理', 1, 2, 'role', 'system/role/index', '', '', 1, 0, 'C', '0', '0', 'system:role:list', 'peoples', 'admin', '2025-09-15 09:59:46', '', NULL, '角色管理菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (102, '菜单管理', 1, 3, 'menu', 'system/menu/index', '', '', 1, 0, 'C', '0', '0', 'system:menu:list', 'tree-table', 'admin', '2025-09-15 09:59:46', '', NULL, '菜单管理菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (103, '部门管理', 1, 4, 'dept', 'system/dept/index', '', '', 1, 0, 'C', '0', '0', 'system:dept:list', 'tree', 'admin', '2025-09-15 09:59:46', '', NULL, '部门管理菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (104, '岗位管理', 1, 5, 'post', 'system/post/index', '', '', 1, 0, 'C', '0', '0', 'system:post:list', 'post', 'admin', '2025-09-15 09:59:46', '', NULL, '岗位管理菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (105, '字典管理', 1, 6, 'dict', 'system/dict/index', '', '', 1, 0, 'C', '0', '0', 'system:dict:list', 'dict', 'admin', '2025-09-15 09:59:46', '', NULL, '字典管理菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (106, '参数设置', 1, 7, 'config', 'system/config/index', '', '', 1, 0, 'C', '0', '0', 'system:config:list', 'edit', 'admin', '2025-09-15 09:59:46', '', NULL, '参数设置菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (107, '通知公告', 1, 8, 'notice', 'system/notice/index', '', '', 1, 0, 'C', '0', '0', 'system:notice:list', 'message', 'admin', '2025-09-15 09:59:46', '', NULL, '通知公告菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (108, '日志管理', 1, 9, 'log', '', '', '', 1, 0, 'M', '0', '0', '', 'log', 'admin', '2025-09-15 09:59:46', '', NULL, '日志管理菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (109, '在线用户', 2, 1, 'online', 'monitor/online/index', '', '', 1, 0, 'C', '0', '0', 'monitor:online:list', 'online', 'admin', '2025-09-15 09:59:46', '', NULL, '在线用户菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (110, '定时任务', 2, 2, 'job', 'monitor/job/index', '', '', 1, 0, 'C', '0', '0', 'monitor:job:list', 'job', 'admin', '2025-09-15 09:59:46', '', NULL, '定时任务菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (111, '数据监控', 2, 3, 'druid', 'monitor/druid/index', '', '', 1, 0, 'C', '0', '0', 'monitor:druid:list', 'druid', 'admin', '2025-09-15 09:59:46', '', NULL, '数据监控菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (112, '服务监控', 2, 4, 'server', 'monitor/server/index', '', '', 1, 0, 'C', '0', '0', 'monitor:server:list', 'server', 'admin', '2025-09-15 09:59:47', '', NULL, '服务监控菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (113, '缓存监控', 2, 5, 'cache', 'monitor/cache/index', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis', 'admin', '2025-09-15 09:59:47', '', NULL, '缓存监控菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (114, '缓存列表', 2, 6, 'cacheList', 'monitor/cache/list', '', '', 1, 0, 'C', '0', '0', 'monitor:cache:list', 'redis-list', 'admin', '2025-09-15 09:59:47', '', NULL, '缓存列表菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (115, '表单构建', 3, 1, 'build', 'tool/build/index', '', '', 1, 0, 'C', '0', '0', 'tool:build:list', 'build', 'admin', '2025-09-15 09:59:47', '', NULL, '表单构建菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (116, '代码生成', 3, 2, 'gen', 'tool/gen/index', '', '', 1, 0, 'C', '0', '0', 'tool:gen:list', 'code', 'admin', '2025-09-15 09:59:47', '', NULL, '代码生成菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (117, '系统接口', 3, 3, 'swagger', 'tool/swagger/index', '', '', 1, 0, 'C', '0', '0', 'tool:swagger:list', 'swagger', 'admin', '2025-09-15 09:59:47', '', NULL, '系统接口菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (500, '操作日志', 108, 1, 'operlog', 'monitor/operlog/index', '', '', 1, 0, 'C', '0', '0', 'monitor:operlog:list', 'form', 'admin', '2025-09-15 09:59:47', '', NULL, '操作日志菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (501, '登录日志', 108, 2, 'logininfor', 'monitor/logininfor/index', '', '', 1, 0, 'C', '0', '0', 'monitor:logininfor:list', 'logininfor', 'admin', '2025-09-15 09:59:47', '', NULL, '登录日志菜单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1000, '用户查询', 100, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1001, '用户新增', 100, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1002, '用户修改', 100, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1003, '用户删除', 100, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1004, '用户导出', 100, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:export', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1005, '用户导入', 100, 6, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:import', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1006, '重置密码', 100, 7, '', '', '', '', 1, 0, 'F', '0', '0', 'system:user:resetPwd', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1007, '角色查询', 101, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1008, '角色新增', 101, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1009, '角色修改', 101, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1010, '角色删除', 101, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1011, '角色导出', 101, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:role:export', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1012, '菜单查询', 102, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1013, '菜单新增', 102, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1014, '菜单修改', 102, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1015, '菜单删除', 102, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:menu:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1016, '部门查询', 103, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1017, '部门新增', 103, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1018, '部门修改', 103, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1019, '部门删除', 103, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:dept:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1020, '岗位查询', 104, 1, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1021, '岗位新增', 104, 2, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1022, '岗位修改', 104, 3, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1023, '岗位删除', 104, 4, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1024, '岗位导出', 104, 5, '', '', '', '', 1, 0, 'F', '0', '0', 'system:post:export', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1025, '字典查询', 105, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1026, '字典新增', 105, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1027, '字典修改', 105, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1028, '字典删除', 105, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1029, '字典导出', 105, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:dict:export', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1030, '参数查询', 106, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1031, '参数新增', 106, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1032, '参数修改', 106, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1033, '参数删除', 106, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1034, '参数导出', 106, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:config:export', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1035, '公告查询', 107, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1036, '公告新增', 107, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:add', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1037, '公告修改', 107, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:edit', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1038, '公告删除', 107, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'system:notice:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1039, '操作查询', 500, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1040, '操作删除', 500, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1041, '日志导出', 500, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:operlog:export', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1042, '登录查询', 501, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1043, '登录删除', 501, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:remove', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1044, '日志导出', 501, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:export', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1045, '账户解锁', 501, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:logininfor:unlock', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1046, '在线查询', 109, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:query', '#', 'admin', '2025-09-15 09:59:47', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1047, '批量强退', 109, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:batchLogout', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1048, '单条强退', 109, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:online:forceLogout', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1049, '任务查询', 110, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:query', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1050, '任务新增', 110, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:add', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1051, '任务修改', 110, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:edit', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1052, '任务删除', 110, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:remove', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1053, '状态修改', 110, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:changeStatus', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1054, '任务导出', 110, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'monitor:job:export', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1055, '生成查询', 116, 1, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:query', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1056, '生成修改', 116, 2, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:edit', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1057, '生成删除', 116, 3, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:remove', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1058, '导入代码', 116, 4, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:import', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1059, '预览代码', 116, 5, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:preview', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1060, '生成代码', 116, 6, '#', '', '', '', 1, 0, 'F', '0', '0', 'tool:gen:code', '#', 'admin', '2025-09-15 09:59:48', '', NULL, '');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3001, '工作台', 0, 1, 'repairWorkbench', 'repair_shop/workbench/index', '', 'RepairWorkbench', 1, 0, 'C', '0', '0', 'repair:workbench:list', 'dashboard', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-工作台');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3002, '用户管理', 0, 2, 'repairUser', 'repair_shop/user/index', '', 'RepairUser', 1, 0, 'C', '0', '0', 'repair:user:list', 'team', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-用户管理');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3003, '维修人员管理', 0, 3, 'repairer', 'repair_shop/repairer/index', '', 'RepairRepairer', 1, 0, 'C', '0', '0', 'repair:repairer:list', 'tool', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-维修人员');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3004, '维修点管理', 0, 4, 'station', 'repair_shop/station/index', '', 'RepairStation', 1, 0, 'C', '0', '0', 'repair:station:list', 'environment', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-维修点');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3005, '工单管理', 0, 5, 'repairOrder', 'repair_shop/order/index', '', 'RepairOrder', 1, 0, 'C', '0', '0', 'repair:order:list', 'file-text', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-工单');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3006, '价格与配件管理', 0, 6, 'repairPrice', 'repair_shop/price/index', '', 'RepairPrice', 1, 0, 'C', '0', '0', 'repair:price:list', 'dollar', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-价格配件');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3007, '收益明细', 0, 7, 'repairRevenue', 'repair_shop/revenue/index', '', 'RepairRevenue', 1, 0, 'C', '0', '0', 'repair:revenue:list', 'money-collect', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-收益');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3008, '公告管理', 0, 8, 'repairNotice', 'repair_shop/notice/index', '', 'RepairNotice', 1, 0, 'C', '0', '0', 'repair:notice:list', 'notification', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-公告');
INSERT INTO `sys_menu` (`menu_id`, `menu_name`, `parent_id`, `order_num`, `path`, `component`, `query`, `route_name`, `is_frame`, `is_cache`, `menu_type`, `visible`, `status`, `perms`, `icon`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3009, '评价与反馈', 0, 9, 'repairFeedback', 'repair_shop/feedback/index', '', 'RepairFeedback', 1, 0, 'C', '0', '0', 'repair:feedback:list', 'star', 'admin', '2026-08-17 19:18:49', '', NULL, '修车铺-评价反馈');
COMMIT;

-- ----------------------------
-- Table structure for sys_notice
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice` (
  `notice_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告标题',
  `notice_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '公告类型（1通知 2公告 3隐私政策 4注册协议）',
  `notice_content` longblob COMMENT '公告内容',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='通知公告表';

-- ----------------------------
-- Records of sys_notice
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_oper_log
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log` (
  `oper_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '模块标题',
  `business_type` int(2) DEFAULT '0' COMMENT '业务类型（0其它 1新增 2修改 3删除）',
  `method` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '方法名称',
  `request_method` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求方式',
  `operator_type` int(1) DEFAULT '0' COMMENT '操作类别（0其它 1后台用户 2手机端用户）',
  `oper_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作人员',
  `dept_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '部门名称',
  `oper_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求URL',
  `oper_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '主机地址',
  `oper_location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '操作地点',
  `oper_param` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '请求参数',
  `json_result` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '返回参数',
  `status` int(1) DEFAULT '0' COMMENT '操作状态（0正常 1异常）',
  `error_msg` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '错误消息',
  `oper_time` datetime DEFAULT NULL COMMENT '操作时间',
  `cost_time` bigint(20) DEFAULT '0' COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`) USING BTREE,
  KEY `idx_sys_oper_log_bt` (`business_type`) USING BTREE,
  KEY `idx_sys_oper_log_s` (`status`) USING BTREE,
  KEY `idx_sys_oper_log_ot` (`oper_time`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6787 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='操作日志记录';

-- ----------------------------
-- Records of sys_oper_log
-- ----------------------------

-- ----------------------------
-- Table structure for sys_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post` (
  `post_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位编码',
  `post_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '岗位名称',
  `post_sort` int(4) NOT NULL COMMENT '显示顺序',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='岗位信息表';

-- ----------------------------
-- Records of sys_post
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `role_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色名称',
  `role_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色权限字符串',
  `role_sort` int(4) NOT NULL COMMENT '显示顺序',
  `data_scope` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '1' COMMENT '数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
  `menu_check_strictly` tinyint(1) DEFAULT '1' COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` tinyint(1) DEFAULT '1' COMMENT '部门树选择项是否关联显示',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色信息表';

-- ----------------------------
-- Records of sys_role
-- ----------------------------
BEGIN;
INSERT INTO `sys_role` (`role_id`, `role_name`, `role_key`, `role_sort`, `data_scope`, `menu_check_strictly`, `dept_check_strictly`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1, '超级管理员', 'admin', 1, '1', 1, 1, '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL, '超级管理员');
INSERT INTO `sys_role` (`role_id`, `role_name`, `role_key`, `role_sort`, `data_scope`, `menu_check_strictly`, `dept_check_strictly`, `status`, `del_flag`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2, '普通角色', 'common', 2, '2', 1, 1, '0', '0', 'admin', '2025-09-15 09:59:46', '', NULL, '普通角色');
COMMIT;

-- ----------------------------
-- Table structure for sys_role_dept
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept` (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `dept_id` bigint(20) NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和部门关联表';

-- ----------------------------
-- Records of sys_role_dept
-- ----------------------------
BEGIN;
INSERT INTO `sys_role_dept` (`role_id`, `dept_id`) VALUES (2, 100);
INSERT INTO `sys_role_dept` (`role_id`, `dept_id`) VALUES (2, 101);
INSERT INTO `sys_role_dept` (`role_id`, `dept_id`) VALUES (2, 105);
COMMIT;

-- ----------------------------
-- Table structure for sys_role_menu
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  `menu_id` bigint(20) NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='角色和菜单关联表';

-- ----------------------------
-- Records of sys_role_menu
-- ----------------------------
BEGIN;
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 100);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 101);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 102);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 103);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 104);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 105);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 106);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 107);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 108);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 109);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 110);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 111);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 112);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 113);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 114);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 115);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 116);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 117);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 500);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 501);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1000);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1001);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1002);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1003);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1004);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1005);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1006);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1007);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1008);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1009);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1010);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1011);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1012);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1013);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1014);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1015);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1016);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1017);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1018);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1019);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1020);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1021);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1022);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1023);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1024);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1025);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1026);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1027);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1028);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1029);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1030);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1031);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1032);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1033);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1034);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1035);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1036);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1037);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1038);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1039);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1040);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1041);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1042);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1043);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1044);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1045);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1046);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1047);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1048);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1049);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1050);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1051);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1052);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1053);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1054);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1055);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1056);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1057);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1058);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1059);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 1060);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2000);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2001);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2002);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2003);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2004);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 2005);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3001);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3002);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3003);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3004);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3005);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3006);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3007);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3008);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (1, 3009);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 2);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 3);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 4);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 100);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 101);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 102);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 103);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 104);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 105);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 106);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 107);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 108);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 109);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 110);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 111);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 112);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 113);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 114);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 115);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 116);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 117);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 500);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 501);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1000);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1001);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1002);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1003);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1004);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1005);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1006);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1007);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1008);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1009);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1010);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1011);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1012);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1013);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1014);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1015);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1016);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1017);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1018);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1019);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1020);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1021);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1022);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1023);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1024);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1025);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1026);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1027);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1028);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1029);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1030);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1031);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1032);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1033);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1034);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1035);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1036);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1037);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1038);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1039);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1040);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1041);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1042);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1043);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1044);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1045);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1046);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1047);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1048);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1049);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1050);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1051);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1052);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1053);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1054);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1055);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1056);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1057);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1058);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1059);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 1060);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 2000);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 2001);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 2002);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 2003);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 2004);
INSERT INTO `sys_role_menu` (`role_id`, `menu_id`) VALUES (2, 2005);
COMMIT;

-- ----------------------------
-- Table structure for sys_user
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `user_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` bigint(20) DEFAULT NULL COMMENT '部门ID',
  `parent_id` bigint(20) DEFAULT NULL COMMENT '父级id',
  `user_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户账号',
  `nick_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '用户昵称',
  `user_type` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '手机号码',
  `sex` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '头像地址',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '密码',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '账号状态（0正常 1停用）',
  `del_flag` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '最后登录IP',
  `login_date` datetime DEFAULT NULL COMMENT '最后登录时间',
  `pwd_update_date` datetime DEFAULT NULL COMMENT '密码最后更新时间',
  `create_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `remark` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户信息表';

-- ----------------------------
-- Records of sys_user
-- ----------------------------
BEGIN;
INSERT INTO `sys_user` (`user_id`, `dept_id`, `parent_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `pwd_update_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (1, NULL, 0, 'admin', 'admin', '00', '', '15888888888', '0', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', '2026-08-31 18:02:29', NULL, '', NULL, '', NULL, NULL);
INSERT INTO `sys_user` (`user_id`, `dept_id`, `parent_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `pwd_update_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (2, NULL, 0, '13800000002', '演示管理员', '01', '', '13800000002', '0', '', '$2a$10$7OXyU9PMsYn.gqsHG4lbGuh8Ij6Pko4nHe11FTIPqnfIQpeUItOya', '0', '0', '127.0.0.1', '2026-01-25 13:00:46', '2026-01-12 17:05:48', '', '2026-01-12 17:05:48', '', '2026-01-19 13:46:57', NULL);
INSERT INTO `sys_user` (`user_id`, `dept_id`, `parent_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `pwd_update_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (3, NULL, 1, '13800000003', '演示代理', '02', '', '13800000003', '0', '', '$2a$10$rlHGZJjEvo.bOhECAY3vXuYM.yiJgmGarmDGP1MWnjSKusHlHkRrG', '0', '0', '127.0.0.1', '2026-01-25 10:06:53', '2026-01-22 14:13:14', '', '2026-01-22 14:13:14', '', NULL, NULL);
INSERT INTO `sys_user` (`user_id`, `dept_id`, `parent_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `pwd_update_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (4, NULL, 1, '13800000004', '演示工程师', '02', '', '13800000004', '0', '', '$2a$10$fTHf2zkMKWVgC6Fxlxvgq.t14PZDQVKqu9haLoMR7qs9egXtKNxKm', '0', '0', '127.0.0.1', '2026-01-22 17:34:07', '2026-01-22 17:33:51', '', '2026-01-22 17:33:51', '', NULL, NULL);
INSERT INTO `sys_user` (`user_id`, `dept_id`, `parent_id`, `user_name`, `nick_name`, `user_type`, `email`, `phonenumber`, `sex`, `avatar`, `password`, `status`, `del_flag`, `login_ip`, `login_date`, `pwd_update_date`, `create_by`, `create_time`, `update_by`, `update_time`, `remark`) VALUES (13, 100, NULL, 'admin1', '演示管理员', '00', '', '', '0', '', '$2a$10$u/RGtIntwTdnNZX30d0MTufqMvDj3mmMJazV0OOmp22PtCZhT0bd2', '0', '0', '127.0.0.1', '2026-07-30 10:00:11', NULL, 'admin', '2026-07-30 09:31:04', '', NULL, NULL);
COMMIT;

-- ----------------------------
-- Table structure for sys_user_post
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post` (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `post_id` bigint(20) NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户与岗位关联表';

-- ----------------------------
-- Records of sys_user_post
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for sys_user_role
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `user_id` bigint(20) NOT NULL COMMENT '用户ID',
  `role_id` bigint(20) NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci ROW_FORMAT=DYNAMIC COMMENT='用户和角色关联表';

-- ----------------------------
-- Records of sys_user_role
-- ----------------------------
BEGIN;
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (1, 1);
INSERT INTO `sys_user_role` (`user_id`, `role_id`) VALUES (2, 1);
COMMIT;

-- ----------------------------
-- Table structure for zxtk_feedback
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_feedback`;
CREATE TABLE `zxtk_feedback` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '意见标题',
  `type` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '反馈类型 1-系统相关 2-功能相关 3-师傅相关 4-其他',
  `content` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '反馈内容',
  `img` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '附件图片',
  `phone` varchar(11) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '联系电话',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `is_delete` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '反馈状态 1-已提交',
  `user_id` bigint(20) DEFAULT NULL COMMENT '用户id',
  `user_type` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户类型 用户-1 维修师傅-2',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of zxtk_feedback
-- ----------------------------
BEGIN;
INSERT INTO `zxtk_feedback` (`id`, `title`, `type`, `content`, `img`, `phone`, `create_time`, `update_time`, `is_delete`, `status`, `user_id`, `user_type`) VALUES (5, '史蒂夫', '2', '收到f', '', '17777750134', '2026-08-26 11:19:47', '2026-08-26 11:19:47', '0', NULL, 2, '1');
COMMIT;

-- ----------------------------
-- Table structure for zxtk_price
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_price`;
CREATE TABLE `zxtk_price` (
  `price_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '价格项目ID',
  `type` varchar(1) COLLATE utf8mb4_general_ci NOT NULL COMMENT '类型：0服务定价 1配件 2救援费规则',
  `part_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '服务、配件或计费规则名称',
  `part_category` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '分类',
  `price` decimal(12,2) NOT NULL COMMENT '售价或费用金额',
  `unit` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '计费单位',
  `stock` int(11) NOT NULL DEFAULT '0' COMMENT '配件库存',
  `cost_price` decimal(12,2) DEFAULT NULL COMMENT '配件进价',
  `warning_threshold` int(11) DEFAULT NULL COMMENT '库存预警阈值',
  `status` varchar(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '0' COMMENT '状态：0上架或生效 1下架或停用',
  `remark` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '备注或计费规则说明',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `is_delete` int(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0有效 1删除',
  PRIMARY KEY (`price_id`),
  KEY `idx_price_type_delete` (`type`,`is_delete`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='服务定价、配件及救援费规则';

-- ----------------------------
-- Records of zxtk_price
-- 新增表无历史备份数据，由业务页面维护，不填充虚构价格或库存。
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for zxtk_review
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_review`;
CREATE TABLE `zxtk_review` (
  `review_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '评价ID',
  `work_order_id` bigint(20) NOT NULL COMMENT '关联工单ID',
  `user_id` bigint(20) NOT NULL COMMENT '评价用户ID',
  `repairman_id` bigint(20) NOT NULL COMMENT '维修人员ID',
  `rating` int(11) NOT NULL COMMENT '评分：1至5分',
  `tags` text COLLATE utf8mb4_general_ci COMMENT '评价标签（逗号分隔）',
  `content` text COLLATE utf8mb4_general_ci COMMENT '评价内容',
  `create_time` datetime DEFAULT NULL,
  `is_delete` int(1) NOT NULL DEFAULT '0' COMMENT '逻辑删除：0有效 1删除',
  `active_work_order_id` bigint(20) GENERATED ALWAYS AS (CASE WHEN `is_delete` = 0 THEN `work_order_id` ELSE NULL END) STORED COMMENT '有效评价工单ID，用于约束有效评价唯一性',
  PRIMARY KEY (`review_id`),
  UNIQUE KEY `uk_review_active_order` (`active_work_order_id`),
  KEY `idx_review_repairman_delete` (`repairman_id`,`is_delete`),
  KEY `idx_review_user_delete` (`user_id`,`is_delete`),
  CONSTRAINT `chk_review_rating` CHECK (`rating` BETWEEN 1 AND 5),
  CONSTRAINT `chk_review_is_delete` CHECK (`is_delete` IN (0,1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='工单服务评价';

-- ----------------------------
-- Records of zxtk_review
-- 新增表无历史备份数据。
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for zxtk_repairman
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_repairman`;
CREATE TABLE `zxtk_repairman` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '姓名',
  `phone` varchar(11) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '手机号',
  `password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '密码',
  `accepting_orders` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否接单',
  `job_number` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '工号',
  `automatic_order` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '是否自动接单 0-否 1-是',
  `max_num` bigint(20) DEFAULT NULL COMMENT '同时最大处理单量',
  `skills` longtext COLLATE utf8mb4_general_ci COMMENT '技能标签',
  `service_areas` longtext COLLATE utf8mb4_general_ci COMMENT '服务区域（JSON数组字符串）',
  `work_periods` longtext COLLATE utf8mb4_general_ci COMMENT '工作时段（JSON数组字符串）',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `is_delete` int(11) DEFAULT NULL,
  `station_id` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '站点id',
  `account` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '账号',
  `status` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT ' 账号状态 0 正常 1禁用',
  `work_status` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '工作状态 0-空闲 1-忙碌 2-休息',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of zxtk_repairman
-- ----------------------------
BEGIN;
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (1, '陈平安', '17777750134', NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-18 14:22:15', '2026-08-18 16:01:37', 0, NULL, NULL, NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (2, '陈平安', '19831951512', NULL, NULL, NULL, NULL, NULL, '打豆豆', '2026-08-18 14:25:59', '2026-08-18 16:01:40', 1, NULL, NULL, NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (3, '测试', '19898989288', NULL, NULL, NULL, NULL, NULL, '啊dasd', '2026-08-18 14:42:16', '2026-08-18 16:03:33', 1, '4', NULL, NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (4, '测试下', '1898989898', NULL, '0', NULL, NULL, NULL, '啊的', '2026-08-18 14:51:46', '2026-08-18 15:52:03', 0, '3', NULL, NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (5, 'asd2', '19898989899', NULL, '0', NULL, NULL, NULL, '轮胎,刹车', '2026-08-18 15:27:55', '2026-08-18 15:52:12', 0, '4', 'RS8555647161', NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (6, '李师傅', '18888888888', NULL, '0', NULL, '0', 3, '轮胎,综合修复', '2026-08-24 09:16:21', NULL, 0, '2', 'RS5131762688', NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (7, '李师傅（自动接单版）', '17777777777', NULL, '0', NULL, '0', 3, '刹车,综合修复', '2026-08-24 09:17:36', '2026-08-24 09:18:58', 1, '2', 'RS9478070272', NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (8, '李师傅（自动接单版）', '17777777777', NULL, '0', NULL, '1', 3, '刹车,综合修复', '2026-08-24 09:19:21', NULL, 0, '3', 'RS1050201088', NULL, NULL);
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (9, '王师傅', '15555555555', NULL, '0', NULL, '1', NULL, '综合修复,轮胎,刹车,电池修复,电机修复', '2026-08-24 09:29:54', '2026-08-24 09:31:07', 0, '4', 'RS7005128704', NULL, '1');
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (10, '宋长镜', '14444444444', NULL, '0', NULL, '1', 3, '轮胎,综合修复', '2026-08-24 09:31:56', NULL, 0, '4', 'RS8483724288', NULL, '0');
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (11, '张三', '18887878767', NULL, '0', NULL, '1', 3, '轮胎,刹车', '2026-08-24 09:33:32', NULL, 0, '4', 'RS9534684160', NULL, '0');
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (12, '李四', '13333333333', NULL, '0', NULL, '1', 3, '轮胎', '2026-08-24 09:34:38', NULL, 0, '4', 'RS3632450560', NULL, '0');
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (13, '王五', '17887878787', NULL, '0', NULL, '1', 3, '轮胎,综合修复,电机修复', '2026-08-24 09:39:42', NULL, 0, '4', 'RS8856055808', '1', '0');
INSERT INTO `zxtk_repairman` (`id`, `name`, `phone`, `password`, `accepting_orders`, `job_number`, `automatic_order`, `max_num`, `skills`, `create_time`, `update_time`, `is_delete`, `station_id`, `account`, `status`, `work_status`) VALUES (14, '柳十七', '13232343234', NULL, '0', NULL, '1', NULL, '电池修复,刹车,电机修复', '2026-08-24 09:40:13', '2026-08-24 09:49:25', 0, '7', 'RS0070662144', '0', '1');
COMMIT;

-- ----------------------------
-- Table structure for zxtk_station
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_station`;
CREATE TABLE `zxtk_station` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `station_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '站点名称',
  `status` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '站点状态',
  `location` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '位置',
  `lng` decimal(10,6) DEFAULT NULL COMMENT '经度',
  `lat` decimal(11,6) DEFAULT NULL COMMENT '纬度',
  `open_time` time DEFAULT NULL COMMENT '营业开始时间',
  `close_time` time DEFAULT NULL COMMENT '营业结束时间',
  `duty_phone` varchar(11) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '值班电话',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `is_delete` int(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of zxtk_station
-- ----------------------------
BEGIN;
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (1, NULL, '0', NULL, NULL, NULL, NULL, NULL, NULL, '2026-08-18 10:48:01', '2026-08-18 11:27:04', 1);
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (2, '河科一号站点', '0', '河北科技学院南门站点', NULL, NULL, '18:00:00', '22:00:00', NULL, '2026-08-18 11:04:12', NULL, 0);
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (3, '站点12', '0', '长安街', NULL, NULL, '18:00:00', '22:00:00', '19890989098', '2026-08-18 11:05:50', '2026-08-18 11:16:22', 0);
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (4, '这是一个测试时间', '0', '河北科技学院南门站点', NULL, NULL, '01:00:00', '05:05:05', '19898989898', '2026-08-18 11:32:51', '2026-08-18 11:38:21', 0);
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (5, '保定理工一号点', '0', '保定理工南门', NULL, NULL, '03:02:02', '07:07:07', '13232323233', '2026-08-24 09:41:07', NULL, 0);
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (6, '保定理工北门', '0', '河北省保定理工北门南1000米', NULL, NULL, '03:00:00', '05:00:00', '19992993232', '2026-08-24 09:41:54', NULL, 0);
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (7, 'soho站点', '0', '中关村soho', NULL, NULL, '00:00:00', '23:59:59', '19890989098', '2026-08-24 09:42:48', NULL, 0);
INSERT INTO `zxtk_station` (`id`, `station_name`, `status`, `location`, `lng`, `lat`, `open_time`, `close_time`, `duty_phone`, `create_time`, `update_time`, `is_delete`) VALUES (8, '新东方站点', '0', '中关村新东方站南门50米', NULL, NULL, '00:00:00', '23:59:59', '18787828345', '2026-08-24 09:44:14', NULL, 0);
COMMIT;

-- ----------------------------
-- Table structure for zxtk_users
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_users`;
CREATE TABLE `zxtk_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '用户名称',
  `code` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '学工号',
  `phone` varchar(11) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '手机号',
  `status` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '状态',
  `account` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '账号',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `is_delete` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of zxtk_users
-- ----------------------------
BEGIN;
INSERT INTO `zxtk_users` (`id`, `name`, `code`, `phone`, `status`, `account`, `create_time`, `update_time`, `is_delete`) VALUES (2, '陈平安', NULL, '17777750134', '0', 'US8911687680', '2026-08-18 18:42:41', '2026-08-18 18:42:41', '0');
COMMIT;

-- ----------------------------
-- Table structure for zxtk_work_order
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_work_order`;
CREATE TABLE `zxtk_work_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `work_order_no` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '工单号',
  `order_status` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '工单状态 工单状态 0待接单 1待到店 2维修中 3待取车 4已完成 5已取消 6已爽约',
  `type` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '工单类型 1-在线报修 2-预约 3-紧急',
  `img` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '图片',
  `location` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '位置描述',
  `lng` decimal(10,6) DEFAULT NULL COMMENT '经度',
  `appointment_date` datetime DEFAULT NULL COMMENT '预约日期',
  `appointment_start_time` time DEFAULT NULL COMMENT '预约开始时间',
  `appointment_end_time` time DEFAULT NULL COMMENT '预约结束时间',
  `create_time` datetime DEFAULT NULL,
  `update_time` datetime DEFAULT NULL,
  `is_delete` varchar(1) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `station_id` bigint(20) DEFAULT NULL COMMENT '关联站点id',
  `fault_type` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '故障类型1-电池 2-轮胎 3-电机 4-刹车 5-车灯 6-其他',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '故障描述',
  `title` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '工单标题',
  `user_id` bigint(20) DEFAULT NULL COMMENT '发起人id',
  `repairman_id` bigint(20) DEFAULT NULL COMMENT '维修人id',
  `lat` decimal(10,6) DEFAULT NULL COMMENT '维度',
  `location_detail` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '位置详情',
  `repair_note` text COLLATE utf8mb4_general_ci COMMENT '维修说明',
  `amount` decimal(12,2) DEFAULT NULL COMMENT '维修总金额',
  `completed_time` datetime DEFAULT NULL COMMENT '用户确认取车完成时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of zxtk_work_order
-- ----------------------------
BEGIN;
COMMIT;

-- ----------------------------
-- Table structure for zxtk_work_order_log
-- ----------------------------
DROP TABLE IF EXISTS `zxtk_work_order_log`;
CREATE TABLE `zxtk_work_order_log` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `work_order_id` bigint(20) DEFAULT NULL COMMENT '关联工单ID',
  `work_order_no` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '工单号（含BX、YY、JJ前缀）',
  `from_status` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `to_status` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `action` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `operation_type` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '1-用户 2-师傅 3-管理员',
  `operation_id` bigint(20) DEFAULT NULL,
  `remark` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '备注',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_work_order_log_order_no` (`work_order_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ----------------------------
-- Records of zxtk_work_order_log
-- ----------------------------
BEGIN;
COMMIT;

SET FOREIGN_KEY_CHECKS = 1;
