package com.set3;

public class Task4 {
    public static void main(String[] args) {
        int[] parcels = {30, 40, 35, 50, 60, 55, 45, 70, 65, 50};
        int window = 4, sum = 0;
        for (int i = 0; i < window; i++) {
            sum += parcels[i];
        }
        int maxSum = sum, bestStart = 0;
        for (int i = window; i < parcels.length; i++) {
            sum += parcels[i] - parcels[i - window];
            if (sum > maxSum) { 
                maxSum = sum; 
                bestStart = i - window + 1;
            }
        }
        System.out.println("Best 4-hour window: hours " + (bestStart + 1)
                + " to " + (bestStart + window));
        System.out.println("Total parcels: " + maxSum);
        System.out.println("Average parcels per hour: " + (maxSum / (double) window));
    }
}

Output:-
Best 4-hour window: hours 6 to 9
Total parcels: 235
Average parcels per hour: 58.75
