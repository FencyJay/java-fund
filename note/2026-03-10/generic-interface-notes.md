# 泛型接口 - 学习笔记

## 1. 语法

```java
interface Transformer<T, R> {
    R transform(T input);
}
```

- 泛型声明写在接口名后面，和泛型类一样

## 2. 两种实现方式

| | 方式一：指定具体类型 | 方式二：保持泛型 |
|---|---|---|
| 语法 | `class A implements Converter<Integer>` | `class A<T> implements Converter<T>` |
| 使用场景 | 实现类明确知道处理什么类型 | 实现类仍然通用，不绑定具体类型 |
| 举例 | `StringToLength implements Transformer<String, Integer>` | `PassThrough<T> implements Transformer<T, T>` |

## 3. 常见坑

- 不能裸着实现泛型接口：`class Bad implements Converter` 会编译错误（raw type 警告）
- 要么指定具体类型，要么自己也声明泛型

## 4. Java 常见的泛型接口

- `Comparable<T>` —— 排序比较
- `Iterable<T>` —— 可迭代
- `List<T>` / `Map<K,V>` —— 集合
- `Function<T, R>` —— 函数式接口
