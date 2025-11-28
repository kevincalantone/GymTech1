package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConectaBanco {

    public static Connection conectar() {
        Connection conn = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            String url = "jdbc:mysql://localhost:3306/gymdb"
                        + "?useSSL=false"
                        + "&allowPublicKeyRetrieval=true"
                        + "&serverTimezone=America/Sao_Paulo";

            conn = DriverManager.getConnection(url, "root", "");

        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("ERRO NA CONEXÃO: " + e.getMessage());
        }

        return conn;
    }
}
