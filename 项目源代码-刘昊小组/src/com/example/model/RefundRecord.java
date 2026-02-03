package com.example.model;

import java.math.BigDecimal;
import java.util.Date;

public class RefundRecord {
    private int id;
    private int userId;
    private BigDecimal amount;
    private String method; // 退款方式：wechat, alipay, applepay, card
    private String status; // 状态：PROCESSING(处理中), COMPLETED(已完成), FAILED(失败)
    private Date createTime;
    private Date completeTime;

    // 构造函数
    public RefundRecord() {}

    // getter和setter方法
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

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
    }

    public String getMethod() {
        return method;
    }

    public void setMethod(String method) {
        this.method = method;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getCompleteTime() {
        return completeTime;
    }

    public void setCompleteTime(Date completeTime) {
        this.completeTime = completeTime;
    }
}

