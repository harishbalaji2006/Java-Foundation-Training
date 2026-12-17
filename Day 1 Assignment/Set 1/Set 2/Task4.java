package com.set2;

public class Task4 {
    static class Stack {
        int[] a=new int[10];
        int top=-1;
        void push(int x){
            if(top<a.length-1) {
                a[++top]=x;
            }
        }
        int pop(){
            if(top < 0) return -1;
            return a[top--];
        }
    }
    static class Queue {
        int[] a=new int[10];
        int front=0,rear=0;
        void enqueue(int x) {
            if (rear < a.length) {
                a[rear++] = x;
            }
        }
        int dequeue(){
            if(front == rear) return -1;
            return a[front++];
        }
    }
    public static void main(String[] args){
        Queue q=new Queue();
        q.enqueue(101);
        q.enqueue(102);
        q.enqueue(103);
        System.out.println("Next transaction for review: "+q.dequeue());
        Stack st=new Stack();
        st.push(50);
        st.push(75);
        System.out.println("Reverse last adjustment amount: "+st.pop());
        System.out.println("Queue is FIFO; stack is LIFO. Enqueue/dequeue and push/pop are O(1).");
    }
}


Output:-
Next transaction for review: 101
Reverse last adjustment amount: 75
Queue is FIFO; stack is LIFO. Enqueue/dequeue and push/pop are O(1).
