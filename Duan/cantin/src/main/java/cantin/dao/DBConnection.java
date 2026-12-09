package cantin.dao;

import cantin.util.AppConfig;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/** Mở kết nối JDBC tới MySQL (không dùng connection pool để giữ code đơn giản). */
public final class DBConnection {
    private DBConnection() {}

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                AppConfig.get("db.url", "jdbc:mysql://localhost:3306/cantin"),
                AppConfig.get("db.user", "root"),
                AppConfig.get("db.password", ""));
    }
}
