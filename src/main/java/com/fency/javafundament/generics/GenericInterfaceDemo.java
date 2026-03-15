package com.fency.javafundament.generics;

import java.util.ArrayList;
import java.util.List;

/**
 * 第四站：泛型接口实战
 *
 * 目标：掌握泛型接口的两种实现方式
 */
public class GenericInterfaceDemo {

    // TODO 1: 定义一个泛型接口 Transformer<T, R>
    // 要求：
    //   - 两个类型参数：T（输入类型）、R（输出类型）
    //   - 一个方法：R transform(T input)
    // 提示：接口的泛型声明和类一样，写在接口名后面
    // ============ 在这里写代码 ============
    interface Transformer<T,R>{
        R transform(T input);
    }

    // ============ 结束 ============


    // TODO 2: 用方式一实现 —— StringToLength
    // 要求：
    //   - 实现 Transformer<String, Integer>
    //   - transform 方法返回字符串的长度
    // 提示：implements 时把 T 和 R 都指定为具体类型
    // ============ 在这里写代码 ============
    static class StringToLength implements Transformer<String,Integer>{
        @Override
        public Integer transform(String input) {
            return input.length();
        }
    }

    // ============ 结束 ============



    // TODO 3: 用方式二实现 —— PassThrough<T>
    // 要求：
    //   - 实现 Transformer<T, T>（输入和输出同类型）
    //   - transform 方法直接返回输入值本身（原样返回）
    // 提示：实现类自己也要声明 <T>
    // ============ 在这里写代码 ============
    static class PassThrough<T> implements Transformer<T,T>{
        @Override
        public T transform(T input) {
            return input;
        }


    }

    // ============ 结束 ============


    public static void main(String[] args) {
        System.out.println("===== TODO 2: StringToLength =====");
        // 预期输出：Hello 的长度: 5
        StringToLength stl = new StringToLength();
        System.out.println("Hello 的长度: " + stl.transform("Hello"));

        System.out.println("===== TODO 3: PassThrough =====");
        // 预期输出：
        //   原样返回: Java
        //   原样返回: 42
        PassThrough<String> pt1 = new PassThrough<>();
        System.out.println("原样返回: " + pt1.transform("Java"));

        PassThrough<Integer> pt2 = new PassThrough<>();
        System.out.println("原样返回: " + pt2.transform(42));
    }
}
