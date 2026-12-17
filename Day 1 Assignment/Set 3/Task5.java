package com.set3;

import java.util.*;

public class Task5 {

    static class Slot {
        String name;
        int start;
        int end;

        Slot(String n, int s, int e) {
            name = n;
            start = s;
            end = e;
        }
        public String toString() {
            return name + "[" + start + "-" + end + "]";
        }
    }
    static int dpSchedule(Slot[] input) {
        Slot[] a = input.clone();
        Arrays.sort(a, Comparator.comparingInt(x -> x.end));
        int n = a.length;
        int[] dp = new int[n + 1];
        for (int i = 1; i <= n; i++) {
            int compatible = 0;
            for (int j = i - 1; j >= 1; j--) {
                if (a[j - 1].end <= a[i - 1].start) {
                    compatible = j;
                    break;
                }
            }
            dp[i] = Math.max(dp[i - 1], 1 + dp[compatible]);
        }
        return dp[n];
    }
    static int greedySchedule(Slot[] input) {
        Slot[] a = input.clone();
        Arrays.sort(a, Comparator.comparingInt(x -> x.end));
        int count = 0;
        int lastEnd = -1;
        for (Slot s : a) {
            if (s.start >= lastEnd) {
                count++;
                lastEnd = s.end;
            }
        }
        return count;
    }
    public static void main(String[] args) {
        Slot[] slots = {
                new Slot("A", 1, 3),
                new Slot("B", 2, 5),
                new Slot("C", 3, 4),
                new Slot("D", 4, 7),
                new Slot("E", 5, 8),
                new Slot("F", 6, 9),
                new Slot("G", 8, 10),
                new Slot("H", 9, 11),
                new Slot("I", 10, 12),
                new Slot("J", 11, 13)
        };
        System.out.println("Maximum appointments using DP: " + dpSchedule(slots));
        System.out.println("Maximum appointments using greedy: " + greedySchedule(slots));
        System.out.println("For maximizing the count of non-overlapping appointments, earliest-finish greedy is optimal.");
        System.out.println("This DP solution is O(n^2); sorting adds O(n log n).");
    }
}

Output:-
Maximum appointments using DP: 5
Maximum appointments using greedy: 5
For maximizing the count of non-overlapping appointments, earliest-finish greedy is optimal.
This DP solution is O(n^2); sorting adds O(n log n).
