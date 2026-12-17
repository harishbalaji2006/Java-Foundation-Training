package com.set2;

public class Task5 {
    static class Pair {
        int min,max;
        Pair(int a,int b){
            min=a;
            max=b;
        }
    }
    static Pair divide(int[] a,int l,int r){
        if(l==r) return new Pair(a[l],a[l]);
        if(r==l+1) return new Pair(Math.min(a[l],a[r]),Math.max(a[l],a[r]));
        int m=(l+r)/2;
        Pair x=divide(a,l,m),y=divide(a,m+1,r);
        return new Pair(Math.min(x.min,y.min),Math.max(x.max,y.max));
    }
    public static void main(String[] args){
        int[] amounts={500,200,700,100,900,350,450,800,250,600};
        Pair p=divide(amounts,0,amounts.length-1);
        int min=amounts[0],max=amounts[0];
        for(int v:amounts) {
            if(v<min) {
                min=v;
            }
            if(v>max) {
                max=v;
            }
        }
        System.out.println("Divide-and-conquer min: "+p.min+", max: "+p.max);
        System.out.println("Brute-force min: "+min+", max: "+max);
        System.out.println("Both take O(n) time; divide-and-conquer uses O(log n) recursion stack.");
    }
}

Output:-
Divide-and-conquer min: 100, max: 900
Brute-force min: 100, max: 900
Both take O(n) time; divide-and-conquer uses O(log n) recursion stack.
