package com.set2;

import java.util.*;

public class Task5 {
    public static void main(String[] args) {
        int[] oa = {101, 104, 108, 112, 120};
        int[] ob = {102, 105, 109, 115, 118};
        int[] merged = new int[oa.length + ob.length];
        int i = 0, j = 0, k = 0;
        while (i < oa.length && j < ob.length) {
            if (oa[i] <= ob[j]) merged[k++] = oa[i++];
            else merged[k++] = ob[j++];
        }
        while (i < oa.length) merged[k++] = oa[i++];
        while (j < ob.length) merged[k++] = ob[j++];
        System.out.println("Merged sorted claims: " + Arrays.toString(merged));
    }
}

Output:-
Merged sorted claims: [101, 102, 104, 105, 108, 109, 112, 115, 118, 120]
