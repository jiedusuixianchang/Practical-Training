<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="java.math.BigDecimal" %>
<html>
    <head>
        <title>输入退款金额</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            /* 保持原有样式不变 */
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            }

            body {
                background-color: #f5f7fa;
                color: #333;
                padding-bottom: 100px !important;
            }

            .container {
                max-width: 600px;
                margin: 0 auto;
                padding: 20px;
            }

            .header {
                display: flex;
                align-items: center;
                padding: 15px 0;
                border-bottom: 1px solid #eee;
                margin-bottom: 30px;
            }

            .back-btn {
                background: none;
                border: none;
                font-size: 20px;
                color: #333;
                cursor: pointer;
                margin-right: 15px;
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                transition: background-color 0.2s;
            }

            .back-btn:hover {
                background-color: rgba(0, 0, 0, 0.05);
            }

            h1 {
                font-size: 22px;
                font-weight: 600;
            }

            .balance-info {
                background-color: #fff8e6;
                border-radius: 10px;
                padding: 15px 20px;
                margin-bottom: 30px;
                border-left: 4px solid #ff9800;
                text-align: center;
            }

            .balance-label {
                color: #666;
                font-size: 14px;
                margin-bottom: 5px;
            }

            .balance-value {
                font-size: 18px;
                font-weight: 600;
                color: #e65100;
            }

            .amount-input-section {
                background-color: white;
                border-radius: 10px;
                padding: 30px 20px;
                margin-bottom: 30px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
                text-align: center;
            }

            .amount-input-label {
                color: #666;
                font-size: 16px;
                margin-bottom: 20px;
                display: block;
            }

            .amount-input-container {
                position: relative;
                display: inline-block;
                width: 80%;
            }

            .amount-input {
                width: 100%;
                padding: 20px 15px 20px 50px;
                border: 1px solid #eee;
                border-radius: 8px;
                font-size: 32px;
                font-weight: 600;
                color: #333;
                outline: none;
                text-align: center;
                transition: border-color 0.2s;
            }

            .amount-input:focus {
                border-color: #ff5252;
            }

            .currency-symbol {
                position: absolute;
                left: 20px;
                top: 50%;
                transform: translateY(-50%);
                font-size: 32px;
                font-weight: 600;
                color: #999;
            }

            .quick-amounts {
                margin-top: 30px;
            }

            .quick-amounts-title {
                color: #666;
                font-size: 14px;
                margin-bottom: 15px;
                text-align: left;
                padding-left: 10%;
            }

            .amount-buttons {
                display: flex;
                flex-wrap: wrap;
                gap: 10px;
                padding: 0 10%;
            }

            .amount-btn {
                flex: 1;
                min-width: 30%;
                padding: 12px;
                background-color: #f5f7fa;
                border: 1px solid #eee;
                border-radius: 8px;
                font-size: 16px;
                font-weight: 600;
                color: #333;
                cursor: pointer;
                transition: all 0.2s;
            }

            .amount-btn:hover {
                background-color: #e8f4fd;
                border-color: #ff5252;
                color: #ff5252;
            }

            .all-amount-btn {
                background-color: #ffebee;
                color: #d32f2f;
                border-color: #ffcdd2;
            }

            .all-amount-btn:hover {
                background-color: #ffcdd2;
            }

            .confirm-btn {
                position: fixed !important;
                bottom: 20px !important;
                left: 0 !important;
                right: 0 !important;
                display: flex !important;
                justify-content: center !important;
                padding: 0 20px !important;
                z-index: 100 !important;
            }

            .confirm-btn button {
                width: 90% !important;
                min-height: 70px !important;
                padding: 20px !important;
                border: none !important;
                border-radius: 16px !important;
                font-size: 22px !important;
                font-weight: 700 !important;
                cursor: pointer !important;
                transition: all 0.3s ease !important;
                color: white !important;
                background: linear-gradient(135deg, #ff5252 0%, #d32f2f 100%) !important;
                box-shadow: 0 6px 20px rgba(229, 57, 53, 0.35) !important;
                position: relative !important;
                overflow: hidden !important;
                display: flex !important;
                align-items: center !important;
                justify-content: center !important;
                gap: 10px !important;
            }

            .confirm-btn button:hover:not(:disabled) {
                background: linear-gradient(135deg, #d32f2f 0%, #b71c1c 100%) !important;
                box-shadow: 0 8px 25px rgba(229, 57, 53, 0.45) !important;
                transform: translateY(-3px) !important;
            }

            .confirm-btn button:disabled {
                background: #e0e0e0 !important;
                color: #9e9e9e !important;
                cursor: not-allowed !important;
                box-shadow: none !important;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <button class="back-btn" onclick="window.location.href='refund_index.jsp'">
                    <i class="fas fa-arrow-left"></i>
                </button>
                <h1>输入退款金额</h1>
            </div>

            <div class="balance-info">
                <div class="balance-label">当前可用余额</div>
                <div class="balance-value" id="balanceValue">¥0.00</div>
            </div>

            <div class="amount-input-section">
                <label class="amount-input-label" for="refundAmount">请输入退款金额</label>
                <div class="amount-input-container">
                    <span class="currency-symbol">¥</span>
                    <input type="number" step="0.01" min="0.01" class="amount-input" id="refundAmount"
                           placeholder="0.00" oninput="validateAmount()">
                </div>

                <div class="quick-amounts">
                    <div class="quick-amounts-title">常用金额</div>
                    <div class="amount-buttons">
                        <button class="amount-btn" onclick="setAmount(50)">¥50</button>
                        <button class="amount-btn" onclick="setAmount(100)">¥100</button>
                        <button class="amount-btn" onclick="setAmount(200)">¥200</button>
                        <button class="amount-btn" onclick="setAmount(500)">¥500</button>
                        <button class="amount-btn" onclick="setAmount(1000)">¥1000</button>
                        <button class="amount-btn all-amount-btn" onclick="setFullAmount()">全部</button>
                    </div>
                </div>
            </div>

            <div class="confirm-btn">
                <button id="nextBtn" disabled onclick="goToMethodPage()">
                    <i class="fas fa-arrow-right"></i>
                    下一步
                </button>
            </div>
        </div>

        <script>
            let maxBalance = 0;

            // 页面加载时获取用户余额
            window.onload = function() {
                <%
                    // 声明变量并初始化
                    double maxBalanceValue = 0.0;
                    User user = (User) session.getAttribute("user");
                    if (user != null && user.getBalance() != null) {
                        BigDecimal balance = user.getBalance();
                        maxBalanceValue = balance.doubleValue();
                    }
                %>
                // 将Java变量值传递给JavaScript变量
                maxBalance = <%= maxBalanceValue %>;
                // 修复"楼"字错误，改为正确的货币符号¥
                document.getElementById('balanceValue').textContent = '¥' + maxBalance.toFixed(2);
            };

            // 设置退款金额
            function setAmount(amount) {
                if (amount > 0 && amount <= maxBalance) {
                    document.getElementById('refundAmount').value = amount;
                    document.getElementById('nextBtn').disabled = false;
                }
            }

            // 设置全额退款
            function setFullAmount() {
                if (maxBalance > 0) {
                    document.getElementById('refundAmount').value = maxBalance.toFixed(2);
                    document.getElementById('nextBtn').disabled = false;
                }
            }

            // 验证金额输入
            function validateAmount() {
                const input = document.getElementById('refundAmount');
                const amount = parseFloat(input.value) || 0;

                if (amount <= 0 || amount > maxBalance) {
                    input.style.borderColor = '#ff5252';
                    document.getElementById('nextBtn').disabled = true;
                } else {
                    input.style.borderColor = '#eee';
                    document.getElementById('nextBtn').disabled = false;
                }
            }

            // 前往选择退款方式页面
            function goToMethodPage() {
                const amount = document.getElementById('refundAmount').value;
                if (amount && parseFloat(amount) > 0 && parseFloat(amount) <= maxBalance) {
                    sessionStorage.setItem('refundAmount', amount);
                    window.location.href = 'refund_method.jsp';
                } else {
                    alert('请输入有效的退款金额');
                }
            }
        </script>
    </body>
</html>

