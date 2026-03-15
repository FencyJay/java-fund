-- ============================================
-- 课程09：子查询（Subquery）- 练习
-- ============================================
USE sql_learn;

-- ============================================
-- 第一题：标量子查询
--
-- 需求：谁是公司的"薪资之王"？
--       找出薪资最高的员工姓名和薪资
--
-- 规则：不能用 ORDER BY + LIMIT，必须用子查询
-- 思路：先算出最高薪资是多少 → 再找薪资等于这个值的人
--
-- 参考答案在下方（先自己写！）
-- ============================================

-- TODO: 在这里写你的 SQL

SELECT name,salary
FROM employee
WHERE salary = (SELECT  MAX(salary) FROM
                                         employee)

/*
参考答案：
SELECT name, salary
FROM employee
WHERE salary = (SELECT MAX(salary) FROM employee);
*/


-- ============================================
-- 第二题：列子查询 + IN
--
-- 需求：公司有哪些部门正在承担项目？
--       找出"有项目的部门"里的所有员工姓名和部门
--
-- 思路：project 表里有 dept_name 字段
--       先从 project 表查出所有部门名 → 再用 IN 过滤员工
--
-- 参考答案在下方（先自己写！）
-- ============================================

-- TODO: 在这里写你的 SQL
SELECT name,department
FROM employee
WHERE department IN (SELECT DISTINCT dept_name FROM project )

    张三,技术部
李四,技术部
孙七,技术部
吴九,人事部
郑十,技术部
钱十一,人事部
陈十二,人事部
老王,技术部
小美,人事部
小帅,人事部

/*
参考答案：
SELECT name, department
FROM employee
WHERE department IN (SELECT DISTINCT dept_name FROM project);
*/


-- ============================================
-- 第三题：表子查询（派生表）
--
-- 需求：哪些部门的平均薪资高于公司整体平均薪资？
--       显示部门名和该部门的平均薪资
--
-- 思路：分两步
--   第1步（子查询）：算出每个部门的平均薪资 → 当作临时表
--   第2步（外层）  ：从临时表里筛选出高于公司平均的部门
--
-- 要求：必须用 FROM (子查询) t 的写法
--
-- 参考答案在下方（先自己写！）
-- ============================================

-- TODO: 在这里写你的 SQL
SELECT t.department, t.avg_sal
FROM (SELECT department, AVG(salary) AS avg_sal
    FROM employee
    GROUP BY department) t
WHERE t.avg_sal > (SELECT AVG(employee.salary) FROM employee);

技术部,16400.000000
市场销售部,13166.666667

/*
参考答案：
SELECT t.department, t.avg_sal
FROM (
    SELECT department, AVG(salary) AS avg_sal
    FROM employee
    GROUP BY department
) t
WHERE t.avg_sal > (SELECT AVG(salary) FROM employee);
*/


-- ============================================
-- 第四题：相关子查询
--
-- 需求：找出每个部门里的"高薪员工"
--       即薪资高于自己所在部门平均值的员工
--       显示姓名、部门、薪资
--
-- 思路：外层遍历每个员工 e
--       子查询根据 e 的部门算出该部门平均薪资
--       比较 e.salary > 该平均值
--
-- 判断标志：子查询里出现了外层表的别名 → 相关子查询
--
-- 参考答案在下方（先自己写！）
-- ============================================

-- TODO: 在这里写你的 SQL

SELECT e.name,e.department,e.salary
FROM employee e
WHERE e.salary > (SELECT AVG(e2.salary)
                  FROM employee e2
                  WHERE e2.department = e.department)
/*
参考答案：
SELECT e.name, e.department, e.salary
FROM employee e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employee e2
    WHERE e2.department = e.department
);
*/
