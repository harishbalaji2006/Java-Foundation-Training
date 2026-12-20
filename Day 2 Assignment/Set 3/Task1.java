package com.set3;

public class Task1 {
    static class Node {
        String code; Node left, right;
        Node(String code) { this.code = code; }
    }
    static Node insert(Node root, String code) {
        if (root == null) return new Node(code);
        if (code.compareTo(root.code) < 0) {
            root.left = insert(root.left, code);
        }
        else if (code.compareTo(root.code) > 0) {
            root.right = insert(root.right, code);
        }
        return root;
    }
    static boolean search(Node root, String code) {
        if (root == null) return false;
        if (root.code.equals(code)) return true;
        if(code.compareTo(root.code) < 0) return search(root.left, code);
        else return search(root.right, code);
    }
    static int height(Node root) {
        if (root == null) return 0;
        return 1 + Math.max(height(root.left), height(root.right));
    }
    static void inorder(Node n) {
        if (n != null) { inorder(n.left); System.out.print(n.code + " "); inorder(n.right); }
    }
    public static void main(String[] args) {
        String[] hubs = {"HUB50", "HUB30", "HUB70", "HUB20", "HUB40",
                "HUB60", "HUB80", "HUB10", "HUB35", "HUB45"};
        Node root = null;
        for (String hub : hubs) root = insert(root, hub);
        System.out.print("BST inorder: "); inorder(root);
        System.out.println("\nTree height (measured in levels): " + height(root));
        System.out.println("Hub found: " + search(root, "HUB60"));

        Node sortedRoot = null;
        String[] sorted = {"A", "B", "C", "D", "E"};
        for (String hub : sorted) sortedRoot = insert(sortedRoot, hub);
        System.out.println("Height of the tree: " + height(sortedRoot));
        System.out.println("Sorted input creates a skewed tree, making search slower.");
    }
}

Output:-
BST inorder: HUB10 HUB20 HUB30 HUB35 HUB40 HUB45 HUB50 HUB60 HUB70 HUB80 
Tree height (measured in levels): 4
Hub found: true
Height of the sorted tree: 5
Sorted input creates a skewed tree, making search slower.
