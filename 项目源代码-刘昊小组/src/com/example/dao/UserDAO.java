package com.example.dao;

import com.example.model.User;
import com.example.util.DatabaseUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.math.BigDecimal;

public class UserDAO {

    // 1. 用户注册方法（不加密密码）
    public boolean registerUser(User user) {
        String sql = "INSERT INTO users (" +
                "username, email, password, pay_password, balance, created_at, updated_at" +
                ") VALUES (?, ?, ?, ?, ?, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            // 直接使用明文密码，不进行加密处理
            pstmt.setString(1, user.getUsername());
            pstmt.setString(2, user.getEmail());
            pstmt.setString(3, user.getPassword()); // 明文存储登录密码
            pstmt.setString(4, user.getPayPassword()); // 明文存储支付密码
            pstmt.setBigDecimal(5, user.getBalance() != null ? user.getBalance() : BigDecimal.ZERO);

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. 通过邮箱查询用户（用于登录）
    public User getUserByEmail(String email) {
        String sql = "SELECT id, username, email, password, pay_password, balance " +
                "FROM users WHERE email = ?";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPassword(rs.getString("password")); // 获取明文密码
                user.setPayPassword(rs.getString("pay_password"));
                user.setBalance(rs.getBigDecimal("balance"));
                return user;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 3. 验证密码（直接比对明文）
    public boolean verifyPassword(String rawPassword, String storedPassword) {
        // 直接比对明文密码
       return rawPassword.equals(storedPassword);
    }

    public BigDecimal getBalanceById(int userId) throws SQLException {
        String sql = "SELECT balance FROM users WHERE id = ?";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DatabaseUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);

            rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getBigDecimal("balance");
            }
            return BigDecimal.ZERO;  // 如果没有查询到，返回0
        } finally {
            // 关闭资源
            if (rs != null) try { rs.close(); } catch (SQLException e) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException e) {}
            if (conn != null) try { conn.close(); } catch (SQLException e) {}
        }
    }
    // 保留其他已实现的方法
    public boolean isEmailExists(String email) {
        String sql = "SELECT COUNT(*) AS count FROM users WHERE email = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, email);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt("count") > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    /**
     * 更新用户余额
     * @param conn 数据库连接（用于事务管理）
     * @param userId 用户ID
     * @param newBalance 新的余额
     * @return 是否更新成功
     */
    public boolean updateUserBalance(Connection conn, int userId, BigDecimal newBalance) throws SQLException {
        String sql = "UPDATE users SET balance = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBigDecimal(1, newBalance);
            pstmt.setInt(2, userId);

            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }

    /**
     * 根据用户ID查询当前余额
     */
    public User getUserById(int userId) {
        try (Connection conn = DatabaseUtil.getConnection()) {
            return getUserById(userId, conn);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    // UserDAO.java中的方法（已有实现可复用）
    public User getUserById(int userId, Connection conn) throws SQLException {
        String sql = "SELECT id, email, username FROM users WHERE id = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setEmail(rs.getString("email")); // 关键：获取邮箱
                user.setUsername(rs.getString("username"));
                return user;
            }
            return null;
        }
    }

    public void updateBalance(int userId, BigDecimal newBalance, Connection conn) throws SQLException {
        String sql = "UPDATE users SET balance = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setBigDecimal(1, newBalance);
            pstmt.setInt(2, userId);
            pstmt.executeUpdate();
        }
    }

public boolean updateBalance(Connection conn, int userId, BigDecimal newBalance) throws SQLException {
    String sql = "UPDATE users SET balance = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?";

    try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
        pstmt.setBigDecimal(1, newBalance);  // 设置BigDecimal类型的余额
        pstmt.setInt(2, userId);             // 设置用户ID

        int affectedRows = pstmt.executeUpdate();
        return affectedRows > 0;  // 如果有受影响的行，返回true表示成功
    }
}

    public boolean updatePassword(String email, String newPassword) {
        String sql = "UPDATE users SET password = ?, updated_at = CURRENT_TIMESTAMP WHERE email = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            // 直接存储新的明文密码
            pstmt.setString(1, newPassword);
            pstmt.setString(2, email);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
