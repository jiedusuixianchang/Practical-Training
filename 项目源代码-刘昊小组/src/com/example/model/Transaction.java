package com.example.model;

import java.math.BigDecimal;
import java.sql.Timestamp;

public class Transaction {
    private int id;
    private int userId; // 关联的用户ID（通常指交易所属用户）
    private BigDecimal amount; // 交易金额
    private String type; // 交易类型：INCOME（收入）、EXPENSE（支出）、TRANSFER（转账）
    private String description; // 交易描述（替换原remark）
    private Timestamp transactionDate; // 交易时间（替换原created_at）
    private String serialNumber; // 流水号
    private String transactionId; // 交易唯一ID
    private int senderId; // 转账发起方ID（仅TRANSFER类型有效）
    private int receiverId; // 转账接收方ID（仅TRANSFER类型有效）

    // 全参构造器（用于查询结果映射）
    public Transaction(int id, int userId, BigDecimal amount, String type, String description,
                       Timestamp transactionDate, String serialNumber, String transactionId,
                       int senderId, int receiverId) {
        this.id = id;
        this.userId = userId;
        this.amount = amount;
        this.type = type;
        this.description = description;
        this.transactionDate = transactionDate;
        this.serialNumber = serialNumber;
        this.transactionId = transactionId;
        this.senderId = senderId;
        this.receiverId = receiverId;
    }

    // 新增交易时使用的构造器（不含自增id）
    public Transaction(int userId, BigDecimal amount, String type, String description,
                       Timestamp transactionDate, String serialNumber, String transactionId,
                       int senderId, int receiverId) {
        this.userId = userId;
        this.amount = amount;
        this.type = type;
        this.description = description;
        this.transactionDate = transactionDate;
        this.serialNumber = serialNumber;
        this.transactionId = transactionId;
        this.senderId = senderId;
        this.receiverId = receiverId;
    }

    // 空构造器
    public Transaction() {}

    // Getter和Setter方法（全部字段）
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public Timestamp getTransactionDate() { return transactionDate; }
    public void setTransactionDate(Timestamp transactionDate) { this.transactionDate = transactionDate; }

    public String getSerialNumber() { return serialNumber; }
    public void setSerialNumber(String serialNumber) { this.serialNumber = serialNumber; }

    public String getTransactionId() { return transactionId; }
    public void setTransactionId(String transactionId) { this.transactionId = transactionId; }

    public int getSenderId() { return senderId; }
    public void setSenderId(int senderId) { this.senderId = senderId; }

    public int getReceiverId() { return receiverId; }
    public void setReceiverId(int receiverId) { this.receiverId = receiverId; }
}
