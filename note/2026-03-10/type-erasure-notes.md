# 类型擦除（Type Erasure） - 学习笔记

## 1. 本质

- 泛型是**编译期语法糖**，编译后类型参数被擦除
- 运行时（JVM 中）不存在泛型信息
- `List<String>` 和 `List<Integer>` 在运行时是同一个类 `ArrayList`

## 2. 擦除规则

| 你写的 | 擦除后 |
|---|---|
| `T`（无边界） | `Object` |
| `T extends Number` | `Number` |
| `List<String>` | `List` |
| `Pair<K, V>` | `Pair`（K→Object, V→Object） |

## 3. 编译器的工作

- **编译时**：检查类型安全，确保类型匹配
- **编译后**：自动插入强制类型转换（cast）
- 等价过程：`String s = box.get()` → `String s = (String) box.get()`

## 4. 类型擦除导致的限制

| 不能做 | 原因 |
|---|---|
| `new T()` | 擦除后不知道造什么对象 |
| `new T[]` | 擦除后不知道造什么类型的数组 |
| `instanceof T` | 运行时 T 已不存在 |
| `T.class` | 运行时没有 T 的类信息 |

## 5. 为什么泛型不能用基本类型

- 擦除后 T 变成 Object
- 基本类型（int, double 等）不是 Object 的子类
- 所以必须用包装类：`int` → `Integer`
