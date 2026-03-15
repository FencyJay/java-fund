# Java 泛型基础 - 学习笔记

## 1. 为什么需要泛型

- Java 5 之前没有泛型，集合存取元素都是 `Object` 类型
- 取出元素必须**强制类型转换**（Cast），转错就抛 `ClassCastException`
- 泛型的核心价值：**把类型检查从运行时提前到编译时**，消灭强转，消灭 ClassCastException

## 2. 泛型类语法

### 基本形式
```java
class Box<T> {
    private T value;
    public void set(T v) { this.value = v; }
    public T get() { return value; }
}
```

### 多类型参数
```java
class Pair<K, V> {
    private K key;
    private V value;
}
```

### 关键术语

| 术语 | 含义 | 例子 |
|------|------|------|
| 类型参数（Type Parameter） | 定义时的占位符 | `class Box<T>` 里的 `T` |
| 类型实参（Type Argument） | 使用时填入的具体类型 | `Box<String>` 里的 `String` |

### 类型参数的限制

- **只能使用引用类型**，不能用基本类型（`int`, `double` 等）
- 原因：类型擦除后 `T` 变成 `Object`，而基本类型不是对象，不在 Object 体系里
- 基本类型需要使用对应的包装类：`int` → `Integer`，`double` → `Double`

### 自动装箱/拆箱的坑

```java
Box<Integer> box = new Box<>();
box.set(42);        // 自动装箱 int → Integer（OK）
int n = box.get();  // 自动拆箱 Integer → int（OK）

// 危险！如果 box 里是 null：
Box<Integer> box2 = new Box<>();
int value = box2.get();  // null 拆箱 → NullPointerException！
```
