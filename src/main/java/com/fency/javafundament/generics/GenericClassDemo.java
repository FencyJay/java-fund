package com.fency.javafundament.generics;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 第二站：自己写一个泛型类 Pair —— 存储一对值
 *
 * 目标：一个容器能同时装两个"不同类型"的值
 * 例如：Pair<String, Integer> 存 ("Java", 2025)
 */
public class GenericClassDemo {

    // TODO 1: 定义一个泛型类 Pair<K, V>
    // 要求：
    //   - 两个类型参数 K 和 V
    //   - 两个私有字段 key（类型 K）和 value（类型 V）
    //   - 构造方法接收 K 和 V
    //   - getter 方法：getKey() 和 getValue()
    //   - toString() 返回格式："Pair{key=xxx, value=xxx}"
    // 提示：参考 Box<T> 的写法，只不过这次有两个类型参数
    // ============ 在这里写代码 ============
    @Data
    @NoArgsConstructor
    public static class Pari<K,V>{
        private K key;
        private V value;
        public Pari(K key, V value) {
            this.key = key;
            this.value = value;
        }
        @Override
        public String toString() {
            return "Pair{key=" + key + ", value=" + value + "}";
        }
    }

    // ============ 结束 ============


    public static void main(String[] args) {
        // TODO 2: 创建一个 Pair<String, Integer>，存储 ("Java", 2025)
        // 然后打印 getKey() 和 getValue() 的结果
        // 思考：getKey() 返回的是什么类型？需要强转吗？
        // ============ 在这里写代码 ============
        Pari<String, Integer> stringIntegerPari = new Pari<>();
        stringIntegerPari.setKey("Java");
        stringIntegerPari.setValue(2025);
        System.out.printf(stringIntegerPari.toString());
        // ============ 结束 ============
        System.out.println();
        // TODO 3: 再创建一个 Pair<String, Double>，存储 ("Pi", 3.14159)
        // 打印出来，体会同一个类可以装不同类型组合
        // ============ 在这里写代码 ============
        Pari<String, Double> stringDoublePari = new Pari<>();
        stringDoublePari.setKey("Pi");
        stringDoublePari.setValue(3.14159);
        System.out.println(String.format("key = %s, value = %f", stringDoublePari.getKey(), stringDoublePari.getValue()));
        // ============ 结束 ============

    }
}
