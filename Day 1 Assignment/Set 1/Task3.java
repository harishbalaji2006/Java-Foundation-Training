package com.set1;

import java.util.*;

public class Task3 {
    static class Order {
        int customerId; int amount; String minute;
        Order(int c, int a, String m) { customerId=c; amount=a; minute=m; }
        String key() { return customerId + "|" + amount + "|" + minute; }
    }

    public static void main(String[] args) {
        Order[] orders = {
                new Order(11,500,"10:01"), new Order(12,300,"10:02"),
                new Order(13,700,"10:03"), new Order(11,500,"10:01"),
                new Order(14,250,"10:04"), new Order(15,900,"10:05"),
                new Order(16,100,"10:06"), new Order(12,300,"10:02"),
                new Order(17,450,"10:07"), new Order(18,600,"10:08")
        };
        Set<String> hs = new HashSet<>();
        for (Order o : orders)
            if (!hs.add(o.key())) System.out.println("Duplicate order: " + o.key());
        System.out.println("Average time: O(n); extra space: O(n).");
    }
}

Output:-
Duplicate order: 11|500|10:01
Duplicate order: 12|300|10:02
Average time: O(n); extra space: O(n).
