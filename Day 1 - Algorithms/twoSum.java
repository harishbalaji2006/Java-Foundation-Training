package com.hexaware;

public class twoSum {
    public static void main(String[] args) {
        int[] arr = {2, 5, 3, 7, 9, 2};
        int target = 10;
        int count = 0;
        for (int i = 0; i < arr.length; i++) {
            for (int j = i + 1; j < arr.length; j++) {
                for (int k = j + 1; k < arr.length; k++) {
                    if (arr[i] + arr[j] + arr[k] == target) {
                        System.out.print(arr[i] + arr[j] + arr[k]);
                        count++;
                    }
                }
            }
        }
        if (count == 0) System.out.println("No Pairs");
        System.out.println(count);
    }
}