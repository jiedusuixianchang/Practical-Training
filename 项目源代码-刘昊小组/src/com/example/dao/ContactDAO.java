package com.example.dao;

import com.example.model.Contact;
import com.example.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactDAO {

    public List<Contact> getContactsByUserId(int userId) {
        List<Contact> contacts = new ArrayList<>();

        System.out.println("===== ContactDAO开始查询 =====");
        System.out.println("当前查询的用户ID：" + userId);

        String sql = "SELECT id, user_id, contact_user_id, remark_name, contact_email " +
                "FROM contact WHERE user_id = ?";

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DatabaseUtil.getConnection();
            System.out.println("数据库连接是否成功：" + (conn != null ? "是" : "否"));

            if (conn == null) {
                System.out.println("连接失败，返回空列表");
                return contacts;
            }

            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            System.out.println("执行的SQL：" + sql.replace("?", String.valueOf(userId)));

            rs = pstmt.executeQuery();

            int count = 0;
            while (rs.next()) {
                count++;
                Contact c = new Contact();
                c.setId(rs.getInt("id"));
                // 补充contact_user_id的赋值（关键修复）
                c.setContactUserId(rs.getInt("contact_user_id"));
                c.setRemarkName(rs.getString("remark_name"));
                c.setContactEmail(rs.getString("contact_email"));
                contacts.add(c);
                // 打印完整的联系人信息
                System.out.println("查到第" + count + "个联系人：" +
                        "id=" + c.getId() +
                        "，contact_user_id=" + c.getContactUserId() +
                        "，remarkName=" + c.getRemarkName() +
                        "，邮箱：" + c.getContactEmail());
            }

            System.out.println("查询结束，共查到" + count + "个联系人");

        } catch (SQLException e) {
            System.out.println("查询出错了！错误信息：" + e.getMessage());
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                System.out.println("关闭资源出错：" + e.getMessage());
            }
        }

        return contacts;
    }

    public Contact getContactByUserIdAndContactUserId(int userId, int contactUserId) {
        String sql = "SELECT id, user_id, contact_user_id, remark_name, contact_email " +
                "FROM contact " +
                "WHERE user_id =? AND contact_user_id =?";

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DatabaseUtil.getConnection();
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, userId);
            pstmt.setInt(2, contactUserId);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                Contact contact = new Contact();
                contact.setId(rs.getInt("id"));
                contact.setUserId(rs.getInt("user_id"));
                contact.setContactUserId(rs.getInt("contact_user_id"));
                contact.setRemarkName(rs.getString("remark_name"));
                contact.setContactEmail(rs.getString("contact_email"));
                return contact;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs!= null) rs.close();
                if (pstmt!= null) pstmt.close();
                if (conn!= null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return null;
    }
}
