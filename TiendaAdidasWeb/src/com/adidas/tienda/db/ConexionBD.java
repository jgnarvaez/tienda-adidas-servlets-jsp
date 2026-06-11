package com.adidas.tienda.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionBD {
    // Configuración de la base de datos (fácilmente modificable)
    private static final String URL = "jdbc:mysql://localhost:3306/tienda_adidas?useSSL=false&serverTimezone=America/Bogota&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASSWORD = "root"; // Dejar en blanco o cambiar según la configuración del entorno

    public static Connection getConnection() throws SQLException {
        try {
            // Cargar y registrar el driver JDBC para MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("Error: No se encontró el driver JDBC de MySQL", e);
        }
    }
}
