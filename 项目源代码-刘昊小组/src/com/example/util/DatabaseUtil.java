package com.example.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DatabaseUtil {
    private static final Logger logger = Logger.getLogger(DatabaseUtil.class.getName());

    // 数据库连接信息
    private static final String URL = "jdbc:mysql://localhost:3306/money?allowPublicKeyRetrieval=true&useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "msty1944";

    // 加载数据库驱动
    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            logger.log(Level.INFO, "数据库驱动加载成功");
        } catch (ClassNotFoundException e) {
            logger.log(Level.SEVERE, "数据库驱动加载失败", e);
            throw new RuntimeException("数据库驱动加载失败", e);
        }
    }

    // 获取数据库连接
    public static Connection getConnection() throws SQLException {
        Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
        logger.log(Level.INFO, "获取数据库连接成功: " + conn);
        return conn;
    }

    // 关闭数据库连接
    public static void closeConnection(Connection conn) {
        if (conn != null) {
            try {
                if (!conn.isClosed()) {
                    conn.close();
                    logger.log(Level.INFO, "数据库连接已关闭");
                }
            } catch (SQLException e) {
                logger.log(Level.SEVERE, "关闭数据库连接失败", e);
            }
        }
    }
}
