package com.set3;

import java.util.Arrays;

public class Task1 {
    static int linear(int[] a, int key) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] == key) {
                return i;
            }
        }
        return -1;
    }
    static int binary(int[] a, int key) {
        int l = 0;
        int r = a.length - 1;
        while (l <= r) {
            int m = (l + r) / 2;
            if (a[m] == key) {
                return m;
            }
            if (a[m] < key) {
                l = m + 1;
            } else {
                r = m - 1;
            }
        }
        return -1;
    }
    public static void main(String[] args) {
        int[] pat_id = {210, 205, 209, 201, 208, 203, 207, 204, 206, 202};
        int key = 207;
        int[] sorted = pat_id.clone();
        Arrays.sort(sorted);
        System.out.println("Linear search index: " + linear(pat_id, key));
        System.out.println("Binary search index in sorted data: " + binary(sorted, key));
    }
}

Output:-
Linear search index: 6
Binary search index in sorted data: 6

/*
For a 1000 look-ups,
Linear Search runs for 1000 times as it's Time complexity is O(n)
Binary Search checks for atmost 10 times as it's Time complexity is O(logn) for sorted data.
*/



