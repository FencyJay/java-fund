-- ============================================
-- 第07课：DELETE + TRUNCATE 练习
-- ============================================
USE sql_learn;

-- ============================================
-- 题目1：【精准删除】归档表（employee_archive）中，
--        删除 ID 为 5 的那条备份记录。
-- ============================================
-- TODO: 写出你的 SQL

SELECT * FROM employee_archive WHERE id = 5;
DELETE FROM employee_archive WHERE id = 5;

-- ============================================
-- 题目2：【条件删除】归档表（employee_archive）中，
--        删除所有月薪低于 10000 的归档记录。
-- ============================================
-- TODO: 写出你的 SQL

SELECT * FROM employee_archive WHERE salary < 10000;
DELETE FROM employee_archive WHERE salary < 10000;

-- ============================================
-- 题目3：【整表清空】测试任务结束，现在需要瞬间清空整个归档表（employee_archive），
--        并且要求下次插入数据时，自增 ID（如果有的话）从 1 开始。
-- ============================================
-- TODO: 写出你的 SQL

TRUNCATE TABLE employee_archive;

-- ============================================
-- 题目4：【思考题】如果我想删除 employee 表中“所有”员工，
--        我是该用 DELETE FROM employee; 还是 TRUNCATE TABLE employee;?
--        请从“安全性”和“后续业务逻辑（ID自增）”两个角度分析。
-- ============================================
-- TODO: 写下你的分析：
TRUNCATE TABLE employee; 安全性高，后续业务逻辑（ID自增）从1开始

