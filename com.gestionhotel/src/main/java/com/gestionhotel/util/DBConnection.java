package com.gestionhotel.util;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/hotel_royal";
    private static final String USER = "root";
    private static final String PASSWORD = "Kendji64@";

    public static Connection getConnection() {
        Connection connection = null;
        try {
            // Chaje Driver a
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Kreye koneksyon an
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Koneksyon an fèt ak siksè!");
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return connection;
    }
}