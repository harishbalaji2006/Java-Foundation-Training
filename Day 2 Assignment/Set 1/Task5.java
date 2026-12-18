package com.set1;

import java.util.*;

public class Task5 {
    public static void main(String[] args) {
        int[] order = {10, 20, 30, 40, 50, 60, 70, 80, 90, 100};
        int gift = 100;
        int left = 0, right = order.length - 1;
        System.out.println("Pairs adding to " + gift + ":");
        while (left < right) {
            int sum = order[left] + order[right];
            if (sum == gift) {
                System.out.println(order[left] + "," + order[right]);
                left++; right--;
            } else if (sum < gift) {
                left++;
            } else {
                right--;
            }
        }
    }
}

Output:-
Pairs adding to 100:
10,90
20,80
30,70
40,60
