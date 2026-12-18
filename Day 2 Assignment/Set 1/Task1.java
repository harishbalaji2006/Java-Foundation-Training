package com.set1;

public class Task1 {
    static class Node {
        String data;
        Node left, right;
        Node(String data) { this.data = data; }
    }
    static Node insert(Node root, String value) {
        if (root == null) return new Node(value);
        if (value.compareToIgnoreCase(root.data) < 0)
            root.left = insert(root.left, value);
        else if (value.compareToIgnoreCase(root.data) > 0)
            root.right = insert(root.right, value);
        return root;
    }
    static boolean search(Node root, String value) {
        if (root == null) return false;
        if (root.data.equalsIgnoreCase(value)) return true;
        return value.compareToIgnoreCase(root.data) < 0
                ? search(root.left, value) : search(root.right, value);
    }
    static void inorder(Node root) {
        if (root != null) {
            inorder(root.left);
            System.out.print(root.data + " ");
            inorder(root.right);
        }
    }
    static void preorder(Node root) {
        if (root != null) {
            System.out.print(root.data + " ");
            preorder(root.left);
            preorder(root.right);
        }
    }
    static void postorder(Node root) {
        if (root != null) {
            postorder(root.left);
            postorder(root.right);
            System.out.print(root.data + " ");
        }
    }
    public static void main(String[] args) {
        String[] categories = {"Electronics", "Books", "Clothing", "Beauty",
                "Furniture", "Sports", "Toys", "Groceries", "Footwear", "Jewellery"};
        Node root = null;
        for (String category : categories) root = insert(root, category);
        System.out.print("Inorder: "); inorder(root);
        System.out.print("\nPreorder: "); preorder(root);
        System.out.print("\nPostorder: "); postorder(root);
        System.out.println("\nSearch 'Sports': " + search(root, "Sports"));
        System.out.println("Search 'Pharmacy': " + search(root, "Pharmacy"));
    }
}

Output:-
Inorder: Beauty Books Clothing Electronics Footwear Furniture Groceries Jewellery Sports Toys 
Preorder: Electronics Books Beauty Clothing Furniture Footwear Sports Groceries Jewellery Toys 
Postorder: Beauty Clothing Books Footwear Jewellery Groceries Toys Sports Furniture Electronics 
Search 'Sports': true
Search 'Pharmacy': false
