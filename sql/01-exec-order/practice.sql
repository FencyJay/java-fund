-- ============================================
-- 第01课：SQL 执行顺序 - 练习
-- 先执行 create_table.sql 建表后再做练习
-- ============================================
USE sql_learn;

-- ============================================
-- 题目1：查询各部门平均工资，只显示平均工资大于 10000 的部门
--        结果按平均工资降序排列
--
-- 要求：用到 GROUP BY / HAVING / ORDER BY
-- 预期结果：
--   技术部  16250.00
-- ============================================
-- TODO: 写出你的 SQL

select department, AVG(salary)
from employee
group by department
having AVG(salary) > 10000
order BY  AVG(salary) desc;


-- ============================================
-- 题目2：查询年龄大于 25 的员工中，各部门有多少人
--        只显示人数 >= 2 的部门
--        结果按人数降序，取前 2 条
--
-- 要求：用到 WHERE / GROUP BY / HAVING / ORDER BY / LIMIT
-- 提示：想想执行顺序，先筛人，再分堆，再挑堆
-- 预期结果：
--   技术部  3
--   销售部  2
-- ============================================
-- TODO: 写出你的 SQL
SELECT department,COUNT(*) as count
FROM employee
WHERE age > 25
group by department
having count >= 2
order by count desc
limit 2;


-- ============================================
-- 题目3（陷阱题）：下面这条 SQL 有错，找出错误并改正
--
-- SELECT department, AVG(salary) AS avg_sal
-- FROM employee
-- WHERE avg_sal > 10000
-- GROUP BY department;
--
-- 错在哪？改正后写在下面：
-- ============================================
-- TODO: 写出改正后的 SQL

SELECT department, AVG(salary) AS avg_sal
FROM employee
GROUP BY department
having avg_sal > 10000;
