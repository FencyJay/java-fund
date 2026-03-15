-- ============================================
-- 课程08（进阶）：JOIN 组合技 - 练习
-- ============================================
USE sql_learn;

-- ============================================
-- 【组合技一】JOIN + GROUP BY
-- ============================================

-- 【练习1】部门统计报表
-- 需求：查询所有部门的名称、办公地点、员工人数、平均薪资
-- 要求：
--   1. 没有员工的部门也要显示（员工数显示 0）
--   2. 按员工人数降序排列
--   3. 注意 COUNT 的写法！别踩 COUNT(*) 的坑
-- 预期：4 行（技术部5人、人事部5人、销售部0人、财务部0人）
-- TODO: 写出你的 SQL
SELECT d.dept_name,d.location,COUNT(e.id), AVG(e.salary)
FROM dept d LEFT JOIN  employee e  ON e.department = d.dept_name
GROUP BY d.dept_name,d.location
ORDER BY COUNT(e.id) DESC;

技术部,3楼A区,5,16400.000000
人事部,1楼C区,5,9240.000000
销售部,2楼B区,0,
财务部,1楼D区,0,

-- ============================================
-- 【组合技二】LEFT JOIN + IS NULL（反向查找）
-- ============================================

-- 【练习2】找出没有任何员工的部门
-- 需求：查询没有员工的部门名称和办公地点
-- 要求：用 LEFT JOIN + WHERE ... IS NULL 实现
-- 提示：WHERE 要判断右表中一个"绝对不为NULL"的列（想想哪个列永远有值？）
-- 预期：2 行（销售部、财务部）
-- TODO: 写出你的 SQL

SELECT d.dept_name, d.location
FROM dept d LEFT JOIN employee e ON d.dept_name = e.department
WHERE e.id IS NULL;

-- ============================================
-- 【组合技三】SELF JOIN + 比较条件
-- ============================================

-- 【练习3】找出薪资比上级高的"倒挂"员工
-- 需求：查询薪资高于自己直属上级的员工
-- 显示：员工姓名、员工薪资、上级姓名、上级薪资
-- 要求：ON 写连接条件，WHERE 写过滤条件，分清楚
-- 预期：自己跑出来看看有几个"倒挂"的
-- TODO: 写出你的 SQL

SELECT e.name
FROM employee e INNER JOIN employee m ON e.manager_id = m.id
WHERE e.salary > m.salary;


SELECT e.name, e.salary, m.name AS manager, m.salary AS m_salary
FROM employee e INNER JOIN employee m ON e.manager_id = m.id;

-- ============================================
-- 【组合技四】三表联查 + 聚合（企业级实战）
-- ============================================

-- 【练习4】项目成本评估报表
-- 需求：查询每个项目的信息及其归属部门的员工开销情况
-- 显示：项目名称、项目预算、部门名称、办公地点、部门员工人数、部门总薪资
-- 要求：
--   1. 显示所有项目（用什么 JOIN？）
--   2. 注意聚合函数（SUM/COUNT）怎么写，有没有 NULL 的坑？
--   3. 按项目预算降序排列
-- 预期：5 行（5个项目都会列出，注意看没人的销售部的聚合结果）
-- TODO: 写出你的 SQL


SELECT p.project_name, p.budget,d.dept_name,d.location,COUNT(e.id),SUM(IFNULL(e.salary,0))
FROM project p LEFT JOIN dept d ON p.dept_name = d.dept_name
LEFT JOIN employee e ON d.dept_name = e.department
GROUP BY p.project_name, p.budget,d.dept_name,d.location
ORDER BY p.budget DESC;


