package com.example.dao;

import com.example.model.RefundRecord;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RefundRecordDAO {

    /**
     * 插入新的退款记录
     */
    public int insert(Connection conn, RefundRecord record) throws SQLException {
        String sql = "INSERT INTO refund_records (user_id, amount, method, status, create_time) " +
                "VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            pstmt.setInt(1, record.getUserId());
            pstmt.setBigDecimal(2, record.getAmount());
            pstmt.setString(3, record.getMethod());
            pstmt.setString(4, record.getStatus());
            pstmt.setTimestamp(5, new Timestamp(record.getCreateTime().getTime()));

            pstmt.executeUpdate();

            // 获取自动生成的ID
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
                return -1;
            }
        }
    }

    /**
     * 根据用户ID查询退款记录
     */
    public List<RefundRecord> getByUserId(Connection conn, int userId) throws SQLException {
        String sql = "SELECT * FROM refund_records WHERE user_id = ? ORDER BY create_time DESC";
        List<RefundRecord> records = new ArrayList<>();

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, userId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    RefundRecord record = new RefundRecord();
                    record.setId(rs.getInt("id"));
                    record.setUserId(rs.getInt("user_id"));
                    record.setAmount(rs.getBigDecimal("amount"));
                    record.setMethod(rs.getString("method"));
                    record.setStatus(rs.getString("status"));
                    record.setCreateTime(rs.getTimestamp("create_time"));
                    record.setCompleteTime(rs.getTimestamp("complete_time"));

                    records.add(record);
                }
            }
        }

        return records;
    }

    /**
     * 更新退款记录状态
     */
    public boolean updateStatus(Connection conn, int recordId, String status) throws SQLException {
        String sql = "UPDATE refund_records SET status = ?, complete_time = ? WHERE id = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setTimestamp(2, new Timestamp(System.currentTimeMillis()));
            pstmt.setInt(3, recordId);

            return pstmt.executeUpdate() > 0;
        }
    }

    /**
     * 根据ID查询退款记录
     */
    public RefundRecord getById(Connection conn, int id) throws SQLException {
        String sql = "SELECT * FROM refund_records WHERE id = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    RefundRecord record = new RefundRecord();
                    record.setId(rs.getInt("id"));
                    record.setUserId(rs.getInt("user_id"));
                    record.setAmount(rs.getBigDecimal("amount"));
                    record.setMethod(rs.getString("method"));
                    record.setStatus(rs.getString("status"));
                    record.setCreateTime(rs.getTimestamp("create_time"));
                    record.setCompleteTime(rs.getTimestamp("complete_time"));

                    return record;
                }
            }
        }

        return null;
    }
}

