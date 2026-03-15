# SQL 子查询（Subquery）

## 核心概念

子查询 = **先算一个结果，再拿来给外层查询用**。本质是 SQL 里的"变量"或"临时表"。

## 四类子查询

| 类型 | 返回 | 放在哪 | 核心特征 | 类比 |
|------|------|--------|----------|------|
| 标量子查询 | 1行1列 | WHERE/SELECT/HAVING | `=`、`>`、`<` 接一个值 | 一个变量 |
| 列子查询 | 多行1列 | WHERE + IN/ANY/ALL | 当列表用 | `List<String>` |
| 表子查询 | 多行多列 | FROM（派生表） | 当临时表用，**必须起别名** | 一张 Excel 汇总表 |
| 相关子查询 | 看情况 | WHERE/SELECT | 子查询里**引用外层表的列** | 嵌套 for 循环 |

## 关键规则

### WHERE 不能用聚合函数
- SQL 执行顺序：`FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY`
- WHERE 在 GROUP BY 之前，此时还没分组，聚合函数无法计算
- **WHERE 过滤行，HAVING 过滤组。聚合函数只能出现在 HAVING、SELECT、ORDER BY 里**

### 标量子查询必须返回 1 行 1 列
- 用 `=`、`>`、`<` 时，右边子查询必须只返回一个值
- 返回多行会报错：`ERROR 1242: Subquery returns more than 1 row`
- 如果子查询可能返回多行，换成 IN、ANY、ALL

### ANY/ALL 等价关系
| 写法 | 等价于 |
|------|--------|
| `> ANY (子查询)` | `> MIN(子查询结果)` |
| `< ANY (子查询)` | `< MAX(子查询结果)` |
| `> ALL (子查询)` | `> MAX(子查询结果)` |
| `< ALL (子查询)` | `< MIN(子查询结果)` |

实际开发 95% 用 IN，ANY/ALL 少见，直接写 MIN/MAX 更直观。

### 派生表必须有别名
- MySQL 强制要求 FROM 后的子查询必须起别名
- 不写报错：`ERROR 1248: Every derived table must have its own alias`

### 快速判断普通 vs 相关子查询
- **看子查询里有没有外层表的别名**
- 有 → 相关子查询（每行重新执行）
- 没有 → 普通子查询（只执行一次）

## 生产级最佳实践

1. **HAVING 后面能接子查询**——能用 HAVING 解决的别套派生表
2. **相关子查询通常可以改写成 JOIN + 派生表**——生产环境优先用 JOIN（只执行 1 次 vs N 次）
3. **MySQL 优化器会尝试优化子查询为 JOIN，但别赌**——自己写清楚更可靠
