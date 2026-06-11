package com.adidas.tienda.db;

import java.io.BufferedReader;
import java.io.FileReader;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class DbInitializer {
    public static void main(String[] args) {
        String sqlFilePath = "script_bd_tienda_adidas.sql";
        String url = "jdbc:mysql://localhost:3306/?useSSL=false&serverTimezone=America/Bogota&allowPublicKeyRetrieval=true";
        String user = "root";
        String password = "root";

        System.out.println("Iniciando la creación y población de la base de datos...");
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(url, user, password);
                 Statement stmt = conn.createStatement()) {
                
                BufferedReader reader = new BufferedReader(new FileReader(sqlFilePath));
                StringBuilder sql = new StringBuilder();
                String line;
                
                while ((line = reader.readLine()) != null) {
                    // Ignorar comentarios SQL
                    if (line.trim().startsWith("--") || line.trim().startsWith("#") || line.trim().isEmpty()) {
                        continue;
                    }
                    sql.append(line);
                    if (line.trim().endsWith(";")) {
                        String query = sql.toString().replace(";", "").trim();
                        System.out.println("Ejecutando: " + (query.length() > 60 ? query.substring(0, 60) + "..." : query));
                        stmt.execute(query);
                        sql.setLength(0);
                    }
                }
                reader.close();
                System.out.println("¡Base de datos e inicialización cargadas correctamente!");
            }
        } catch (Exception e) {
            System.err.println("Error al inicializar la base de datos:");
            e.printStackTrace();
        }
    }
}
