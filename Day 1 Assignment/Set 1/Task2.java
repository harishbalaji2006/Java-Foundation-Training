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
