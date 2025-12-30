package com.event.util;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class FileUtil {

    // Simple synchronization lock objects for each file type could be better, but
    // for simplicity method level synch is fine.

    public static synchronized List<String> readFile(String filePath) throws IOException {
        List<String> lines = new ArrayList<>();
        File file = new File(filePath);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            file.createNewFile();
            return lines;
        }

        try (BufferedReader br = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = br.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    lines.add(line);
                }
            }
        }
        return lines;
    }

    public static synchronized void appendToFile(String filePath, String data) throws IOException {
        File file = new File(filePath);
        if (!file.exists()) {
            file.getParentFile().mkdirs();
            file.createNewFile();
        }

        try (BufferedWriter bw = new BufferedWriter(new FileWriter(file, true))) {
            bw.write(data);
            bw.newLine();
        }
    }

    public static synchronized void rewriteFile(String filePath, List<String> dataLines) throws IOException {
        File file = new File(filePath);
        // Overwrite mode
        try (BufferedWriter bw = new BufferedWriter(new FileWriter(file, false))) {
            for (String line : dataLines) {
                bw.write(line);
                bw.newLine();
            }
        }
    }
}
