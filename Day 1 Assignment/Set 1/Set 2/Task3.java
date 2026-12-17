package com.set2;

import java.util.*;

public class Task3 {
    static class Transaction {
        String account, merchant; int amount, seconds;
        Transaction(String a, int m, String shop, int s) { 
            account=a; 
            amount=m; 
            merchant=shop; 
            seconds=s; 
        }
        String signature() {
            return account + "|" + amount + "|" + merchant;
        }
    }
    public static void main(String[] args) {
        Transaction[] t = {
                new Transaction("A1",500,"ShopX",100), new Transaction("A2",200,"ShopY",150),
                new Transaction("A1",500,"ShopX",140), new Transaction("A3",700,"ShopZ",220),
                new Transaction("A4",100,"ShopA",300), new Transaction("A2",200,"ShopY",400),
                new Transaction("A5",900,"ShopB",500), new Transaction("A3",700,"ShopZ",260),
                new Transaction("A6",350,"ShopC",600), new Transaction("A7",450,"ShopD",700)
        };
        Map<String, List<Integer>> hm = new HashMap<>();
        for (Transaction x : t) {
            List<Integer> times = hm.get(x.signature());
            boolean duplicate = false;
            if (times != null) {
                for (int oldTime : times)
                    if (Math.abs(x.seconds - oldTime) <= 60) duplicate = true;
            }
            if (duplicate) System.out.println("Duplicate value with timestamp less than 60: " + x.signature());
            if (times == null) { times = new ArrayList<>(); hm.put(x.signature(), times); }
            times.add(x.seconds);
        }
        System.out.println("HashMap groups matching account, amount and merchant; timestamps are checked within 60 seconds.");
        System.out.println("Average processing is O(n) when each signature has a small number of timestamps; space is O(n).");
    }
}

Output:-
Duplicate value with timestamp less than 60: A1|500|ShopX
Duplicate value with timestamp less than 60: A3|700|ShopZ
HashMap groups matching account, amount and merchant; timestamps are checked within 60 seconds.
Average processing is O(n) when each signature has a small number of timestamps; space is O(n).
