package com.hexaware;
import java.util.*;
public class memo {
    public static void main(String[] args) {
        HashMap<Integer, Integer> memo = new HashMap<>();
        memo.put(0, 0);
        memo.put(1, 1);
        int n = 5;
        for(int i = 2; i < n; i++) {
            memo.put(i,memo.get(i)+memo.get(i-2));
        }
        System.out.println(memo);
    }
}
