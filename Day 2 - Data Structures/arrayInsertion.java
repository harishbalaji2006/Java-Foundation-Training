package com.datastructures;

import java.util.Arrays;

public class arrayInsertion {
    static void insertAt(int[] list, int index, int value) {
        for (int i = list.length - 1; i >= index + 1; i--) {
            list[i] = list[i - 1];
        }
        list[index] = value;
    }
    public static void main(String[] args) {
        int[] arr = {101, 105, 110, 115, 120, 0};
        insertAt(arr, 2, 108);
        System.out.println(Arrays.toString(arr));
        System.out.println(arr.length);
    }
}
