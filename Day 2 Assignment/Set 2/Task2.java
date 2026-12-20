package com.set2;

import java.util.*;

public class Task2 {
    static String normalize(String value) {
        return value.replaceAll("\\s+", "").toUpperCase();
    }
    public static void main(String[] args) {
        String[] policies = {"POL 100", "pol100", "POL 200", "POL300", "POL 400",
                "POL500", "POL 600", "POL700", "POL 800", "POL900"};
        String[] dates = {"2026-01-01", "2026-01-01", "2026-01-02", "2026-01-03",
                "2026-01-04", "2026-01-05", "2026-01-06", "2026-01-07",
                "2026-01-08", "2026-01-09"};

        Map<String, Integer> seen = new HashMap<>();
        for (int i = 0; i < policies.length; i++) {
            String key = normalize(policies[i]) + "|" + normalize(dates[i]);
            if (seen.containsKey(key)) {
                System.out.println("Duplicate claim found: record " + (i + 1)
                        + " matches record " + seen.get(key));
            } else {
                seen.put(key, i + 1);
                System.out.println("Claim record " + (i + 1) + " is unique.");
            }
        }
    }
}

Ouput:-
Claim record 1 is unique.
Duplicate claim found: record 2 matches record 1
Claim record 3 is unique.
Claim record 4 is unique.
Claim record 5 is unique.
Claim record 6 is unique.
Claim record 7 is unique.
Claim record 8 is unique.
Claim record 9 is unique.
Claim record 10 is unique.

/*
Explanation:-
Approach 1: Separate Chaining
In this approach, each index in the array holds a linked list of key-value pairs. When any collision occurs, 
the key-value pair is added to the linked list at that index number. To retrieve a value, traverse the linked list until we find the desired key.

Approach 2: Open Addressing
In this approach, when a collision occurs, the algorithm searches for an alternative location within the array to place the key-value pair. 
Some common techniques include linear probing, quadratic probing, and double hashing.

Linear Probing: In linear probing, after a collision, search adjacent buckets until an empty spot or the desired element is found. 
If the next bucket is occupied, move to the next one and repeat. Linear probing can lead to clustering.
Quadratic Probing: Quadratic Probing is similar to linear probing but uses quadratic increments (1, 3, 6, 10, 15, …) away from the collision point. 
Quadratic probing helps reduce clustering.
*/
Double Hashing: In double hashing, we use a second hash function to determine the step size for probing. Calculate the next bucket as hash(key) + i * hash2(key). Double hashing provides better distribution than linear or quadratic probing.
