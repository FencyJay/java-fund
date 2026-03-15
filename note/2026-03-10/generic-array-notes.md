# 泛型数组的坑 - 学习笔记

## 1. 核心问题

- `new T[]` 编译错误，Java 禁止创建泛型数组
- 原因：擦除后 `new T[]` 变成 `new Object[]`，冒充不了真正的 `T[]`

## 2. 根本冲突

- **数组**：运行时知道自己的元素类型（`String[]` 知道只能装 String）
- **泛型**：运行时类型信息已擦除
- 两者机制冲突，所以 Java 直接禁止

## 3. 替代方案

```java
// 方式一：返回 Object[]
public static <T> Object[] toArray(T a, T b, T c) {
    return new Object[]{a, b, c};
}

// 方式二：调用方传入数组（JDK 做法）
list.toArray(new String[0]);
```
