package com.set1;

import java.util.*;

public class Task5 {
    static int greedy(int[] coins, int amount) {
        int count=0;
        for (int i=coins.length-1; i>=0; i--) {
            count += amount / coins[i];
            amount %= coins[i];
        }
        return amount == 0 ? count : -1;
    }
    static int dynamicProgramming(int[] coins, int amount) {
        int[] dp = new int[amount+1];
        Arrays.fill(dp, amount+1); dp[0]=0;
        for (int x=1; x<=amount; x++)
            for (int coin: coins)
                if (coin<=x) dp[x]=Math.min(dp[x], dp[x-coin]+1);
        return dp[amount] > amount ? -1 : dp[amount];
    }
    public static void main(String[] args) {
        int[] usual = {1,5,10,20,50,100};
        System.out.println("Refund 150 using standard denominations: " + greedy(usual,150) + " coins/notes");
        int[] fail = {1,3,4};
        System.out.println("Greedy for amount 6 with [1,3,4]: " + greedy(fail,6));
        System.out.println("DP minimum for amount 6: " + dynamicProgramming(fail,6));
        System.out.println("Greedy can fail for some denomination systems; DP guarantees minimum. DP: O(amount * coins) time.");
    }
}
