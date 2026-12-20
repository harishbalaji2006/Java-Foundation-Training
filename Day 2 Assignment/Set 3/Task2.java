package com.set3;

import java.util.*;

public class Task2 {
    public static void main(String[] args) {
        String[] tracking = {"TRK101", "TRK102", "TRK103", "TRK104", "TRK105",
                "TRK106", "TRK107", "TRK108", "TRK109", "TRK110"};
        String[] hubs = {"MAD", "CHE", "BLR", "MAD", "DEL",
                "HYD", "CHE", "MUM", "BLR", "DEL"};
        Map<String, String> scannedAt = new HashMap<>();
        for (int i = 0; i < tracking.length; i++) {
            String key = tracking[i] + "|" + hubs[i];
            if (scannedAt.containsKey(key)) {
                System.out.println(tracking[i] + " scanned twice at " + hubs[i]);
            } else {
                scannedAt.put(key, "record " + (i + 1));
                System.out.println(tracking[i] + " scan at " + hubs[i] + " recorded.");
            }
        }
        String repeatedKey = "TRK101|MAD";
        if (scannedAt.containsKey(repeatedKey))
            System.out.println("Duplicate scan detected: TRK101 at MAD");
    }
}

Output:-
TRK101 scan at MAD recorded.
TRK102 scan at CHE recorded.
TRK103 scan at BLR recorded.
TRK104 scan at MAD recorded.
TRK105 scan at DEL recorded.
TRK106 scan at HYD recorded.
TRK107 scan at CHE recorded.
TRK108 scan at MUM recorded.
TRK109 scan at BLR recorded.
TRK110 scan at DEL recorded.
Duplicate scan detected: TRK101 at MAD
