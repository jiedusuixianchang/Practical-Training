package com.example.dao;

import com.example.model.Request;
import com.example.util.DatabaseUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {

    // 创建新的打款请求
    public boolean addRequest(Request request, Connection conn) throws SQLException {
        String sql = "INSERT INTO request (requester_id, target_user_id, amount, description, status, created_at) " +
                "VALUES (?, ?, ?, ?, 'PENDING', NOW())";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, request.getRequesterId());
            pstmt.setInt(2, request.getTargetUserId());
            pstmt.setBigDecimal(3, request.getAmount());
            pstmt.setString(4, request.getDescription());

            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }

    // 获取用户发起的请求
    public List<Request> getRequestsByRequesterId(int requesterId) throws SQLException {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM request WHERE requester_id = ? ORDER BY created_at DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, requesterId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Request request = new Request();
                    request.setId(rs.getInt("id"));
                    request.setRequesterId(rs.getInt("requester_id"));
                    request.setTargetUserId(rs.getInt("target_user_id"));
                    request.setAmount(rs.getBigDecimal("amount"));
                    request.setDescription(rs.getString("description"));
                    request.setStatus(rs.getString("status"));
                    request.setCreatedAt(rs.getTimestamp("created_at"));
                    request.setUpdatedAt(rs.getTimestamp("updated_at"));

                    requests.add(request);
                }
            }
        }

        return requests;
    }

    // 获取用户收到的请求
    public List<Request> getRequestsByTargetUserId(int targetUserId) throws SQLException {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM request WHERE target_user_id = ? ORDER BY created_at DESC";

        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, targetUserId);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    Request request = new Request();
                    request.setId(rs.getInt("id"));
                    request.setRequesterId(rs.getInt("requester_id"));
                    request.setTargetUserId(rs.getInt("target_user_id"));
                    request.setAmount(rs.getBigDecimal("amount"));
                    request.setDescription(rs.getString("description"));
                    request.setStatus(rs.getString("status"));
                    request.setCreatedAt(rs.getTimestamp("created_at"));
                    request.setUpdatedAt(rs.getTimestamp("updated_at"));

                    requests.add(request);
                }
            }
        }

        return requests;
    }

    // 更新请求状态
    public boolean updateRequestStatus(int requestId, String status, Connection conn) throws SQLException {
        String sql = "UPDATE request SET status = ?, updated_at = NOW() WHERE id = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setString(1, status);
            pstmt.setInt(2, requestId);

            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
        }
    }

    // 根据ID获取请求
    public Request getRequestById(int requestId, Connection conn) throws SQLException {
        String sql = "SELECT * FROM request WHERE id = ?";

        try (PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, requestId);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    Request request = new Request();
                    request.setId(rs.getInt("id"));
                    request.setRequesterId(rs.getInt("requester_id"));
                    request.setTargetUserId(rs.getInt("target_user_id"));
                    request.setAmount(rs.getBigDecimal("amount"));
                    request.setDescription(rs.getString("description"));
                    request.setStatus(rs.getString("status"));
                    request.setCreatedAt(rs.getTimestamp("created_at"));
                    request.setUpdatedAt(rs.getTimestamp("updated_at"));

                    return request;
                }
            }
        }

        return null;
    }
}
