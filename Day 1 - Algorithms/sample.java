package com.hexaware;

public class sample {
    public static void main(String[] args) {
        String[] batches = {"WD - M1","WD - E1","WD - E2","CL - E1"};
        String[] courses = {"WebDev","WebDev","WebDev","cloud"};
        String[] sessions = {"Morning","Evening","Evening","Evening"};
        int[] seats = {2,0,6,8};
        String pCourse = "WebDev";
        String pSession = "Evening";
        int maxScore = Integer.MIN_VALUE;
        String bestBatch = null;
        for(int i = 0; i < batches.length; i++){
            int score = 0;
            if(seats[i] == 0) System.out.println("Batch" + batches[i]+" have no seats");
            if(courses[i].equals(pCourse)) score += 3;
            if(sessions[i].equals(pSession)) score += 2;
            if(seats[i] >= 5) score += 1;
            System.out.println("Score of " + batches[i] + " is " + score);
            if(score > maxScore) {
                maxScore = score;
                bestBatch = batches[i];
            }
        }
        if(bestBatch != null) {
            System.out.println("Recommended batch " + bestBatch);
            System.out.println(maxScore);
        }
        else {
            System.out.println("No best batch");
        }
    }
}
