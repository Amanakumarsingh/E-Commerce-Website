// package util;
// import java.sql.Connection;
// import java.sql.DriverManager;
// import java.sql.SQLException;
// public class DBConnection {
//     private static final String URL = "jdbc:mysql://localhost:3306/ecommerce?useSSL=false&serverTimezone=UTC";
//     private static final String USER = "root";
//     private static final String PASSWORD = "password"; // Change this to your MySQL password
//     public static Connection getConnection() throws SQLException, ClassNotFoundException {
//         Class.forName("com.mysql.cj.jdbc.Driver");
//         return DriverManager.getConnection(URL, USER, "123456");
//     }
// }   
package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;
        try {
            String host = System.getenv("DB_HOST");
            String port = System.getenv("DB_PORT");
            String dbName = System.getenv("DB_NAME");
            String user = System.getenv("DB_USER");
            String password = System.getenv("DB_PASSWORD");

            String url = "jdbc:mysql://" + host + ":" + port + "/" + dbName
                    + "?useSSL=true&sslMode=REQUIRED&allowPublicKeyRetrieval=true";

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(url, user, password);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return con;
    }
}
