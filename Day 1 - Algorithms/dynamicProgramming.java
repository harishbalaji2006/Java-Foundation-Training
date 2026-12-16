package com.hexaware;

public class dynamicProgramming {
    static int fib(int n) {
        if (n == 0 || n == 1) {
            return n;
        }
        int[] dp = new int[n];
        dp[0] = 0;
        dp[1] = 1;
        for (int i = 2; i < n; i++) {
            dp[i] = dp[i - 1] + dp[i - 2];
        }
        return dp[n - 1];
    }
    static int fib2(int n) {
        if (n < 2) {
            return n;
        }
        return fib2(n - 1) + fib2(n - 2);
    }
    public static void main(String[] args) {
        int res =  fib(5);
        int res2 =  fib2(6);
        System.out.println(res);
        System.out.println(res2);
    }
}
