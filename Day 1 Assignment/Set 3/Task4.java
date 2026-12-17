package com.set3;

import java.util.*;

public class Task4 {
    static class MyStack {
        int[] a = new int[10];
        int top = -1;
        void push(int x) {
            if (top < a.length - 1) {
                a[++top] = x;
            }
        }
        int pop() {
            return top < 0 ? -1 : a[top--];
        }
    }
    static class MyOueue {
        int[] a = new int[10];
        int front = 0;
        int rear = 0;
        void add(int x) {
            if (rear < a.length) {
                a[rear++] = x;
            }
        }
        int remove() {
            return front == rear ? -1 : a[front++];
        }
    }
    public static void main(String[] args) {
        MyOueue walkIn = new MyOueue();
        walkIn.add(301);
        walkIn.add(302);
        walkIn.add(303);
        System.out.println("Next walk-in token: " + walkIn.remove());
        MyStack history = new MyStack();
        history.push(501);
        history.push(502);
        history.push(503);
        System.out.println("Most recently viewed patient: " + history.pop());
        System.out.println("Queue follows FIFO; stack follows LIFO. Operations take O(1) time.");
    }
}

Output:-
Next walk-in token: 301
Most recently viewed patient: 503
Queue follows FIFO; stack follows LIFO. Operations take O(1) time.
