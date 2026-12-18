package com.set1;

import java.util.*;

public class Task2 {
    static class Entry {
        String key;
        String value;
        Entry next;
        Entry(String key, String value) {
            this.key = key;
            this.value = value;
        }
    }
    static class ChainedHashTable {
        Entry[] table = new Entry[5];
        int index(String key) {
            return Math.abs(key.hashCode()) % table.length;
        }
        void put(String key, String value) {
            int i = index(key);
            Entry current = table[i];
            while (current != null) {
                if (current.key.equals(key)) { current.value = value; return; }
                current = current.next;
            }
            Entry entry = new Entry(key, value);
            entry.next = table[i];
            table[i] = entry;
        }
        String get(String key) {
            Entry current = table[index(key)];
            while (current != null) {
                if (current.key.equals(key)) return current.value;
                current = current.next;
            }
            return null;
        }
        void showCollisions() {
            System.out.println("Bucket indexes:");
            for (int i = 0; i < table.length; i++) {
                System.out.print(i + ": ");
                Entry e = table[i];
                while (e != null) { System.out.print(e.key + " -> "); e = e.next; }
                System.out.println("null");
            }
        }
    }
    public static void main(String[] args) {
        String[] skus = {"SKU101", "SKU102", "SKU103", "SKU104", "SKU105",
                "SKU106", "SKU107", "SKU108", "SKU109", "SKU110"};
        String[] products = {"Phone", "Book", "Shirt", "Table", "Ball",
                "Toy", "Shoes", "Rice", "Watch", "Bag"};
        ChainedHashTable custom = new ChainedHashTable();
        HashMap<String, String> map = new HashMap<>();
        for (int i = 0; i < 10; i++) {
            custom.put(skus[i], products[i]);
            map.put(skus[i], products[i]);
        }
        custom.showCollisions();
        System.out.println("Custom table lookup SKU105: " + custom.get("SKU105"));
        System.out.println("HashMap lookup SKU105: " + map.get("SKU105"));
    }
}

Output:-
Bucket indexes:
0: SKU108 -> SKU103 -> null
1: SKU107 -> SKU102 -> null
2: SKU110 -> SKU106 -> SKU101 -> null
3: SKU105 -> null
4: SKU109 -> SKU104 -> null
Custom table lookup SKU105: Ball
HashMap lookup SKU105: Ball

/*
Explanation:-
CustomHashTable: Summing ASCII values (sum += key.charAt(i)) causes massive clustering. For SKU-000000 through SKU-099999, 
almost all 100,000 strings land inside a narrow range of ~50 buckets instead of spreading across all 100,000. 
Each lookup degrades into a linear scan of thousands of nodes ($O(k)$).

Builtin HashMap: Uses String.hashCode() plus an extra bit-mixing step. This spreads sequential SKUs uniformly across the entire array.
*/
