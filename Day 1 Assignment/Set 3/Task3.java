package com.set3;

import java.util.*;

public class Task3 {
    static class Booking {
        int patientId;
        String slot;
        Booking(int p, String s) {
            patientId = p;
            slot = s;
        }
        String key() {
            return patientId + "|" + slot;
        }
    }
    public static void main(String[] args) {
        Booking[] b = {
                new Booking(101, "09:00"),
                new Booking(102, "09:00"),
                new Booking(103, "09:30"),
                new Booking(101, "09:00"),
                new Booking(104, "10:00"),
                new Booking(105, "10:30"),
                new Booking(102, "09:00"),
                new Booking(106, "11:00"),
                new Booking(107, "11:30"),
                new Booking(108, "12:00")
        };
        Set<String> booked = new HashSet<>();
        for (Booking x : b) {
            if (!booked.add(x.key())) {
                System.out.println("Double booking: " + x.key());
            }
        }
        System.out.println("HashSet lookup/insert is O(1) average; space is O(n).");
        System.out.println("A list scan for every booking can take O(n^2) overall.");
    }
}

Output:-
Double booking: 101|09:00
Double booking: 102|09:00
HashSet lookup/insert is O(1) average; space is O(n).
A list scan for every booking can take O(n^2) overall.
