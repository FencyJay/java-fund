# 通配符 <?> / extends / super - 学习笔记

## 1. 为什么需要通配符

- 泛型是**不变的（Invariant）**：`List<String>` 不是 `List<Object>` 的子类
- 原因：如果允许，就能往 `List<String>` 里塞 Integer，类型安全崩塌
- 通配符解决了"我想接收不同泛型参数的集合"这个问题

## 2. 三种通配符

| 写法 | 含义 | 读（get） | 写（add） |
|---|---|---|---|
| `List<?>` | 未知类型 | 当 Object 读 | 不能写（除 null） |
| `List<? extends Number>` | Number 或其子类 | 当 Number 读 | 不能写 |
| `List<? super Integer>` | Integer 或其父类 | 只能当 Object 读 | 能写 Integer 及其子类 |

## 3. extends —— 上界通配符

- `<? extends X>` 设定了上界，实际类型是 X 或 X 的子类
- 为读而生：读出来至少是 X 类型
- 不能写：不知道具体是哪个子类，编译器不敢让你放

## 4. super —— 下界通配符

- `<? super X>` 设定了下界，容器的泛型参数必须是 X 或 X 的父类
- 为写而生：能放 X 及 X 的子类（普通多态/向上转型）
- 读出来只能当 Object：因为容器可能是 `List<Object>`

## 5. 区分"容器类型"和"放值"

- `? super Integer` 限制的是容器类型（List 的泛型参数必须 >= Integer）
- add 放值时是普通多态：Integer 的子类能向上转型为 Integer，所以能放
