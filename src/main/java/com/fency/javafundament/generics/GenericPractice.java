package com.fency.javafundament.generics;

import java.util.ArrayList;
import java.util.List;

/**
 * 第十站：泛型综合实战
 *
 * 实现一个简易的泛型"过滤器"工具
 */
public class GenericPractice {

    // TODO 1: 定义一个泛型接口 Predicate<T>
    // 要求：一个方法 boolean test(T item)
    // 用途：判断一个元素是否满足条件
    // ============ 在这里写代码 ============
    interface Predicate<T>{
        boolean test(T item);
    }


    // ============ 结束 ============


    // TODO 2: 写一个泛型方法 filter
    // 要求：
    //   - 静态方法
    //   - 参数1：List<? extends T> source（生产者，从里面读数据）
    //   - 参数2：Predicate<T> predicate（判断条件）
    //   - 返回值：List<T>（满足条件的元素组成的新 List）
    // 提示：遍历 source，用 predicate.test() 判断，满足就加入结果 List
    // 思考：source 为什么用 extends？（PECS）
    // ============ 在这里写代码 ============
    public static <T> List<T> filter(List<? extends T> source, Predicate<T> predicate){
        List<T> result = new ArrayList<>();
        for (T t : source) {
            if(predicate.test(t)){
                result.add(t);
            }
        }
        return result;
    }

    // ============ 结束 ============


    // TODO 3: 写一个泛型方法 copyTo
    // 要求：
    //   - 静态方法
    //   - 参数1：List<? extends T> source（生产者）
    //   - 参数2：List<? super T> dest（消费者）
    //   - 把 source 的所有元素拷贝到 dest
    // 提示：这就是 PECS 的经典应用
    // ============ 在这里写代码 ============

    public static <T> void copyTo(List<? extends T> source, List<? super T> dest){
        for (T t : source) {
            dest.add(t);
        }
    }

    // ============ 结束 ============


    public static void main(String[] args) {

        System.out.println("===== TODO 2: filter =====");
        List<Integer> numbers = List.of(1, 2, 3, 4, 5, 6, 7, 8);

        // 过滤出偶数
        // 预期输出：[2, 4, 6, 8]
        List<Integer> evens = filter(numbers, n -> n % 2 == 0);
        System.out.println("偶数: " + evens);

        // 过滤出大于5的数
        // 预期输出：[6, 7, 8]
        List<Integer> big = filter(numbers, n -> n > 5);
        System.out.println("大于5: " + big);

        List<String> words = List.of("Java", "Go", "Python", "C", "Kotlin");
        // 过滤出长度大于3的单词
        // 预期输出：[Java, Python, Kotlin]
        List<String> longWords = filter(words, w -> w.length() > 3);
        System.out.println("长单词: " + longWords);

        System.out.println("===== TODO 3: copyTo =====");
        List<Integer> src = List.of(10, 20, 30);
        List<Number> dest = new ArrayList<>();
        // 把 Integer 列表拷贝到 Number 列表（PECS）
        // 预期输出：[10, 20, 30]
        copyTo(src, dest);
        System.out.println("拷贝结果: " + dest);
    }
}
