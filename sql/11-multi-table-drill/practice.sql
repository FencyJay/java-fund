-- ============================================================
-- 模块三综合练习：多表查询专项刷题
-- 涉及：JOIN / 子查询 / IN / EXISTS / 混合运用
-- 表：employee、dept、project
-- ============================================================
-- 做题规则：
--   1. 在每道题的 TODO 处写下你的 SQL
--   2. 执行后把结果行数或关键数据记在注释里
--   3. 参考答案在文件最底部，做完再看！
-- ============================================================

USE sql_learn;

-- ============================================================
-- 第一关：基础 JOIN（热身）
-- ============================================================

-- 题目 1
-- 查询所有员工的姓名、薪资，以及他们所在部门的办公地点（location）。
-- 提示：employee JOIN dept，连接条件是部门名称
-- 预期结果：8 行

-- TODO：写在这里
SELECT e.name,e.salary,d.location
FROM employee e INNER JOIN dept d ON e.department = d.dept_name;


张三,16000.00,3楼A区
李四,12000.00,3楼A区
孙七,25000.00,3楼A区
吴九,11000.00,1楼C区
郑十,13000.00,3楼A区
钱十一,9000.00,1楼C区
陈十二,20000.00,1楼C区
老王,16000.00,3楼A区
小美,3000.00,1楼C区
小帅,3200.00,1楼C区


-- 题目 2
-- 查询所有部门的名称和该部门的员工人数，包含没有员工的部门（人数显示 0）。
-- 提示：需要哪种 JOIN 才能包含没有员工的部门？
-- 预期结果：4 行（财务部人数为 0）

-- TODO：写在这里

SELECT d.dept_name,COUNT(e.name,0) AS number
FROM dept d INNER JOIN employee e ON d.dept_name = e.department
GROUP BY d.dept_name;

人事部,5
技术部,5
财务部,1
销售部,1


-- 题目 3
-- 查询有项目的部门名称、项目名称和项目预算。
-- 只显示状态为"进行中"的项目。
-- 提示：dept JOIN project
-- 预期结果：3 行

-- TODO：写在这里

SELECT d.dept_name,p.project_name,p.budget,p.status
FROM dept d INNER JOIN project p ON d.dept_name = p.dept_name
WHERE p.status = '进行中';

技术部,智能客服系统,200000.00,进行中
人事部,年度招聘计划,50000.00,进行中

-- ============================================================
-- 第二关：三表联查
-- ============================================================

-- 题目 4
-- 查询每个员工的姓名、所在部门的办公地点、以及该部门正在进行中的项目名称。
-- 没有进行中项目的部门，员工也要显示出来（项目名称显示 NULL）。
-- 提示：employee LEFT JOIN dept LEFT JOIN project（加 status 条件）
-- 预期结果：8 行（销售部员工的项目名称为 NULL，因为 Q3营销推广已取消）

-- TODO：写在这里

SELECT e.name,d.location,p.project_name
FROM employee e LEFT JOIN dept d ON e.department = d.dept_name
LEFT JOIN project p ON d.dept_name = p.dept_name AND p.status = '进行中';

张三,3楼A区,智能客服系统
李四,3楼A区,智能客服系统
王五,,
赵六,,
孙七,3楼A区,智能客服系统
周八,,
吴九,1楼C区,年度招聘计划
郑十,3楼A区,智能客服系统
钱十一,1楼C区,年度招聘计划
陈十二,1楼C区,年度招聘计划
老王,3楼A区,智能客服系统
小美,1楼C区,年度招聘计划
小帅,1楼C区,年度招聘计划


-- 题目 5
-- 查询参与了项目预算超过 100000 的部门的员工姓名和薪资。
-- 提示：三表联查，过滤项目预算 > 100000
-- 预期结果：技术部 4 人 + 销售部 2 人 = 6 行

-- TODO：写在这里

SELECT e.name,e.salary
FROM employee e INNER JOIN dept d ON e.department = d.dept_name
INNER JOIN project p ON d.dept_name = p.dept_name AND p.budget > 100000;

张三,16000.00
李四,12000.00
孙七,25000.00
郑十,13000.00
老王,16000.00


-- ============================================================
-- 第三关：子查询
-- ============================================================

-- 题目 6
-- 查询薪资高于本部门平均薪资的员工姓名、部门和薪资。
-- 提示：相关子查询，WHERE salary > (SELECT AVG...)
-- 预期结果：张三（技术部）、周八（销售部）、孙七（技术部）

-- TODO：写在这里

SELECT e.name,e.department,e.salary
FROM employee e
WHERE salary > (SELECT AVG(salary) FROM employee );

张三,技术部,16000.00
孙七,技术部,25000.00
周八,市场销售部,22000.00
郑十,技术部,13000.00
陈十二,人事部,20000.00
老王,技术部,16000.00



-- 题目 7
-- 查询薪资最高的员工的姓名、部门和薪资。
-- 提示：标量子查询，WHERE salary = (SELECT MAX...)
-- 预期结果：1 行，孙七 25000

-- TODO：写在这里

SELECT name,department, salary
FROM employee
WHERE salary = (SELECT MAX(salary) FROM employee );

孙七,技术部,25000.00


-- 题目 8
-- 查询有员工的部门名称和预算（只列出 dept 表中有对应员工的部门）。
-- 提示：列子查询，dept_name IN (SELECT DISTINCT department FROM employee)
-- 预期结果：3 行（不含财务部）

-- TODO：写在这里

SELECT dept_name,budget
FROM dept
WHERE dept_name IN (SELECT  department FROM employee)

    技术部,500000.00
人事部,150000.00


-- ============================================================
-- 第四关：IN / EXISTS
-- ============================================================

-- 题目 9
-- 查询所在部门有"进行中"项目的员工姓名和部门。
-- 要求：用 IN 写一次，再用 EXISTS 写一次。
-- 预期结果：技术部 4 人 + 人事部 1 人 = 5 行

-- TODO（IN 写法）：


-- TODO（EXISTS 写法）：


-- 题目 10
-- 查询没有任何项目的部门名称。
-- 要求：用 NOT IN 写一次，再用 NOT EXISTS 写一次。
-- 预期结果：1 行，财务部

-- TODO（NOT IN 写法）：


-- TODO（NOT EXISTS 写法）：


-- ============================================================
-- 第五关：综合挑战（JOIN + 子查询混用）
-- ============================================================

-- 题目 11
-- 查询每个部门薪资最高的员工姓名、部门和薪资。
-- 提示：子查询求每部门最高薪资，再 JOIN 回 employee
-- 预期结果：3 行（每个有员工的部门各 1 人）

-- TODO：写在这里
SELECT e.name,e.department,e.salary
FROM employee e
INNER JOIN (
    SELECT department, MAX(salary) AS max_salary
    FROM employee
    GROUP BY department
)m ON e.department = m.department AND e.salary = m.max_salary;

孙七,技术部,25000.00
周八,市场销售部,22000.00
陈十二,人事部,20000.00



-- 题目 12
-- 查询直属上级薪资比自己低的员工（找出"薪资倒挂"现象）。
-- 提示：employee 自连接，e1 是员工，e2 是上级
-- 预期结果：有哪些员工的薪资 > 他的 manager 薪资？

-- TODO：写在这里
SELECT e1.name,e1.department,e1.salary
FROM employee e1
INNER JOIN employee e2 ON e1.manager_id = e2.id
WHERE e1.salary > e2.salary;

-- 题目 13（压轴）
-- 查询各部门中，薪资排名前 2 的员工姓名、部门和薪资。
-- 提示：相关子查询，统计本部门中薪资比自己高的人数 < 2
-- 预期结果：每个有员工的部门取前 2，共 6 行

-- TODO：写在这里




-- ============================================================
-- 参考答案（做完再看！）
-- ============================================================

-- 答案 1
-- SELECT e.name, e.salary, d.location
-- FROM employee e
-- INNER JOIN dept d ON e.department = d.dept_name;

-- 答案 2
-- SELECT d.dept_name, COUNT(e.id) AS emp_count
-- FROM dept d
-- LEFT JOIN employee e ON d.dept_name = e.department
-- GROUP BY d.dept_name;

-- 答案 3
-- SELECT d.dept_name, p.project_name, p.budget
-- FROM dept d
-- INNER JOIN project p ON d.dept_name = p.dept_name
-- WHERE p.status = '进行中';

-- 答案 4
-- SELECT e.name, d.location, p.project_name
-- FROM employee e
-- LEFT JOIN dept d ON e.department = d.dept_name
-- LEFT JOIN project p ON d.dept_name = p.dept_name AND p.status = '进行中';

-- 答案 5
-- SELECT e.name, e.salary
-- FROM employee e
-- INNER JOIN dept d ON e.department = d.dept_name
-- INNER JOIN project p ON d.dept_name = p.dept_name
-- WHERE p.budget > 100000;

-- 答案 6
-- SELECT name, department, salary
-- FROM employee e
-- WHERE salary > (
--     SELECT AVG(salary)
--     FROM employee
--     WHERE department = e.department
-- );

-- 答案 7
-- SELECT name, department, salary
-- FROM employee
-- WHERE salary = (SELECT MAX(salary) FROM employee);

-- 答案 8
-- SELECT dept_name, budget
-- FROM dept
-- WHERE dept_name IN (SELECT DISTINCT department FROM employee);

-- 答案 9（IN 写法）
-- SELECT name, department
-- FROM employee
-- WHERE department IN (
--     SELECT DISTINCT dept_name FROM project WHERE status = '进行中'
-- );
--
-- 答案 9（EXISTS 写法）
-- SELECT e.name, e.department
-- FROM employee e
-- WHERE EXISTS (
--     SELECT 1 FROM project p
--     WHERE p.dept_name = e.department AND p.status = '进行中'
-- );

-- 答案 10（NOT IN 写法）
-- SELECT dept_name
-- FROM dept
-- WHERE dept_name NOT IN (SELECT DISTINCT dept_name FROM project);
--
-- 答案 10（NOT EXISTS 写法）
-- SELECT d.dept_name
-- FROM dept d
-- WHERE NOT EXISTS (
--     SELECT 1 FROM project p WHERE p.dept_name = d.dept_name
-- );

-- 答案 11
-- SELECT e.name, e.department, e.salary
-- FROM employee e
-- INNER JOIN (
--     SELECT department, MAX(salary) AS max_salary
--     FROM employee
--     GROUP BY department
-- ) m ON e.department = m.department AND e.salary = m.max_salary;

-- 答案 12
-- SELECT e1.name AS 员工, e1.salary AS 员工薪资,
--        e2.name AS 上级, e2.salary AS 上级薪资
-- FROM employee e1
-- INNER JOIN employee e2 ON e1.manager_id = e2.id
-- WHERE e1.salary > e2.salary;

-- 答案 13
-- SELECT e1.name, e1.department, e1.salary
-- FROM employee e1
-- WHERE (
--     SELECT COUNT(*)
--     FROM employee e2
--     WHERE e2.department = e1.department
--       AND e2.salary > e1.salary
-- ) < 2
-- ORDER BY e1.department, e1.salary DESC;
