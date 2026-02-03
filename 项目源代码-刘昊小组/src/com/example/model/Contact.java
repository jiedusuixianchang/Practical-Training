package com.example.model;

import java.sql.Timestamp;

public class Contact {
    private int id;
    private int userId; // 当前用户ID
    private int contactUserId; // 联系人用户ID
    private String remarkName; // 联系人备注名，替换原contactName，与数据库表设计更契合
    private String contactEmail; // 联系人邮箱
    private Timestamp createdAt; // 添加时间
    private Timestamp updatedAt; // 更新时间

    // 全参构造方法
    public Contact(int id, int userId, int contactUserId, String remarkName, String contactEmail,
                   Timestamp createdAt, Timestamp updatedAt) {
        this.id = id;
        this.userId = userId;
        this.contactUserId = contactUserId;
        this.remarkName = remarkName;
        this.contactEmail = contactEmail;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
    }

    // 常用字段构造方法，方便创建对象时仅指定关键信息
    public Contact(int userId, int contactUserId, String remarkName) {
        this.userId = userId;
        this.contactUserId = contactUserId;
        this.remarkName = remarkName;
        this.contactEmail = contactEmail;
    }

    // 无参构造方法，用于对象实例化
    public Contact() {}

    // Getter和Setter方法
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getContactUserId() {
        return contactUserId;
    }

    public void setContactUserId(int contactUserId) {
        this.contactUserId = contactUserId;
    }

    public String getRemarkName() {
        return remarkName;
    }

    public void setRemarkName(String remarkName) {
        this.remarkName = remarkName;
    }

    public String getContactEmail() {
        return contactEmail;
    }

    public void setContactEmail(String contactEmail) {
        this.contactEmail = contactEmail;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public Timestamp getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(Timestamp updatedAt) {
        this.updatedAt = updatedAt;
    }
}