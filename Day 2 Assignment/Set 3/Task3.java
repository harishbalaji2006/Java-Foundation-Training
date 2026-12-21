package com.set3;

import java.util.*;

public class Task3 {
    static Map<String, List<String>> graph = new LinkedHashMap<>();
    static void addHub(String hub) { graph.putIfAbsent(hub, new ArrayList<>()); }
    static void addRoute(String from, String to) {
        addHub(from); addHub(to); graph.get(from).add(to);
    }

    static void bfs(String start, String target) {
        Queue<String> q = new LinkedList<>();
        Map<String, String> parent = new HashMap<>();
        q.add(start); parent.put(start, null);
        while (!q.isEmpty()) {
            String current = q.remove();
            if (current.equals(target)) break;
            for (String next : graph.get(current))
                if (!parent.containsKey(next)) { parent.put(next, current); q.add(next); }
        }
        if (!parent.containsKey(target)) { System.out.println("No route found."); return; }
        List<String> path = new ArrayList<>();
        for (String at = target; at != null; at = parent.get(at)) path.add(at);
        Collections.reverse(path);
        System.out.println("Fewest-hop route: " + String.join(" -> ", path));
        System.out.println("Number of hops: " + (path.size() - 1));
    }

    static void dfs(String hub, Set<String> visited) {
        if (!visited.add(hub)) return;
        System.out.print(hub + " ");
        for (String next : graph.get(hub)) dfs(next, visited);
    }

    public static void main(String[] args) {
        String[] hubs = {"MAD", "CHE", "BLR", "HYD", "MUM",
                "DEL", "PUN", "KOL", "CBE", "GOA"};
        for (String hub : hubs) addHub(hub);
        addRoute("MAD", "CHE"); addRoute("MAD", "BLR");
        addRoute("CHE", "HYD"); addRoute("CHE", "CBE");
        addRoute("BLR", "MUM"); addRoute("BLR", "GOA");
        addRoute("HYD", "DEL"); addRoute("MUM", "PUN");
        addRoute("DEL", "KOL");

        bfs("MAD", "KOL");
        System.out.print("Hubs reachable from central depot MAD (DFS): ");
        dfs("MAD", new HashSet<>());
        System.out.println();
        System.out.println("Adjacency list: " + graph);
    }
}

Output:-
Fewest-hop route: MAD -> CHE -> HYD -> DEL -> KOL
Number of hops: 4
Hubs reachable from central depot MAD (DFS): MAD CHE HYD DEL KOL CBE BLR MUM PUN GOA 
Adjacency list: {MAD=[CHE, BLR], CHE=[HYD, CBE], BLR=[MUM, GOA], HYD=[DEL], MUM=[PUN], DEL=[KOL], PUN=[], KOL=[], CBE=[], GOA=[]}
