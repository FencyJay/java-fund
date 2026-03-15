# PECS 原则 - 学习笔记

## PECS = Producer Extends, Consumer Super

- **Producer（生产者）**：从容器里取数据 → 用 `extends`
- **Consumer（消费者）**：往容器里放数据 → 用 `super`

## 典型用法

```java
// src 是生产者（取数据）→ extends
// dest 是消费者（放数据）→ super
public static void copy(List<? extends Number> src,
                        List<? super Number> dest) {
    for (Number n : src) {
        dest.add(n);
    }
}
```

## 本质

PECS 不是新知识，是 extends/super 读写规则的口诀：
- extends 能读不能写 → 适合当数据来源（生产者）
- super 能写不能读 → 适合当数据接收方（消费者）
