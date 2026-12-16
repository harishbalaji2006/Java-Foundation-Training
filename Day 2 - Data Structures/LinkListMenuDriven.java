package com.datastructures;

import java.util.*;

class LinkListMenuDriven {
    static class Node {
        int d;
        Node n;
        Node(int d) {
            this.d = d;
            this.n = null;
        }
    }
    static Node h = null;
    static void insert(int d, int p) {
        Node t = new Node(d);
        if (p == 1) {
            t.n = h;
            h = t;
            return;
        }
        Node c = h;
        for (int i = 1; i < p - 1 && c != null; i++) {
            c = c.n;
        }
        if (c == null) {
            System.out.println("Invalid Position");
            return;
        }
        t.n = c.n;
        c.n = t;
    }
    static void deleteFirst() {
        if (h == null) {
            System.out.println("List is Empty");
            return;
        }
        h = h.n;
    }
    static void deleteEnd() {
        if (h == null) {
            System.out.println("List is Empty");
            return;
        }
        if (h.n == null) {
            h = null;
            return;
        }
        Node c = h;
        while (c.n.n != null) {
            c = c.n;
        }
        c.n = null;
    }
    static void deletePosition(int p) {
        if (h == null) {
            System.out.println("List is Empty");
            return;
        }
        if (p == 1) {
            h = h.n;
            return;
        }
        Node c = h;
        for (int i = 1; i < p - 1 && c != null; i++) {
            c = c.n;
        }
        if (c == null || c.n == null) {
            System.out.println("Invalid Position");
            return;
        }
        c.n = c.n.n;
    }
    static void display() {
        if (h == null) {
            System.out.println("List is Empty");
            return;
        }
        Node c = h;
        while (c != null) {
            System.out.print(c.d + " -> ");
            c = c.n;
        }
        System.out.println("NULL");
    }
    public static void main(String[] args) {
        Scanner s = new Scanner(System.in);
        int ch, d, p;
        do {
            System.out.println("\n1.Insert at Given Position");
            System.out.println("2.Delete at First");
            System.out.println("3.Delete at End");
            System.out.println("4.Delete at Given Position");
            System.out.println("5.Display");
            System.out.println("6.Exit");
            System.out.print("Enter Choice: ");
            ch = s.nextInt();
            switch (ch) {
                case 1:
                    System.out.print("Enter Data: ");
                    d = s.nextInt();
                    System.out.print("Enter Position: ");
                    p = s.nextInt();
                    insert(d, p);
                    break;
                case 2:
                    deleteFirst();
                    break;
                case 3:
                    deleteEnd();
                    break;
                case 4:
                    System.out.print("Enter Position: ");
                    p = s.nextInt();
                    deletePosition(p);
                    break;
                case 5:
                    display();
                    break;
                case 6:
                    System.out.println("Exiting...");
                    break;
                default:
                    System.out.println("Invalid Choice");
            }
        } while (ch != 6);
    }
}
