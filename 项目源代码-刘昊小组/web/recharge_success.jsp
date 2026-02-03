<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.dao.UserDAO" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.text.SimpleDateFormat" %>
<html>
    <head>
        <title>充值成功</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
            }

            body {
                background-color: #f5f7fa;
                color: #333;
                line-height: 1.6;
            }

            .container {
                max-width: 600px;
                margin: 50px auto;
                background: white;
                border-radius: 12px;
                box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
                overflow: hidden;
                position: relative;
            }

            .back-btn {
                position: absolute;
                top: 15px;
                left: 15px;
                background: rgba(255, 255, 255, 0.3);
                border: none;
                color: white;
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: background 0.2s;
                z-index: 10;
            }

            .back-btn:hover {
                background: rgba(255, 255, 255, 0.5);
            }

            .back-btn:active {
                transform: scale(0.95);
            }

            .header {
                background: linear-gradient(135deg, #4cd964, #28a745);
                color: white;
                padding: 30px 20px;
                text-align: center;
            }

            .success-icon {
                font-size: 80px;
                margin-bottom: 15px;
                animation: pulse 1s ease-in-out;
            }

            @keyframes pulse {
                0% { transform: scale(0.8); opacity: 0.7; }
                50% { transform: scale(1.1); opacity: 1; }
                100% { transform: scale(1); opacity: 1; }
            }

            .header h1 {
                font-weight: 600;
                font-size: 24px;
                margin-bottom: 5px;
            }

            .header p {
                opacity: 0.9;
                font-size: 14px;
            }

            .recharge-details {
                padding: 30px 20px;
            }

            .amount-section {
                text-align: center;
                margin-bottom: 30px;
                padding-bottom: 20px;
                border-bottom: 1px solid #f0f0f0;
            }

            .amount-label {
                color: #666;
                font-size: 14px;
                margin-bottom: 8px;
            }

            .amount {
                font-size: 42px;
                font-weight: 700;
                color: #28a745;
            }

            .details-grid {
                display: grid;
                grid-template-columns: 1fr 2fr;
                gap: 15px;
                margin-bottom: 30px;
            }

            .detail-label {
                color: #666;
                font-size: 14px;
                align-self: center;
            }

            .detail-value {
                font-size: 16px;
                font-weight: 500;
            }

            .method-icon {
                display: inline-block;
                width: 24px;
                height: 24px;
                border-radius: 4px;
                text-align: center;
                line-height: 24px;
                margin-right: 8px;
                color: white;
                font-size: 14px;
                vertical-align: middle;
            }

            .timestamp {
                text-align: center;
                color: #999;
                font-size: 13px;
                margin-bottom: 30px;
                padding-top: 10px;
                border-top: 1px solid #f0f0f0;
            }

            .balance-section {
                background-color: #f9f9f9;
                padding: 15px;
                border-radius: 8px;
                text-align: center;
                margin-bottom: 30px;
            }

            .balance-label {
                color: #666;
                font-size: 14px;
                margin-bottom: 5px;
            }

            .balance-amount {
                font-size: 18px;
                font-weight: 600;
            }

            .continue-btn {
                display: block;
                width: calc(100% - 40px);
                margin: 0 auto 20px;
                padding: 12px;
                background-color: #f5f5f7;
                color: #007aff;
                border: none;
                border-radius: 8px;
                font-weight: 600;
                cursor: pointer;
                transition: background-color 0.2s;
            }

            .continue-btn:hover {
                background-color: #ebebf0;
            }

            .continue-btn:active {
                background-color: #dcdce0;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <button class="back-btn" title="返回上一页">
                <i class="fas fa-arrow-left"></i>
            </button>

            <div class="header">
                <div class="success-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h1>充值成功</h1>
                <p>您的账户已成功充值</p>
            </div>

            <div class="recharge-details">
                <div class="amount-section">
                    <div class="amount-label">充值金额</div>
                    <div class="amount" id="amountValue">¥0.00</div>
                </div>

                <div class="details-grid">
<%--                    <div class="detail-label">充值方式</div>--%>
<%--                    <div class="detail-value" id="methodValue"></div>--%>

                    <div class="detail-label">备注</div>
                    <div class="detail-value" id="remarkValue">无</div>
                </div>

                <div class="timestamp" id="timeValue">
                    <%= new SimpleDateFormat("yyyy年MM月dd日 HH:mm:ss").format(new java.util.Date()) %>
                </div>

                <div class="balance-section">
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

<%--                <button class="continue-btn">返回钱包</button>--%>
            </div>
        </div>

        <script>
            // 从sessionStorage获取充值信息并显示
            const amount = sessionStorage.getItem('rechargeAmount') || '0.00';
            const method = sessionStorage.getItem('rechargeMethod') || '';
            const remark = sessionStorage.getItem('rechargeRemark') || '无';

            // 显示充值金额
            document.getElementById('amountValue').textContent = '¥' + amount;

            // 显示备注
            document.getElementById('remarkValue').textContent = remark || '无';

            // 显示充值方式（带图标）
            const methodElement = document.getElementById('methodValue');
            let methodName = '';
            let methodIcon = '';

            switch(method) {
                case 'wechat':
                    methodName = '微信支付';
                    methodIcon = '<span class="method-icon" style="background-color: #07c160;"><i class="fab fa-weixin"></i></span>';
                    break;
                case 'alipay':
                    methodName = '支付宝支付';
                    methodIcon = '<span class="method-icon" style="background-color: #1677ff;"><i class="fab fa-alipay"></i></span>';
                    break;
                case 'applepay':
                    methodName = 'Apple Pay';
                    methodIcon = '<span class="method-icon" style="background-color: #000000;"><i class="fab fa-apple"></i></span>';
                    break;
                case 'card':
                    methodName = '银行卡支付';
                    methodIcon = '<span class="method-icon" style="background-color: #ff9500;"><i class="fas fa-credit-card"></i></span>';
                    break;
                default:
                    methodName = '未知方式';
                    methodIcon = '';
            }

            methodElement.innerHTML = methodIcon + methodName;

            // 返回上一页功能优化
            document.querySelector('.back-btn').addEventListener('click', function() {
                // 尝试返回上一页
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    // 如果没有历史记录，默认返回钱包页面
                    window.location.href = 'wallet.jsp';
                }
            });

            // 返回钱包
            document.querySelector('.continue-btn').addEventListener('click', function() {
                window.location.href = 'wallet.jsp';
            });
        </script>
    </body>
</html>
