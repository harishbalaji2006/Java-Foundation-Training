package com.datastructures;

public class Stack {
    private static int top = -1;
    private static String[] stack = new String[10];
    public static boolean isEmpty() {
        if(top == -1) return true;
        return false;
    }
    public static boolean isFull() {
        if(top == stack.length-1) return true;
        return false;
    }
    public static void push(String data) {
        if(!isFull()) stack[++top] = data;
        else System.out.println("Stack Full");
    }
    public static String pop() {
        if(!isEmpty()) {
            String res = stack[top--];
            return res;
        }
        return "";
    }
    public static String peek() {
        if(!isEmpty()) return stack[top];
        else  return "Stack Empty";
    }
    public static void main(String[] args) {
        Stack st = new Stack();
        st.push("Anu");
        st.push("Ravi");
        st.push("Meena");
        st.push("John");
        System.out.println(pop());
        System.out.println(peek());
    }
}
