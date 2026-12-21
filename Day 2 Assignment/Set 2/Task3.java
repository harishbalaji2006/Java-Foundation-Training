package com.set2;

import java.util.*;

public class Task3 {
    static Map<String, List<String>> graph = new LinkedHashMap<>();
    static void add(String from, String to) {
        graph.computeIfAbsent(from, k -> new ArrayList<>()).add(to);
        graph.computeIfAbsent(to, k -> new ArrayList<>());
    }

    static void shortestPath(String start, String target) {
        Queue<String> q = new LinkedList<>();
        Map<String, String> parent = new HashMap<>();
        q.add(start); parent.put(start, null);
        while (!q.isEmpty()) {
            String current = q.remove();
            if (current.equals(target)) break;
            for (String next : graph.get(current))
                if (!parent.containsKey(next)) { parent.put(next, current); q.add(next); }
        }
        if (!parent.containsKey(target)) { System.out.println("No path found."); return; }
        List<String> path = new ArrayList<>();
        for (String at = target; at != null; at = parent.get(at)) path.add(at);
        Collections.reverse(path);
        System.out.println("Shortest path: " + String.join(" -> ", path));
    }

    static boolean cycle(String node, Set<String> visited, Set<String> active) {
        visited.add(node); active.add(node);
        for (String next : graph.get(node)) {
            if (!visited.contains(next) && cycle(next, visited, active)) return true;
            if (active.contains(next)) return true;
        }
        active.remove(node); return false;
    }
    static boolean hasCycle() {
        Set<String> visited = new HashSet<>(), active = new HashSet<>();
        for (String n : graph.keySet())
            if (!visited.contains(n) && cycle(n, visited, active)) return true;
        return false;
    }

    public static void main(String[] args) {
        add("Registration", "Assessment");
        add("Assessment", "Surveyor");
        add("Surveyor", "Settlement");
        add("Registration", "Surveyor");
        add("Assessment", "Settlement");
        shortestPath("Registration", "Settlement");
        System.out.println("Approval process contains a loop? " + hasCycle());
        add("Settlement", "Registration"); // Test loop detection.
        System.out.println("After adding Settlement -> Registration, loop? " + hasCycle());
    }
}


Output:-
Shortest path: Registration -> Assessment -> Settlement
Approval process contains a loop? false
After adding Settlement -> Registration, loop? true
