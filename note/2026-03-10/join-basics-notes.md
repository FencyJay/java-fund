## JOIN 全家族

### 核心概念

JOIN 的本质：**按照指定条件，把两张表的行横向拼接成一张宽表。**

### 三种 JOIN 对比

| JOIN 类型 | 左表匹配不上的行 | 右表匹配不上的行 |
|---|---|---|
| INNER JOIN | 丢掉 | 丢掉 |
| LEFT JOIN | 保留，右边填 NULL | 丢掉 |
| RIGHT JOIN | 丢掉 | 保留，左边填 NULL |

### 语法模板

```sql
SELECT  a.列, b.列
FROM    表A a
  JOIN  表B b
    ON  a.关联列 = b.关联列
WHERE   过滤条件;
```

- `JOIN` 单独写等同于 `INNER JOIN`
- `ON` 是拼接条件，`WHERE` 是对拼接后的结果再过滤
- 多表查询必须给表取别名

### SELF JOIN（自连接）

- 不是 SQL 关键字，是一种用法模式
- 同一张表通过不同别名扮演"两个角色"，然后用普通 JOIN 关联
- 典型场景：employee 表的 manager_id 指向同表的 id

```sql
SELECT e.name AS 员工, m.name AS 上级
FROM employee e
  LEFT JOIN employee m ON e.manager_id = m.id;
```

### 行数规律

LEFT JOIN 结果行数：
- 最少 = 左表行数（右表完全匹配不上，全填 NULL）
- 最多 = 左表行数 × 右表行数（笛卡尔积，关联字段全部重复匹配）

### 企业踩坑点

- 数据不一致导致 JOIN 丢行（如"市场销售部" vs "销售部"）
- ON 条件不精确或关联字段有大量重复值会导致行数爆炸
