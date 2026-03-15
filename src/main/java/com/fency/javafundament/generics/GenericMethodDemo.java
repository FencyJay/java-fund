package com.fency.javafundament.generics;

/**
 * 第三站：泛型方法实战
 * <p>
 * 目标：掌握泛型方法的声明和使用
 */
public class GenericMethodDemo {

    // TODO 1: 写一个泛型方法 printArray
    // 要求：
    //   - 静态方法
    //   - 接收一个任意类型的数组 T[]
    //   - 遍历并打印每个元素，格式：每个元素一行
    //   - 返回值 void
    // 提示：<T> 放在哪里？放在 static 和 void 之间
    // ============ 在这里写代码 ============
    public static <T> void printArray(T[] array) {
        for (T t : array) {
            System.out.println(t);
        }
    }

    // ============ 结束 ============


    // TODO 2: 写一个泛型方法 findFirst
    // 要求：
    //   - 静态方法
    //   - 接收一个数组 T[] 和一个目标值 T target
    //   - 找到数组中第一个 equals(target) 的元素，返回它的索引
    //   - 找不到返回 -1
    //   - 返回值类型 int
    // 提示：比较元素时用 .equals()，不要用 ==
    // ============ 在这里写代码 ============
    public static <T> int findFirst(T[] array, T target) {
        for (int i = 0; i < array.length; i++) {
            if (array[i].equals(target)) {
                return i;
            }
        }
        return -1;
    }

    // ============ 结束 ============


    // TODO 3: 写一个泛型方法 toArray（挑战题）
    // 要求：
    //   - 静态方法
    //   - 接收三个同类型的参数 a, b, c
    //   - 把它们装进一个 Object[] 数组返回
    //   - 返回值类型 Object[]
    // 思考：为什么返回值不能是 T[] ？（这个坑后面"泛型数组"会讲）
    // ============ 在这里写代码 ============
    public static <T> Object[] toArray(T a, T b, T c) {
        return new Object[]{a, b, c};
    }

    // ============ 结束 ============


    public static void main(String[] args) {
        System.out.println("===== TODO 1: printArray =====");
        String[] names = {"Alice", "Bob", "Charlie"};
        Integer[] nums = {10, 20, 30};
        // 调用 printArray 分别打印两个数组
        printArray(names);
        printArray(nums);

        System.out.println("===== TODO 2: findFirst =====");
        // 预期输出：
        //   Bob 的索引: 1
        //   99 的索引: -1
        String a = new String("Bob");
        System.out.println("Bob 的索引: " + findFirst(names, a));

        System.out.println("99 的索引: " + findFirst(nums, 99));

        System.out.println("===== TODO 3: toArray =====");
        // 预期输出：打印 [Java, Python, Go]
        Object[] langs = toArray("Java", "Python", 1);
        for (Object lang : langs) {
            System.out.print(lang + " ");
        }
        System.out.println();
    }
}
