package com.set2;

public class Task1 {
    static class Node {
        int id; Node left, right;
        Node(int id) {
            this.id = id;
        }
    }
    static Node insert(Node root, int id) {
        if (root == null) return new Node(id);
        if (id < root.id) root.left = insert(root.left, id);
        else if (id > root.id) root.right = insert(root.right, id);
        return root;
    }
    static boolean search(Node root, int id) {
        if (root == null) return false;
        if (root.id == id) return true;
        return id < root.id ? search(root.left, id) : search(root.right, id);
    }
    static void inorder(Node n) {
        if (n != null) {
            inorder(n.left);
            System.out.print(n.id + " ");
            inorder(n.right);
        }
    }
    static void preorder(Node n) {
        if (n != null) {
            System.out.print(n.id + " ");
            preorder(n.left);
            preorder(n.right); }
    }
    static void postorder(Node n) {
        if (n != null) {
            postorder(n.left);
            postorder(n.right);
            System.out.print(n.id + " "); }
    }
    public static void main(String[] args) {
        int[] claims = {105, 102, 108, 101, 104, 107, 110, 103, 106, 109};
        Node root = null;
        for (int id : claims) root = insert(root, id);
        System.out.print("Inorder (sorted): "); inorder(root);
        System.out.print("\nPreorder: "); preorder(root);
        System.out.print("\nPostorder: "); postorder(root);
        System.out.println("\nID found: " + search(root, 107));
        System.out.println("ID found: " + search(root, 999));
    }
}

Output;-
Inorder (sorted): 101 102 103 104 105 106 107 108 109 110 
Preorder: 105 102 101 104 103 108 107 106 110 109 
Postorder: 101 103 104 102 106 107 109 110 108 105 
ID found: true
ID found: false
