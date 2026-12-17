package com.set1;
import java.util.*;
public class Task1 {
    static int[] orderId = {105, 102, 109, 101, 107, 104, 110, 103, 108, 106};
    static int linearSearch(int[] a, int key) {
        for (int i = 0; i < a.length; i++)
            if (a[i] == key) return i;
        return -1;
    }
    static int binarySearch(int[] a, int key) {
        int low = 0, high = a.length - 1;
        while (low <= high) {
            int mid = (low + high) / 2;
            if (a[mid] == key) return mid;
            if (a[mid] < key) low = mid + 1;
            else high = mid - 1;
        }
        return -1;
    }
    public static void main(String[] args) {
        int key = 107;
        System.out.println("Linear search index: " + linearSearch(orderId, key));
        int[] sorted_arr = orderId.clone();
        Arrays.sort(sorted_arr);
        System.out.println("Binary search index: " + binarySearch(sorted_arr, key));
    }
}

Output:-
Linear search index: 4
Binary search index: 6

/*
For 50000 records,
Linear search runs for 50000 times which results in higher complexity. Time Complexity : O(n)
Binary search uses a O(log n) time complexity which results the run time of atmost 16.
*/
