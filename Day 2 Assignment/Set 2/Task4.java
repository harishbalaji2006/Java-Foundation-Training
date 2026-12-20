package com.set2;

public class Task4 {
    public static void main(String[] args) {
        int[] claims = {80, 120, 135, 150, 90, 110, 125, 130, 70, 140};
        int longest = 0, current = 0, bestStart = -1, start = -1;
        for (int i = 0; i < claims.length; i++) {
            if (claims[i] > 100) {
                if (current == 0) start = i;
                current++;
                if (current > longest) { longest = current; bestStart = start; }
            } else {
                current = 0;
            }
        }
        System.out.println("Longest consecutive run: " + longest + " days");
        if (longest > 0)
            System.out.println("Sample days " + (bestStart + 1) + " to "
                    + (bestStart + longest));
        else
            System.out.println("No day exceeded 100 claims.");
    }
}

Output:-
Longest consecutive run: 3 days
Sample days 2 to 4
