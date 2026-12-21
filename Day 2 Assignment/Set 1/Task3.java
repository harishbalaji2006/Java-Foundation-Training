package com.set1;

import java.util.*;

public class Task3 {
    static Map<String, List<String>> graph = new LinkedHashMap<>();
    static void add(String from, String to) {
        graph.computeIfAbsent(from, k -> new ArrayList<>()).add(to);
        graph.computeIfAbsent(to, k -> new ArrayList<>());
    }
    static void bfsDeploymentOrder() {
        Map<String, Integer> indegree = new HashMap<>();
        for (String node : graph.keySet()) indegree.put(node, 0);
        for (String node : graph.keySet())
            for (String next : graph.get(node)) indegree.put(next, indegree.get(next) + 1);
        Queue<String> queue = new LinkedList<>();
        for (String node : graph.keySet())
            if (indegree.get(node) == 0) queue.add(node);

        List<String> order = new ArrayList<>();
        while (!queue.isEmpty()) {
            String node = queue.remove();
            order.add(node);
            for (String next : graph.get(node)) {
                indegree.put(next, indegree.get(next) - 1);
                if (indegree.get(next) == 0) queue.add(next);
            }
        }
        if (order.size() == graph.size())
            System.out.println("Valid BFS deployment order: " + order);
        else
            System.out.println("No valid deployment order: cycle detected.");
    }
    static void dfsOrder(String node, Set<String> visited) {
        if (!visited.add(node)) return;
        System.out.print(node + " ");
        for (String next : graph.get(node)) dfsOrder(next, visited);
    }
    static boolean hasCycle(String node, Set<String> visited, Set<String> active) {
        visited.add(node); active.add(node);
        for (String next : graph.get(node)) {
            if (!visited.contains(next) && hasCycle(next, visited, active)) return true;
            if (active.contains(next)) return true;
        }
        active.remove(node);
        return false;
    }
    static boolean containsCycle() {
        Set<String> visited = new HashSet<>(), active = new HashSet<>();
        for (String node : graph.keySet())
            if (!visited.contains(node) && hasCycle(node, visited, active)) return true;
        return false;
    }
    public static void main(String[] args) {
        add("Cart", "Pricing");
        add("Pricing", "Inventory");
        add("Inventory", "Payment");
        add("Payment", "Notification");
        add("Cart", "UserService");
        add("UserService", "Notification");
        bfsDeploymentOrder();
        System.out.print("DFS traversal from Cart: ");
        dfsOrder("Cart", new HashSet<>());
        System.out.println();
        System.out.println("Circular dependency? " + containsCycle());
        add("Notification", "Cart");
        System.out.println("After adding Notification -> Cart, circular dependency? "
                + containsCycle());
    }
}


Output:-
Valid BFS deployment order: [Cart, Pricing, UserService, Inventory, Payment, Notification]
DFS traversal from Cart: Cart Pricing Inventory Payment Notification UserService 
Circular dependency? false
After adding Notification -> Cart, circular dependency? true
  
