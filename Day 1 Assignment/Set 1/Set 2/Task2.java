package com.set2;

import java.util.*;

public class Task2 {
    static class Transaction {
        String id, date;
        int amt;
        Transaction(String id, String date, int amt) {
            this.id = id;
            this.date = date;
            this.amt = amt;
        }
        public String toString() {
            return id + " " + date + " " + amt;
        }
    }
    static void insertionSort(Transaction[] a) {
        for(int i=1;i<a.length;i++){
            Transaction key=a[i];
            int j=i-1;
            while(j>=0 && a[j].date.compareTo(key.date)>0){
                a[j+1]=a[j];
                j--;
            }
            a[j+1]=key;
        }
    }
    static void mergeSort(Transaction[] a,int l,int r){
        if(l>=r)return; int m=(l+r)/2;
        mergeSort(a,l,m);
        mergeSort(a,m+1,r);
        Transaction[] t=new Transaction[r-l+1];
        int i=l,j=m+1,k=0;
        while(i<=m&&j<=r){
            if (a[i].date.compareTo(a[j].date) <= 0) {
                t[k] = a[i];
                i++;
            } else {
                t[k] = a[j];
                j++;
            }
            k++;
        }
        while(i<=m){
            t[k++]=a[i++];
        }
        while(j<=r){
            t[k++]=a[j++];
        }
        for(i=0;i<t.length;i++){
            a[l+i]=t[i];
        }
    }
    public static void main(String[] args){
        Transaction[] data={new Transaction("T1","2026-10-03",500),new Transaction("T2","2026-10-01",200),
                new Transaction("T3","2026-10-02",700),new Transaction("T4","2026-10-01",300),
                new Transaction("T5","2026-10-05",100),new Transaction("T6","2026-10-04",900),
                new Transaction("T7","2026-10-02",250),new Transaction("T8","2026-10-06",450),
                new Transaction("T9","2026-10-03",600),new Transaction("T10","2026-10-07",800)};
        Transaction[] a=data.clone(),b=data.clone();
        insertionSort(a);mergeSort(b,0,b.length-1);
        System.out.println("Insertion sort: "+Arrays.toString(a));
        System.out.println("Merge sort:     "+Arrays.toString(b));
    }
}

Output;_
Insertion sort: [T2 2026-10-01 200, T4 2026-10-01 300, T3 2026-10-02 700, T7 2026-10-02 250, T1 2026-10-03 500, T9 2026-10-03 600, T6 2026-10-04 900, T5 2026-10-05 100, T8 2026-10-06 450, T10 2026-10-07 800]
Merge sort:     [T2 2026-10-01 200, T4 2026-10-01 300, T3 2026-10-02 700, T7 2026-10-02 250, T1 2026-10-03 500, T9 2026-10-03 600, T6 2026-10-04 900, T5 2026-10-05 100, T8 2026-10-06 450, T10 2026-10-07 800]

/*
Both of the methods are stable because,
Insertion Sort: a[j].date.compareTo(key.date) > 0
It uses strict greater-than (>), not >=. When it encounters an element with the same date as key, it stops shifting, so the earlier transaction stays on the left.

Merge Sort: a[i].date.compareTo(a[j].date) <= 0
It uses less-than-or-equal (<=). When the left half (a[i]) and right half (a[j]) have the same date, it always copies the left element first, preserving the original order.*/
/*
Why stability matters?
In real banking and accounting systems, multiple transactions frequently share the same posting date or timestamp:
Preserving Running Balances & Overdraft Fees: If a customer makes a deposit (T2) and then a withdrawal (T4) on the same day, an unstable sort could swap them (T4 before T2). If a running balance is calculated afterward, the account could falsely appear overdrawn and trigger overdraft fees.
Multi-Key Sorting: If the statement was previously sorted by transaction ID (T1, T2, T3...) or sequence number, a stable sort by date preserves that secondary ordering inside each day automatically.
Consistent Audit Trails: Customers, support agents, and reconciliation scripts expect statements to display transactions in a predictable, repeatable order whenever dates tie.
*/
