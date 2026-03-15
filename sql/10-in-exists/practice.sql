-- ============================================
-- 课程10：IN / EXISTS 深入对比 - 练习
-- ============================================
USE sql_learn;

-- ============================================
-- 第一题：用 IN 改写成 EXISTS
--
-- 下面这条 SQL 用 IN 找出"有项目的部门"里的员工
-- 请你用 EXISTS 改写，结果必须一样
--
-- 原始 SQL：
-- SELECT name, department
-- FROM employee
-- WHERE department IN (SELECT DISTINCT dept_name FROM project);
--
-- 参考答案在下方（先自己写！）
-- ============================================

-- TODO: 用 EXISTS 改写上面的 SQL



/*
参考答案：
SELECT name, department
FROM employee e
WHERE EXISTS (
    SELECT 1 FROM project p
    WHERE p.dept_name = e.department
);
*/


-- ============================================
-- 第二题：NOT EXISTS 实战
--
-- 需求：找出"没有任何项目"的部门（从 dept 表查）
--       显示部门名称
--
-- 思路：遍历 dept 表，对每个部门问"project 表里有没有对应的项目"
--       没有 → 就是我们要找的
--
-- 参考答案在下方（先自己写！）
-- ============================================

-- TODO: 在这里写你的 SQL



/*
参考答案：
SELECT dept_name
FROM dept d
WHERE NOT EXISTS (
    SELECT 1 FROM project p
    WHERE p.dept_name = d.dept_name
);
*/


-- ============================================
-- 第三题：NOT IN 的 NULL 陷阱验证
--
-- 这道题不用你写 SQL，而是让你跑两条 SQL 观察结果差异
--
-- 步骤1：先跑这条，看看 NOT IN 遇到 NULL 会怎样
-- SELECT name, department
-- FROM employee
-- WHERE department NOT IN ('技术部', NULL);
--
-- 步骤2：再跑 NOT EXISTS 版本对比
-- SELECT name, department
-- FROM employee e
-- WHERE NOT EXISTS (
--     SELECT 1 FROM (SELECT '技术部' AS dept_name UNION ALL SELECT NULL) t
--     WHERE t.dept_name = e.department
-- );
--
-- 问题：两条 SQL 结果一样吗？为什么？
-- 把你的观察写在下面的注释里
-- ============================================

-- TODO: 跑完上面两条 SQL，把你的观察写在这里
-- 观察结果：


