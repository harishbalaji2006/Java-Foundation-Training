package com.datastructures;

public class LSearch {
    public static void main(String[] args) {
        int[] arr = {1,2,3,4,5,6};
        boolean flag = false;
        for(int i = 0; i < arr.length; i++) {
            if(arr[i] == 2) {
                flag = true;
                System.out.println("Element Found!");
                break;
            }
        }
        if(!flag) {
            System.out.println("Element Not Found!");
        }
    }
}
