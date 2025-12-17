package koneksi;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class KoneksiDB {
    public static Connection getKoneksi() {
        Connection k = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Perhatikan nama databasenya: db_diary
            k = DriverManager.getConnection("jdbc:mysql://localhost:3306/db_diary", "root", "");
        } catch (Exception e) {
            System.out.println("Error Koneksi: " + e.getMessage());
        }
        return k;
    }
}