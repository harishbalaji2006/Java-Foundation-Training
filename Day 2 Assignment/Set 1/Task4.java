package com.set1;

public class Task4 {
    public static void main(String[] args) {
        int[] requests = {120, 150, 180, 200, 170, 160, 220, 240, 210, 190};
        int windowSize = 3;
        int sum = 0;
        for (int i = 0; i < windowSize; i++) sum += requests[i];
        int maxSum = sum, bestStart = 0;
        for (int i = windowSize; i < requests.length; i++) {
            sum += requests[i] - requests[i - windowSize];
            if (sum > maxSum) {
                maxSum = sum;
                bestStart = i - windowSize + 1;
            }
        }
        System.out.println("Busiest 3-hour window: hours "
                + (bestStart + 1) + " to " + (bestStart + 3));
        System.out.println("Total requests: " + maxSum);
        System.out.println("Average requests per hour: " + (maxSum / 3.0));
    }
}

Output:-
Busiest 3-hour window: hours 7 to 9
Total requests: 670
Average requests per hour: 223.33333333333334
