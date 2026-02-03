package com.example.dao;

import com.example.model.Transaction;
import com.example.util.DatabaseUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TransactionDAO {

    // 新增：根据用户ID查询交易记录
    public List<Transaction> getTransactionsByUserId(int userId) {
        List<Transaction> transactions = new ArrayList<>();
        String sql = "SELECT * FROM transactions " +
                "WHERE user_id = ? " +  // 按所属用户ID查询
                "ORDER BY transaction_date DESC";  // 按交易时间倒序（最新的在前）

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                Transaction transaction = new Transaction();
                transaction.setId(rs.getInt("id"));
                transaction.setUserId(rs.getInt("user_id"));
                transaction.setAmount(rs.getBigDecimal("amount"));
                transaction.setType(rs.getString("type"));
                transaction.setDescription(rs.getString("description"));
                transaction.setTransactionDate(rs.getTimestamp("transaction_date"));
                transaction.setSerialNumber(rs.getString("serial_number"));
                transaction.setTransactionId(rs.getString("transaction_id"));
                transaction.setSenderId(rs.getInt("sender_id"));
                transaction.setReceiverId(rs.getInt("receiver_id"));

                transactions.add(transaction);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return transactions;
    }

    public boolean addTransaction(Transaction transaction, Connection conn) throws SQLException {
        String sql = "INSERT INTO transactions (user_id, amount, type, description, transaction_date, receiver_id) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, transaction.getUserId()); // 确保user_id有效
            pstmt.setBigDecimal(2, transaction.getAmount());
            pstmt.setString(3, transaction.getType());
            pstmt.setString(4, transaction.getDescription());
            pstmt.setTimestamp(5, transaction.getTransactionDate());
            pstmt.setInt(6, transaction.getReceiverId()); // 收款方ID
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }

    // 已有的重载方法（保持不变）
    public boolean addTransaction(Transaction transaction) {
        try (Connection conn = DatabaseUtil.getConnection()) {
            return addTransaction(transaction, conn);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
