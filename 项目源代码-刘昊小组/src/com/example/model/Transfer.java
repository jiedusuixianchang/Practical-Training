package com.example.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Transfer {
    private int id;
    private int senderId; // 付款人ID
    private int receiverId; // 收款人ID
    private BigDecimal amount; // 转账金额
    private String remark; // 备注
    private Timestamp transferTime; // 转账时间

    // 无参构造
    public Transfer() {}

    // 带参构造（用于创建新转账记录）
    public Transfer(int senderId, int receiverId, BigDecimal amount, String remark) {
        this.senderId = senderId;
        this.receiverId = receiverId;
        this.amount = amount;
        this.remark = remark;
    }

    // Getter和Setter
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getSenderId() {
        return senderId;
    }

    public void setSenderId(int senderId) {
        this.senderId = senderId;
    }

    public int getReceiverId() {
        return receiverId;
    }

    public void setReceiverId(int receiverId) {
        this.receiverId = receiverId;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
    }

    public Timestamp getTransferTime() {
        return transferTime;
    }

    public void setTransferTime(Timestamp transferTime) {
        this.transferTime = transferTime;
    }
}

