package com.set3;

public class Task5 {
    public static void main(String[] args) {
        String route = "MAD-CHE-BLR-CHE-MAD";
        String[] arr = route.split("-");
        int left = 0, right = arr.length - 1;
        boolean isPal = true;
        while (left < right) {
            if(!arr[left].equalsIgnoreCase(arr[right])) {
                isPal = false;
            }
            left++;
            right--;
        }
        System.out.println("The Given route: " + route);
        if(isPal) System.out.println("The route is Palindrome");
        else System.out.println("The route is not Palindrome");
    }
}

Output:-
The Given route: MAD-CHE-BLR-CHE-MAD
The route is Palindrome
