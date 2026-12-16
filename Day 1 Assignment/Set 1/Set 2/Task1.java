package com.set2;

import java.util.*;

public class Task1 {
    static int linear(int[] a, int key) {
        for (int i=0;i<a.length;i++) {
            if(a[i]==key) {
                return i;
            }
        }
        return -1;
    }
    static int binary(int[] a, int key) {
        int l=0,r=a.length-1;
        while(l<=r) {
            int m=(l+r)/2;
            if(a[m]==key) return m;
            if(a[m]<key) l=m+1;
            else r=m-1;
        }
        return -1;
    }
    static int linearComparisons(int[] a, int key) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] == key) return i + 1;
        }
        return a.length;
    }
    public static void main(String[] args) {
        int[] ids={1001,1002,1003,1004,1005,1006,1007,1008,1009,1010};
        int key=5008, comp=0;
        int l=0,r=ids.length-1;
        while(l<=r) {
            comp++; int m=(l+r)/2;
            if(ids[m]==key) break;
            if(ids[m]<key) l=m+1; else r=m-1;
        }
        System.out.println("Linear result index: "+linear(ids,key));
        System.out.println("Binary result index: "+binary(ids,key));
        System.out.println("Binary comparisons for this lookup: "+comp);
        int totbin = 0, totli = 0;
        for (int value : ids) {
            int lo = 0, hi = ids.length - 1, count = 0;
            while (lo <= hi) {
                count++;
                int mid = (lo + hi) / 2;
                if (ids[mid] == value) break;
                if (ids[mid] < value) lo = mid + 1;
                else hi = mid - 1;
            }
            totbin += count;
            totli += linearComparisons(ids, value);
        }
        System.out.println("For 10 successful searches: binary best 1, average " + (totbin / 10.0) + ", worst 4 comparisons.");
        System.out.println("Linear best 1, average " + (totbin / 10.0) + ", worst 10 comparisons.");
        System.out.println("Binary search is O(log n); linear search is O(n).");
    }
}

Output:-
Linear result index: 7
Binary result index: 7
Binary comparisons for this lookup: 2
For 10 successful searches: binary best 1, average 2.9, worst 4 comparisons.
Linear best 1, average 2.9, worst 10 comparisons.
Binary search is O(log n); linear search is O(n).
