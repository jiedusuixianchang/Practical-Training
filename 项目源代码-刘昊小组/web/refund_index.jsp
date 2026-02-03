<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<html>
    <head>
        <title>退款中心</title>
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
            }

            .container {
                max-width: 600px;
                margin: 0 auto;
                padding: 20px;
                position: relative; /* 确保返回按钮可定位 */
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
                transition: all 0.2s; /* 增强过渡效果 */
            }

            .back-btn:hover {
                background-color: rgba(0, 0, 0, 0.05);
                transform: scale(1.05);
            }

            .back-btn:active {
                transform: scale(0.95);
            }

            h1 {
                font-size: 22px;
                font-weight: 600;
            }

            .balance-card {
                background-color: white;
                border-radius: 12px;
                padding: 25px;
                margin-bottom: 30px;
                text-align: center;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            }

            .balance-title {
                color: #666;
                font-size: 16px;
                margin-bottom: 10px;
            }

            .balance-amount {
                font-size: 36px;
                font-weight: 700;
                color: #e65100;
                margin-bottom: 5px;
            }

            .balance-desc {
                color: #999;
                font-size: 14px;
            }

            .action-btn {
                width: 100%;
                padding: 18px;
                background: linear-gradient(135deg, #ff5252 0%, #d32f2f 100%);
                color: white;
                border: none;
                border-radius: 12px;
                font-size: 18px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s ease;
                margin-bottom: 20px;
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 10px;
            }

            .action-btn:hover {
                background: linear-gradient(135deg, #d32f2f 0%, #b71c1c 100%);
                transform: translateY(-2px);
                box-shadow: 0 6px 15px rgba(229, 57, 53, 0.3);
            }

            .history-section {
                margin-top: 40px;
            }

            .section-title {
                font-size: 18px;
                font-weight: 600;
                margin-bottom: 15px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .section-title a {
                color: #1677ff;
                font-size: 14px;
                text-decoration: none;
            }

            .refund-record {
                background-color: white;
                border-radius: 10px;
                padding: 15px 20px;
                margin-bottom: 10px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .record-info {
                flex: 1;
            }

            .record-method {
                font-weight: 600;
                margin-bottom: 3px;
            }

            .record-date {
                color: #999;
                font-size: 12px;
            }

            .record-amount {
                color: #e65100;
                font-weight: 600;
            }

            .no-records {
                text-align: center;
                padding: 40px 0;
                color: #999;
                font-size: 14px;
            }

            .no-records i {
                font-size: 48px;
                margin-bottom: 15px;
                opacity: 0.3;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <button class="back-btn" title="返回上一页">
                    <i class="fas fa-arrow-left"></i>
                </button>
                <h1>退款中心</h1>
            </div>

            <div class="balance-card">
                <div class="balance-title">当前可用余额</div>
                <div class="balance-amount" id="balanceAmount">¥0.00</div>
                <div class="balance-desc">可申请全额或部分退款</div>
            </div>

            <button class="action-btn" onclick="window.location.href='refund_amount.jsp'">
                <i class="fas fa-arrow-circle-right"></i>
                申请退款
            </button>

            <div class="history-section">
                <div class="section-title">
                    退款记录
                    <a href="refund_history.jsp">查看全部</a>
                </div>

                <!-- 最近退款记录，实际项目中从数据库查询 -->
                <div class="no-records">
                    <i class="fas fa-file-invoice-dollar"></i>
                    <div>暂无退款记录</div>
                </div>

                <!-- 有记录时显示以下内容 -->
                <!--
                <div class="refund-record">
                    <div class="record-info">
                        <div class="record-method">微信退款</div>
                        <div class="record-date">2023-06-15 14:30</div>
                    </div>
                    <div class="record-amount">-¥100.00</div>
                </div>
                -->
            </div>
        </div>

        <script>
            // 页面加载时获取用户余额
            window.onload = function() {
                <%
                    User user = (User) session.getAttribute("user");
                    if (user != null && user.getBalance() != null) {
                %>
                const balance = <%= user.getBalance() %>;
                document.getElementById('balanceAmount').textContent = '¥' + balance.toFixed(2);
                <%
                    }
                %>
            };

            // 返回上一页功能
            document.querySelector('.back-btn').addEventListener('click', function() {
                // 尝试返回上一页
                // if (window.history.length > 1) {
                //     window.history.back();
                // } else {
                    // 如果没有历史记录，默认返回个人中心
                    window.location.href = 'wallet.jsp';
                // }
            });
        </script>
    </body>
</html>

