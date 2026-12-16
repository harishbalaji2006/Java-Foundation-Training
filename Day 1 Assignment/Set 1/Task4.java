package com.set1;
import java.util.*;
public class Task4 {
    static class MyStack {
        String[] a = new String[10];
        int top = -1;
        void push(String s) {
            if (top < a.length-1) {
                a[++top] = s;
            }
        }
        String pop() {
           if(top<0){
               return "Stack Empty";
           }
           else {
               return a[top--];
           }
        }
    }
    static class MyQueue {
        String[] a = new String[10];
        int front=0, rear=0;
        void enqueue(String s) {
            if (rear < a.length) {
                a[rear++] = s;
            }
        }
        String dequeue() {
            if(front == rear) {
                return "Queue Empty";
            }
            else {
                rear--;
                return a[front++];
            }
        }
    }
    public static void main(String[] args) {
        MyStack undo = new MyStack();
        undo.push("Change address");
        undo.push("Change quantity");
        System.out.println("Undo: " + undo.pop());
        MyQueue dispatch = new MyQueue();
        dispatch.enqueue("101");
        dispatch.enqueue("102");
        dispatch.enqueue("103");
        System.out.println("Dispatch next: " + dispatch.dequeue());
        Stack<String> st = new Stack<>();
        st.push("101");
        System.out.println("Built-in stack pop: " + st.pop());
        Queue<String> q = new LinkedList<>();
        q.add("201");
        System.out.println("Built-in queue poll: " + q.poll());
        System.out.println("Stack: LIFO; Queue: FIFO. Basic operations are O(1).");
    }
}

Output:-
Undo: Change quantity
Dispatch next: 101
Built-in stack pop: 101
Built-in queue poll: 201
Stack: LIFO; Queue: FIFO. Basic operations are O(1).
