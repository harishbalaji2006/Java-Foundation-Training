package com.set3;

import java.util.*;

public class Task2 {
    static class Appointment {
        int id;
        int urgency;
        int arrival;
        Appointment(int i, int u, int a) {
            id = i;
            urgency = u;
            arrival = a;
        }
        public String toString() {
            return "P" + id + "(urgency=" + urgency + ",arrival=" + arrival + ")";
        }
    }
    static boolean before(Appointment a, Appointment b) {
        return a.urgency > b.urgency || (a.urgency == b.urgency && a.arrival < b.arrival);
    }
    static void selectionSort(Appointment[] a) {
        for (int i = 0; i < a.length - 1; i++) {
            int best = i;
            for (int j = i + 1; j < a.length; j++) {
                if (before(a[j], a[best])) {
                    best = j;
                }
            }
            if (best != i) {
                Appointment t = a[i];
                a[i] = a[best];
                a[best] = t;
            }
        }
    }
    static void quickSort(Appointment[] a, int low, int high) {
        if (low >= high) {
            return;
        }
        int i = low;
        int j = high;
        Appointment pivot = a[(low + high) / 2];
        while (i <= j) {
            while (before(a[i], pivot)) {
                i++;
            }
            while (before(pivot, a[j])) {
                j--;
            }
            if (i <= j) {
                Appointment t = a[i];
                a[i] = a[j];
                a[j] = t;
                i++;
                j--;
            }
        }
        if (low < j) {
            quickSort(a, low, j);
        }
        if (i < high) {
            quickSort(a, i, high);
        }
    }
    public static void main(String[] args) {
        Appointment[] data = {
                new Appointment(1, 2, 30),
                new Appointment(2, 5, 20),
                new Appointment(3, 3, 10),
                new Appointment(4, 5, 5),
                new Appointment(5, 1, 15),
                new Appointment(6, 4, 25),
                new Appointment(7, 2, 8),
                new Appointment(8, 3, 18),
                new Appointment(9, 4, 12),
                new Appointment(10, 1, 35)
        };
        Appointment[] a = data.clone();
        Appointment[] b = data.clone();
        selectionSort(a);
        quickSort(b, 0, b.length - 1);
        System.out.println("Selection sort: " + Arrays.toString(a));
        System.out.println("Quick sort:     " + Arrays.toString(b));
        System.out.println("Selection sort: O(n^2); quick sort: average O(n log n), worst O(n^2).");
        System.out.println("Selection sort performs at most n-1 swaps; quick sort swaps depend on input.");
    }
}