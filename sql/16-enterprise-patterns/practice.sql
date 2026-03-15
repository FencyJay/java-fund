-- ============================================================
-- 模块五：企业高频 SQL 套路
-- 场景：分页 / 去重取最新 / TopN / 连续登录
-- 表：employee、dept、project
-- ============================================================
-- 做题规则：
--   1. 在每道题的 TODO 处写下你的 SQL
--   2. 执行后把结果记在注释里
--   3. 参考答案在文件最底部，做完再看！
-- ============================================================

USE sql_learn;

-- ============================================================
-- 第一关：分页查询
-- ============================================================

-- 题目 1
-- 查询员工表，按薪资从高到低排序，取第 2 页，每页 3 条。
-- 要求：用标准 LIMIT OFFSET 写法
-- 预期：第2页 = 跳过前3条，取第4~6条

-- TODO：写在这里
SELECT * FROM employee ORDER BY salary DESC LIMIT 3 OFFSET 3;


-- 题目 2
-- 同样是取第 2 页每页 3 条，改用子查询优化写法。
-- 要求：子查询只查 id，外层再 JOIN 回完整数据
-- 提示：
--   SELECT e.* FROM employee e
--   INNER JOIN (SELECT id FROM employee ORDER BY salary DESC LIMIT 3 OFFSET 3) tmp
--   ON e.id = tmp.id
--   ORDER BY e.salary DESC;

-- TODO：写在这里

  SELECT e.* FROM employee e
  INNER JOIN (SELECT id FROM employee ORDER BY salary DESC LIMIT 3 OFFSET 3) tmp
  ON e.id = tmp.id
  ORDER BY e.salary DESC;


-- ============================================================
-- 第二关：去重取最新（每组取最新一条）
-- ============================================================
-- 背景：假设 employee 表里同一个部门可能有多次薪资调整记录，
--       我们要取每个部门 hire_date 最晚的那条员工记录。

-- 题目 3
-- 查询每个部门入职日期最晚的员工姓名、部门、入职日期。
-- 方法A：子查询求每部门最大 hire_date，再 JOIN 回主表

-- TODO：写在这里
SELECT e.name, e.department, e.hire_date
FROM employee e
WHERE e.hire_date = (SELECT MAX(hire_date) FROM employee WHERE department = e.department);

赵六,市场销售部,2022-08-20
老王,技术部,2024-03-10
小美,人事部,2024-03-11
小帅,人事部,2024-03-11


-- 题目 4
-- 同题目3，改用相关子查询写法。
-- 提示：WHERE hire_date = (SELECT MAX(hire_date) FROM employee WHERE department = e.department)

-- TODO：写在这里




-- ============================================================
-- 第三关：TopN 问题（每组取前N条）
-- ============================================================

-- 题目 5
-- 查询每个部门薪资前 2 名的员工姓名、部门、薪资。
-- 提示：统计"本部门中比我薪资高的人数 < 2"
--   WHERE (
--       SELECT COUNT(*) FROM employee e2
--       WHERE e2.department = e1.department AND e2.salary > e1.salary
--   ) < 2
-- 注意：薪资相同时可能超过2行，这是正常现象

-- TODO：写在这里


-- ============================================================
-- 第四关：连续登录问题
-- ============================================================
-- 背景：下面先创建一张登录记录表用于练习

CREATE TABLE IF NOT EXISTS user_login (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    user_id     INT NOT NULL COMMENT '用户ID',
    login_date  DATE NOT NULL COMMENT '登录日期'
) COMMENT '用户登录记录表';

-- 清空并插入测试数据
TRUNCATE TABLE user_login;
INSERT INTO user_login (user_id, login_date) VALUES
(1, '2026-03-01'), (1, '2026-03-02'), (1, '2026-03-03'),
(1, '2026-03-05'), (1, '2026-03-06'),
(2, '2026-03-01'), (2, '2026-03-02'),
(2, '2026-03-05'), (2, '2026-03-06'), (2, '2026-03-07'),
(3, '2026-03-10');

-- 题目 6
-- 查询连续登录天数 >= 3 天的用户ID和最长连续天数。
-- 这是经典难题，先理解思路再动手：
--
-- 核心技巧：用 DATE_SUB(login_date, INTERVAL rn DAY) 得到"基准日期"
--   如果某用户连续登录，login_date 减去行号 rn 的结果是同一个日期
--   相同基准日期的行就属于同一段连续登录
--
-- 步骤：
--   1. 先对每个用户的登录日期去重排序，生成行号 rn
--      （模拟行号：用子查询统计比当前日期小的去重日期数量）
--   2. 用 login_date - rn 得到基准日期
--   3. GROUP BY user_id, 基准日期，COUNT(*) 得到连续天数
--   4. HAVING COUNT(*) >= 3
--
-- 提示（分步写）：
-- 第一步：生成行号
--   SELECT user_id, login_date,
--       (SELECT COUNT(DISTINCT login_date) FROM user_login b
--        WHERE b.user_id = a.user_id AND b.login_date <= a.login_date) AS rn
--   FROM user_login a
--   GROUP BY user_id, login_date
--
-- 第二步：基于上面的结果，计算 DATE_SUB(login_date, INTERVAL rn DAY) AS base_date
--
-- 第三步：GROUP BY user_id, base_date，HAVING COUNT(*) >= 3

-- TODO：写在这里（可以分步写，用 CTE 或嵌套子查询都行）


-- ============================================================
-- 第五关：综合压轴题
-- ============================================================

-- 题目 7
-- 查询薪资排名前3的员工，显示姓名、部门、薪资、以及他们的薪资占所在部门总薪资的百分比。
-- 格式：百分比保留2位小数，如 35.50%
-- 提示：
--   1. 先用子查询或 TopN 方法找出全公司薪资前3的员工
--   2. 再关联子查询算出该员工所在部门的总薪资
--   3. 用 CONCAT(ROUND(salary/dept_total*100, 2), '%') 格式化

-- TODO：写在这里


-- ============================================================
-- 参考答案（做完再看！）
-- ============================================================

-- 答案 1
-- SELECT * FROM employee ORDER BY salary DESC LIMIT 3 OFFSET 3;

-- 答案 2
-- SELECT e.* FROM employee e
-- INNER JOIN (SELECT id FROM employee ORDER BY salary DESC LIMIT 3 OFFSET 3) tmp ON e.id = tmp.id
-- ORDER BY e.salary DESC;

-- 答案 3
-- SELECT e.name, e.department, e.hire_date
-- FROM employee e
-- INNER JOIN (
--     SELECT department, MAX(hire_date) AS max_date
--     FROM employee GROUP BY department
-- ) m ON e.department = m.department AND e.hire_date = m.max_date;

-- 答案 4
-- SELECT name, department, hire_date
-- FROM employee e
-- WHERE hire_date = (SELECT MAX(hire_date) FROM employee WHERE department = e.department);

-- 答案 5
-- SELECT e1.name, e1.department, e1.salary
-- FROM employee e1
-- WHERE (
--     SELECT COUNT(*) FROM employee e2
--     WHERE e2.department = e1.department AND e2.salary > e1.salary
-- ) < 2
-- ORDER BY e1.department, e1.salary DESC;

-- 答案 6
-- SELECT user_id, MAX(cnt) AS max_consecutive
-- FROM (
--     SELECT user_id, base_date, COUNT(*) AS cnt
--     FROM (
--         SELECT user_id, login_date,
--             DATE_SUB(login_date, INTERVAL
--                 (SELECT COUNT(DISTINCT login_date) FROM user_login b
--                  WHERE b.user_id = a.user_id AND b.login_date <= a.login_date)
--             DAY) AS base_date
--         FROM user_login a
--         GROUP BY user_id, login_date
--     ) t1
--     GROUP BY user_id, base_date
--     HAVING COUNT(*) >= 3
-- ) t2
-- GROUP BY user_id;

-- 答案 7
-- SELECT e.name, e.department, e.salary,
--     CONCAT(ROUND(e.salary / dt.dept_total * 100, 2), '%') AS salary_pct
-- FROM employee e
-- INNER JOIN (
--     SELECT department, SUM(salary) AS dept_total
--     FROM employee GROUP BY department
-- ) dt ON e.department = dt.department
-- WHERE (
--     SELECT COUNT(*) FROM employee e2 WHERE e2.salary > e.salary
-- ) < 3
-- ORDER BY e.salary DESC;
