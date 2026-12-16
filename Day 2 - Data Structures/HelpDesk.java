package com.datastructures;

import java.util.*;

public class HelpDesk {
    static void serve_desk(String[] events) {
        Queue<String> q = new LinkedList<>();
        for (String e : events) {
            if (e.equals("serve")) {
                if (q.isEmpty()) {
                    System.out.println("no one waiting");
                } else {
                    System.out.println("serving: " + q.poll());
                }
            } else {
                q.add(e);
                System.out.println("joined: " + e + " | waiting: " + q.size());
            }
        }
        if (!q.isEmpty()) {
            System.out.println("front now: " + q.peek());
        } else {
            System.out.println("no one waiting");
        }
    }
    public static void main(String[] args) {
        String[] events = {"T1", "T2", "serve", "T3", "serve"};
        serve_desk(events);
    }
}
