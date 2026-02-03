<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.dao.UserDAO" %>
<%@ page import="java.math.BigDecimal" %>
<html>
    <head>
        <title>充值金额</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
            }

            body {
                background-color: #f5f7fa;
                color: #333;
                height: 100vh;
                display: flex;
                flex-direction: column;
                overflow: hidden;
            }

            .container {
                flex: 1;
                width: 100%;
                max-width: 500px;
                margin: 0 auto;
                padding: 0 20px;
            }

            /* 头部样式 */
            .header {
                padding: 20px 0;
                display: flex;
                align-items: center;
                border-bottom: 1px solid #eee;
                margin-bottom: 30px;
            }

            .back-btn {
                background: none;
                border: none;
                font-size: 22px;
                color: #333;
                cursor: pointer;
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .back-btn:hover {
                background-color: #f0f0f0;
            }

            h1 {
                font-size: 20px;
                font-weight: 600;
                margin-left: 15px;
            }

            /* 错误提示 */
            .error-message {
                color: #ff3b30;
                background-color: #ffebe9;
                padding: 12px;
                border-radius: 8px;
                margin-bottom: 20px;
                text-align: center;
                font-size: 14px;
            }

            /* 余额信息 */
            .balance-info {
                background-color: white;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 40px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            }

            .balance-label {
                color: #666;
                font-size: 15px;
                margin-bottom: 12px;
            }

            .balance-amount {
                color: #333;
                font-size: 24px;
                font-weight: 600;
            }

            /* 金额输入区域 */
            .amount-input-section {
                text-align: center;
                margin-bottom: 30px;
                padding: 0 20px;
            }

            .input-label {
                color: #666;
                font-size: 15px;
                margin-bottom: 20px;
                display: block;
            }

            .amount-input {
                font-size: 50px;
                border: none;
                background: transparent;
                text-align: center;
                width: 100%;
                outline: none;
                color: #333;
                font-weight: 600;
                padding: 10px 0;
                letter-spacing: -1px;
            }

            /* 九宫格键盘 - 长方形设计 */
            .keyboard-container {
                position: fixed;
                bottom: 0;
                left: 0;
                right: 0;
                padding: 20px;
                padding-bottom: 110px; /* 为下一步按钮留出空间 */
                background-color: #f9f9f9;
                border-top: 1px solid #eee;
            }

            .keyboard {
                display: grid;
                grid-template-columns: repeat(3, 1fr);
                gap: 12px;
                width: 100%;
                max-width: 500px;
                margin: 0 auto;
            }

            .key {
                height: 70px;
                background-color: white;
                border-radius: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 26px;
                font-weight: 500;
                cursor: pointer;
                box-shadow: 0 2px 5px rgba(0,0,0,0.05);
                border: 1px solid #f0f0f0;
                transition: all 0.15s;
            }

            .key:active {
                background-color: #f0f0f0;
                transform: scale(0.98);
            }

            .key-delete {
                color: #666;
            }

            .key-delete i {
                font-size: 24px;
            }

            /* 下一步按钮 */
            .next-btn {
                position: fixed;
                bottom: 25px;
                left: 50%;
                transform: translateX(-50%);
                width: 70px;
                height: 70px;
                border-radius: 50%;
                background-color: #007aff;
                color: white;
                border: none;
                font-size: 20px;
                font-weight: 600;
                cursor: pointer;
                box-shadow: 0 4px 15px rgba(0, 122, 255, 0.3);
                display: flex;
                align-items: center;
                justify-content: center;
                transition: all 0.2s;
                z-index: 10;
            }

            .next-btn:hover {
                background-color: #0066cc;
            }

            .next-btn:disabled {
                background-color: #ddd;
                cursor: not-allowed;
                box-shadow: none;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <button class="back-btn" onclick="window.location.href='wallet.jsp'">
                    <i class="fas fa-arrow-left"></i>
                </button>
                <h1>充值</h1>
            </div>

            <%-- 显示错误信息（如果有的话） --%>
            <%
                String error = (String) request.getAttribute("error");
                if (error != null && !error.isEmpty()) {
            %>
            <div class="error-message"><%= error %></div>
            <%
                }
            %>

            <div class="balance-info">
                <div class="balance-label">当前可用余额</div>
                <div class="balance-amount">
                    <%
                        User user = (User) session.getAttribute("user");
                        if (user != null) {
                            try {
                                UserDAO userDAO = new UserDAO();
                                BigDecimal balance = userDAO.getBalanceById(user.getId());
                                if (balance == null) balance = BigDecimal.ZERO;
                                out.print("¥" + balance.setScale(2, BigDecimal.ROUND_HALF_UP));
                            } catch (Exception e) {
                                out.print("¥0.00");
                            }
                        } else {
                            out.print("¥0.00");
                        }
                    %>
                </div>
            </div>

            <div class="amount-input-section">
                <span class="input-label">请输入充值金额</span>
                <input type="text" id="amountInput" class="amount-input" value="0.00" readonly>
            </div>
        </div>

        <div class="keyboard-container">
            <div class="keyboard">
                <div class="key" onclick="appendNumber('1')">1</div>
                <div class="key" onclick="appendNumber('2')">2</div>
                <div class="key" onclick="appendNumber('3')">3</div>
                <div class="key" onclick="appendNumber('4')">4</div>
                <div class="key" onclick="appendNumber('5')">5</div>
                <div class="key" onclick="appendNumber('6')">6</div>
                <div class="key" onclick="appendNumber('7')">7</div>
                <div class="key" onclick="appendNumber('8')">8</div>
                <div class="key" onclick="appendNumber('9')">9</div>
                <div class="key" onclick="appendDecimal()">.</div>
                <div class="key" onclick="appendNumber('0')">0</div>
                <div class="key key-delete" onclick="deleteNumber()">
                    <i class="fas fa-backspace"></i>
                </div>
            </div>
        </div>

        <button id="nextBtn" class="next-btn" disabled onclick="goToNextStep()">
            <i class="fas fa-arrow-right"></i>
        </button>

        <script>
            let amount = "0.00";
            const amountInput = document.getElementById('amountInput');
            const nextBtn = document.getElementById('nextBtn');

            // 页面加载时，如果有存储的金额则使用
            window.onload = function() {
                const storedAmount = sessionStorage.getItem('rechargeAmount');
                if (storedAmount) {
                    amount = storedAmount;
                    updateDisplay();
                }
            };

            // 更新输入框显示
            function updateDisplay() {
                amountInput.value = amount;

                // 只有当金额大于0时才启用下一步按钮
                const numericValue = parseFloat(amount);
                nextBtn.disabled = isNaN(numericValue) || numericValue <= 0;
            }

            // 追加数字
            function appendNumber(num) {
                if (amount === "0.00") {
                    amount = num + ".00";
                } else if (amount.includes('.')) {
                    const parts = amount.split('.');
                    // 限制小数点后两位
                    if (parts[1].length < 2) {
                        if (parts[1].length === 1) {
                            amount = parts[0] + '.' + parts[1] + num;
                        } else {
                            // 处理只有一位小数的情况
                            amount = parts[0] + '.' + num + '0';
                        }
                    } else {
                        // 已经有两位小数，在整数部分添加
                        amount = parts[0] + num + '.' + parts[1];
                    }
                } else {
                    amount += num;
                }

                updateDisplay();
            }

            // 添加小数点
            function appendDecimal() {
                if (!amount.includes('.')) {
                    amount += '.00';
                    updateDisplay();
                }
            }

            // 删除最后一位
            function deleteNumber() {
                if (amount.length <= 1) {
                    amount = "0.00";
                } else if (amount === "0.00") {
                    return;
                } else if (amount.includes('.')) {
                    const parts = amount.split('.');
                    if (parts[1].length > 0) {
                        if (parts[1].length === 1) {
                            amount = parts[0] + '.0';
                        } else {
                            amount = parts[0] + '.' + parts[1].slice(0, -1);
                        }
                    } else {
                        amount = parts[0].slice(0, -1);
                    }
                } else {
                    amount = amount.slice(0, -1);
                }

                updateDisplay();
            }

            // 跳转到选择充值方式页面
            function goToNextStep() {
                // 将金额存储在sessionStorage中，供后续页面使用
                sessionStorage.setItem('rechargeAmount', amount);
                window.location.href = 'recharge_method.jsp';
            }
        </script>
    </body>
</html>
