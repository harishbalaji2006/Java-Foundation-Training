package com.datastructures;

import java.util.*;

public class ValidParantheses {
    static boolean isValid(String s) {
        char[] arr = new char[s.length()];
        HashMap<Character, Character> hm = new HashMap<>();
        hm.put(')','(');hm.put(']','[');hm.put('}','{');
        int top = -1;
        for (char c : s.toCharArray()) {
            if (c == '(' || c == '[' || c == '{') {
                arr[++top] = c;
            }
            else if (c == ')' || c == ']' || c == '}') {
                if (top == -1) {
                    return false;
                }
                else {
                    char pop = arr[top--];
                    if(pop != hm.get(c)) return false;
                }
            }
        }
        return top == -1;
    }
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        String s = sc.nextLine();
        System.out.println(isValid(s));
    }
}
