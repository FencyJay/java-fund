package com.fency.javafundament.generics;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

/**
 * 第六站：通配符实战
 *
 * 目标：掌握 <?>、<? extends>、<? super> 的读写规则
 */
public class WildcardDemo {

    // TODO 1: 写一个方法 printAll
    // 要求：
    //   - 接收任意类型的 List（用 <?> 通配符）
    //   - 遍历并打印每个元素
    // 提示：取出来的元素用什么类型接收？
    // ============ 在这里写代码 ============
    public static  void printAll(List<?> list){
        for (Object o : list) {
            System.out.println(o);
        }
    }

    // ============ 结束 ============


    // TODO 2: 写一个方法 sumList
    // 要求：
    //   - 接收 Number 或其子类的 List（用 <? extends Number>）
    //   - 计算所有元素的 double 值之和，返回 double
    // 提示：Number 有一个方法叫 doubleValue()
    // ============ 在这里写代码 ============
    public static double sumList(List<? extends Number> list){
        ArrayList<Number> integers = new ArrayList<>();
        integers.add(1);

        List<? super Integer> collect = new ArrayList<>();




        Number b = list.get(0);

        // collect.add(integers.get(0));


        Double sum = 0.0;
        for (Number number : list){
            sum += number.doubleValue();
        }
        return sum;
    }

    // ============ 结束 ============


    // TODO 3: 写一个方法 addNumbers
    // 要求：
    //   - 接收一个 List<? super Integer>
    //   - 往里面添加 1, 2, 3 三个整数
    // 提示：<? super Integer> 的 List 能写入 Integer
    // ============ 在这里写代码 ============
    public static void addNumbers(List<? super Number> list){
        list.add(1);
        list.add(2);
        list.add(3);

        List<Object> objects = new ArrayList<>();
        objects.add("hello");
        objects.add(123);

    }

    // ============ 结束 ============


    public static void main(String[] args) {

        System.out.println("===== TODO 1: printAll =====");
        // 预期：打印 Alice Bob Charlie，然后打印 1 2 3
        List<String> names = List.of("Alice", "Bob", "Charlie");
        List<Integer> nums = List.of(1, 2, 3);
        printAll(names);
        printAll(nums);

        System.out.println("===== TODO 2: sumList =====");
        // 预期：6.0  然后 6.6
        List<Integer> ints = List.of(1, 2, 3);
        List<Double> doubles = List.of(1.1, 2.2, 3.3);
        System.out.println("整数之和: " + sumList(ints));
        System.out.println("小数之和: " + sumList(doubles));

        System.out.println("===== TODO 3: addNumbers =====");
        // 预期：[1, 2, 3]
        List<Number> numberList = new ArrayList<>();
        addNumbers(numberList);
        System.out.println(numberList);

        // 思考：下面这行能编译通过吗？为什么？
        // 从本质出发，List<? super Integer> 是下界，写入Integer以下都是安全，传递一个 Object 类型给 List<? super Integer> ，那么 ？ 可以正常转为下界 <? super Integer>的含义。
         List<Object> objectList = new ArrayList<>();
         addNumbers(objectList);
        System.out.println(objectList);

    }
}
