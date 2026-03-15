# 泛型与类型转换 - 学习笔记

## 1. 安全等级

| 转换 | 结果 | 原因 |
|---|---|---|
| `List<String>` → `List<?>` | 安全 ✅ | 通配符只读不写，不会污染 |
| `List<?>` → `List<String>` | 不安全 ⚠️ | unchecked 警告，运行时可能炸 |
| `List<String>` → `List<Object>` | 编译错误 ❌ | 泛型不变性，直接拒绝 |
| `(List<String>) list` 强转 | 编译通过但危险 ⚠️ | 类型擦除后骗过编译器 |

## 2. 为什么强转能编译通过

- 类型擦除后泛型信息消失，`List<String>` 和 `List<Object>` 都是 `List`
- `List` 转 `List` 编译器拦不住
- 但编译器会给 unchecked warning 提醒你

## 3. @SuppressWarnings("unchecked")

- 作用：压制 unchecked 警告，不会让代码变安全
- 使用场景：你能 100% 确定转换安全，但编译器推断不出来
- 看到它就要警觉：要么作者确实知道在干什么，要么在埋雷
