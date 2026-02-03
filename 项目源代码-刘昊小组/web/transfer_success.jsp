<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.Transaction" %>
<%@ page import="java.text.SimpleDateFormat" %>
<html>
    <head>
        <title>转账成功</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
                position: relative; /* 新增：为返回按钮提供定位参考 */
            }

            /* 新增：返回按钮样式 */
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

            .transaction-details {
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

            .timestamp {
                text-align: center;
                color: #999;
                font-size: 13px;
                margin-bottom: 30px;
                padding-top: 10px;
                border-top: 1px solid #f0f0f0;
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
        </style>
    </head>
    <body>
        <div class="container">
            <!-- 新增：返回上一页按钮 -->
            <button class="back-btn" title="返回上一页">
                <i class="fas fa-arrow-left"></i>
            </button>

            <div class="header">
                <div class="success-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h1>转账成功</h1>
                <p>您的转账已成功提交并处理</p>
            </div>

            <div class="transaction-details">
                <div class="amount-section">
                    <div class="amount-label">转账金额</div>
                    <div class="amount">
                        <%
                            Transaction transaction = (Transaction) request.getAttribute("transaction");
                            if (transaction != null) {
                                out.print("¥" + transaction.getAmount().toPlainString());
                            }
                        %>
                    </div>
                </div>

                <div class="details-grid">
                    <div class="detail-label">转账对象</div>
                    <div class="detail-value">
                        <%= request.getAttribute("receiverName") != null ? request.getAttribute("receiverName") : "未知" %>
                    </div>

                    <div class="detail-label">转账说明</div>
                    <div class="detail-value">
                        <%
                            if (transaction != null && transaction.getDescription() != null) {
                                out.print(transaction.getDescription());
                            } else {
                                out.print("无说明");
                            }
                        %>
                    </div>
                </div>

                <div class="timestamp">
                    <%
                        if (transaction != null) {
                            SimpleDateFormat sdf = new SimpleDateFormat("yyyy年MM月dd日 HH:mm:ss");
                            out.print("交易时间: " + sdf.format(transaction.getTransactionDate()));
                        }
                    %>
                </div>

                <%--                <button class="continue-btn">返回首页</button>--%>
            </div>
        </div>


        <script>
            // 返回上一页功能
            document.querySelector('.back-btn').addEventListener('click', function() {
                window.history.back(); // 返回浏览器历史中的上一页
            });
        </script>
    </body>
</html>
