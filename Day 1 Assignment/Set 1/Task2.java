package com.set1;

import java.util.*;

public class Task2 {
    static class Order {
        int id; double amount;
        Order(int id, double amount) { this.id = id; this.amount = amount; }
        public String toString() { return id + ":" + amount; }
    }
    static void bubbleSort(Order[] a) {
        for (int i = 0; i < a.length - 1; i++)
            for (int j = 0; j < a.length - 1 - i; j++)
                if (a[j].amount < a[j + 1].amount) {
                    Order t = a[j]; a[j] = a[j + 1]; a[j + 1] = t;
                }
    }
    static void mergeSort(Order[] a, int l, int r) {
        if (l >= r) return;
        int m = (l + r) / 2;
        mergeSort(a, l, m); mergeSort(a, m + 1, r);
        Order[] temp = new Order[r - l + 1];
        int i = l, j = m + 1, k = 0;
        while (i <= m && j <= r)
            temp[k++] = a[i].amount >= a[j].amount ? a[i++] : a[j++];
        while (i <= m) temp[k++] = a[i++];
        while (j <= r) temp[k++] = a[j++];
        for (i = 0; i < temp.length; i++) a[l + i] = temp[i];
    }

    public static void main(String[] args) {
        Order[] data = {new Order(1,500),new Order(2,120),new Order(3,900),
                new Order(4,350),new Order(5,700),new Order(6,250),
                new Order(7,1000),new Order(8,450),new Order(9,600),new Order(10,80)};
        Order[] a = data.clone(), b = data.clone();
        bubbleSort(a);
        mergeSort(b, 0, b.length - 1);
        System.out.println("Bubble sort descending: " + Arrays.toString(a));
        System.out.println("Merge sort descending:  " + Arrays.toString(b));
        Arrays.sort(data, (x,y) -> Double.compare(y.amount, x.amount));
        System.out.println("Built-in sort:          " + Arrays.toString(data));
    }
}

Output:-
Bubble sort descending: [7:1000.0, 3:900.0, 5:700.0, 9:600.0, 1:500.0, 8:450.0, 4:350.0, 6:250.0, 2:120.0, 10:80.0]
Merge sort descending:  [7:1000.0, 3:900.0, 5:700.0, 9:600.0, 1:500.0, 8:450.0, 4:350.0, 6:250.0, 2:120.0, 10:80.0]
Built-in sort:          [7:1000.0, 3:900.0, 5:700.0, 9:600.0, 1:500.0, 8:450.0, 4:350.0, 6:250.0, 2:120.0, 10:80.0]

/*
Initial Array:
[1:500.0, 2:120.0, 3:900.0, 4:350.0, 5:700.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 10:80.0]

Bubble Sort (bubbleSort)
Each pass bubbles the smallest remaining amount to the right end.

Pass 1 (i = 0): [1:500.0, 3:900.0, 4:350.0, 5:700.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 2:120.0, 10:80.0]
(80.0 stays at index 9; 120.0 moves to index 8)

Pass 2 (i = 1): [3:900.0, 1:500.0, 5:700.0, 4:350.0, 7:1000.0, 8:450.0, 9:600.0, 6:250.0, 2:120.0, 10:80.0]
(250.0 moves to index 7)

Pass 3 (i = 2): [3:900.0, 5:700.0, 1:500.0, 7:1000.0, 8:450.0, 9:600.0, 4:350.0, 6:250.0, 2:120.0, 10:80.0]
(350.0 moves to index 6)

Merge Sort (mergeSort)
Recursive divide-and-conquer (m = (l + r) / 2). Below are the first 3 merge steps completed on the left branch:

Merge 1 (indices 0..1): [1:500.0] + [2:120.0] -> [1:500.0, 2:120.0]
Array: [1:500.0, 2:120.0, 3:900.0, 4:350.0, 5:700.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 10:80.0]

Merge 2 (indices 0..2): [1:500.0, 2:120.0] + [3:900.0] -> [3:900.0, 1:500.0, 2:120.0]
Array: [3:900.0, 1:500.0, 2:120.0, 4:350.0, 5:700.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 10:80.0]

Merge 3 (indices 3..4): [4:350.0] + [5:700.0] -> [5:700.0, 4:350.0]
Array: [3:900.0, 1:500.0, 2:120.0, 5:700.0, 4:350.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 10:80.0]

Built-in Sort (Arrays.sort / TimSort)
Because the array length is 10 (below TimSort's MIN_MERGE threshold of 32), Java uses Binary Insertion Sort after finding the initial sorted run ([1:500.0, 2:120.0]):

Pass 1 (insert 3:900.0): [3:900.0, 1:500.0, 2:120.0, 4:350.0, 5:700.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 10:80.0]

Pass 2 (insert 4:350.0): [3:900.0, 1:500.0, 4:350.0, 2:120.0, 5:700.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 10:80.0]

Pass 3 (insert 5:700.0): [3:900.0, 5:700.0, 1:500.0, 4:350.0, 2:120.0, 6:250.0, 7:1000.0, 8:450.0, 9:600.0, 10:80.0]
*/
