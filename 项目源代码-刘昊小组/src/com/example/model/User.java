package com.example.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class User {
    private int id;
    private String email;  // 邮箱字段
    private String password;
    private String username;
    private String phoneNumber;
    private String avatarUrl;
    private BigDecimal balance;
    private String role;
    private Timestamp createdAt;
    private Timestamp updatedAt;
    private String payPassword;

    // 构造器（根据需要保留）
    public User() {}

    public User(String email, String password) {
        this.email = email;
        this.password = password;
    }

    public User(int id, String email, String password, String username,
                String phoneNumber, String avatarUrl, BigDecimal balance,
                String role, Timestamp createdAt, Timestamp updatedAt, String payPassword) {
        this.id = id;
        this.email = email;
        this.password = password;
        this.username = username;
        this.phoneNumber = phoneNumber;
        this.avatarUrl = avatarUrl;
        this.balance = balance;
        this.role = role;
        this.createdAt = createdAt;
        this.updatedAt = updatedAt;
        this.payPassword = payPassword;
    }

    // 关键：添加email字段的Getter方法
    public String getEmail() {
        return email;
    }

    // email字段的Setter方法
    public void setEmail(String email) {
        this.email = email;
    }

    // 其他字段的Getter/Setter方法（确保完整）
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public String getAvatarUrl() {
        return avatarUrl;
    }

    public void setAvatarUrl(String avatarUrl) {
        this.avatarUrl = avatarUrl;
    }

    public BigDecimal getBalance() {
        return balance;
    }

    public void setBalance(BigDecimal balance) {
        this.balance = balance;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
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

    public String getPayPassword() {
        return payPassword;
    }

    public void setPayPassword(String payPassword) {
        this.payPassword = payPassword;
    }
}
