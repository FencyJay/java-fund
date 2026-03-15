-- ============================================
-- SQL 学习课程 - 建表与数据文件
-- 规则：此文件只追加，不修改、不删除已有内容
-- ============================================

-- ==========================================
-- [课程01] employee 表 - 员工信息表
-- ==========================================
CREATE DATABASE IF NOT EXISTS sql_learn DEFAULT CHARSET utf8mb4;
USE sql_learn;

CREATE TABLE IF NOT EXISTS employee (
    id          INT PRIMARY KEY AUTO_INCREMENT COMMENT '员工ID',
    name        VARCHAR(50)  NOT NULL COMMENT '姓名',
    department  VARCHAR(50)  NOT NULL COMMENT '部门',
    salary      DECIMAL(10,2) NOT NULL COMMENT '月薪',
    age         INT          NOT NULL COMMENT '年龄',
    hire_date   DATE         NOT NULL COMMENT '入职日期',
    manager_id  INT          DEFAULT NULL COMMENT '直属上级ID'
) COMMENT '员工信息表';

INSERT INTO employee (name, department, salary, age, hire_date, manager_id) VALUES
('张三',   '技术部', 15000.00, 28, '2022-03-15', 5),
('李四',   '技术部', 12000.00, 24, '2023-07-01', 5),
('王五',   '销售部', 8000.00,  30, '2021-01-10', 6),
('赵六',   '销售部', 9500.00,  27, '2022-08-20', 6),
('孙七',   '技术部', 25000.00, 35, '2019-05-01', NULL),
('周八',   '销售部', 20000.00, 38, '2018-11-01', NULL),
('吴九',   '人事部', 11000.00, 26, '2023-01-15', 10),
('郑十',   '技术部', 13000.00, 29, '2022-06-01', 5),
-- ==========================================
-- [课程05] employee_archive 表 - 员工归档表
-- ==========================================
CREATE TABLE IF NOT EXISTS employee_archive (
    id          INT PRIMARY KEY COMMENT '员工ID',
    name        VARCHAR(50)  NOT NULL,
    department  VARCHAR(50)  NOT NULL,
    salary      DECIMAL(10,2) NOT NULL,
    archive_date DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '归档时间'
) COMMENT '员工归档表';

-- ==========================================
-- [课程08] dept 表 - 部门详情表（JOIN 练习）
-- ==========================================
CREATE TABLE IF NOT EXISTS dept (
    id          INT PRIMARY KEY AUTO_INCREMENT COMMENT '部门ID',
    dept_name   VARCHAR(50)  NOT NULL UNIQUE COMMENT '部门名称',
    location    VARCHAR(100) DEFAULT NULL COMMENT '办公地点',
    budget      DECIMAL(12,2) DEFAULT NULL COMMENT '年度预算'
) COMMENT '部门详情表';

INSERT INTO dept (dept_name, location, budget) VALUES
('技术部', '3楼A区', 500000.00),
('销售部', '2楼B区', 300000.00),
('人事部', '1楼C区', 150000.00),
('财务部', '1楼D区', 200000.00);
-- 注意：财务部没有任何员工，专门用于 RIGHT JOIN 练习

-- ==========================================
-- [课程08进阶] project 表 - 项目表（三表联查练习）
-- ==========================================
CREATE TABLE IF NOT EXISTS project (
    id          INT PRIMARY KEY AUTO_INCREMENT COMMENT '项目ID',
    project_name VARCHAR(100) NOT NULL COMMENT '项目名称',
    dept_name   VARCHAR(50)  NOT NULL COMMENT '所属部门',
    budget      DECIMAL(12,2) DEFAULT NULL COMMENT '项目预算',
    status      VARCHAR(20)  NOT NULL DEFAULT '进行中' COMMENT '状态：进行中/已完成/已取消',
    start_date  DATE         NOT NULL COMMENT '开始日期'
) COMMENT '项目表';

INSERT INTO project (project_name, dept_name, budget, status, start_date) VALUES
('智能客服系统',   '技术部', 200000.00, '进行中', '2025-01-15'),
('官网改版',       '技术部', 80000.00,  '已完成', '2024-06-01'),
('年度招聘计划',   '人事部', 50000.00,  '进行中', '2025-03-01'),
('新人培训体系',   '人事部', 30000.00,  '已完成', '2024-09-01'),
('Q3营销推广',     '销售部', 150000.00, '已取消', '2025-07-01');
-- 注意：财务部没有项目，技术部有2个，人事部有2个，销售部有1个

