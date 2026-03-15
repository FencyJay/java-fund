package com.fency.javafundament.generics;

import java.util.ArrayList;
import java.util.List;

/**
 * 第一站：感受"没有泛型的痛" vs "有泛型的爽"
 */
public class WhyGenerics {

    public static void main(String[] args) {
        System.out.println("=== 场景1：没有泛型的原始写法 ===");
        withoutGenerics();

        System.out.println("\n=== 场景2：使用泛型的安全写法 ===");
        withGenerics();
    }

    /**
     * 场景1：不使用泛型（Raw Type）
     * 体验：编译能过，运行会炸
     */
    @SuppressWarnings("all")
    static void withoutGenerics() {
        // 原始类型的 List，什么都能往里塞
        List list = new ArrayList();
        list.add("Java");
        list.add(2025);          // 整数也能塞进去，编译不报错
        list.add(3.14);          // double 也行

        // TODO 1: 用 for 循环遍历 list，把每个元素强转成 String 并打印
        // 提示：(String) list.get(i)
        // 思考：会发生什么？哪个元素会出问题？
        // ============ 在这里写代码 ============
        for (int i = 0; i < list.size(); i++){
            System.out.println((String) list.get(i));
        }

        // ============ 结束 ============
    }

    /**
     * 场景2：使用泛型
     * 体验：编译器帮你挡住错误
     */
    static void withGenerics() {
        // TODO 2: 声明一个 List<String>，然后尝试 add 一个整数 123
        // 提示：List<String> safeList = new ArrayList<>();
        // 观察：IDE 会怎么提示你？编译能过吗？
        // ============ 在这里写代码 ============
        List<String> safeList = new ArrayList<>();
        safeList.add("1");
        safeList.add("2");
        safeList.add("3");
        for (String s : safeList){
            System.out.println(s);
        }



        // ============ 结束 ============

        // TODO 3: 往 safeList 中 add 三个字符串，然后用 for-each 遍历打印
        // 注意：这次你还需要强制类型转换吗？
        // ============ 在这里写代码 ============


        // ============ 结束 ============
    }
}
