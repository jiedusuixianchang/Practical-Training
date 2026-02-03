<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<html>
    <head>
        <title>退款成功</title>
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
                padding-bottom: 60px;
            }

            .container {
                max-width: 600px;
                margin: 0 auto;
                padding: 20px;
                text-align: center;
                position: relative; /* 新增：为了让返回按钮可以绝对定位 */
            }

            /* 新增：返回按钮样式 */
            .back-btn {
                position: absolute;
                top: 15px;
                left: 15px;
                background: rgba(255, 255, 255, 0.8);
                border: none;
                color: #333;
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                transition: all 0.2s;
                z-index: 10;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            }

            .back-btn:hover {
                background: white;
                transform: scale(1.05);
            }

            .back-btn:active {
                transform: scale(0.95);
            }

            .success-icon {
                width: 120px;
                height: 120px;
                border-radius: 50%;
                background-color: #e8f5e9;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 40px auto 30px;
            }

            .success-icon i {
                font-size: 70px;
                color: #4caf50;
            }

            h1 {
                font-size: 26px;
                font-weight: 600;
                margin-bottom: 10px;
            }

            .success-message {
                color: #666;
                font-size: 16px;
                margin-bottom: 40px;
            }

            .refund-details {
                background-color: white;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 40px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
                text-align: left;
            }

            .detail-item {
                display: flex;
                justify-content: space-between;
                padding: 12px 0;
                border-bottom: 1px solid #f5f5f5;
            }

            .detail-item:last-child {
                border-bottom: none;
            }

            .detail-label {
                color: #666;
            }

            .detail-value {
                font-weight: 600;
            }

            .amount-value {
                color: #e65100;
            }

            .note-section {
                background-color: #fff8e6;
                border-radius: 10px;
                padding: 15px;
                margin-bottom: 40px;
                text-align: left;
                border-left: 4px solid #ff9800;
            }

            .note-title {
                font-weight: 600;
                margin-bottom: 5px;
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .note-content {
                color: #666;
                font-size: 14px;
                line-height: 1.6;
            }

            .action-buttons {
                display: flex;
                flex-direction: column;
                gap: 15px;
                padding: 0 20px;
            }

            .action-btn {
                padding: 15px;
                border-radius: 12px;
                font-size: 18px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.2s;
                border: none;
            }

            .primary-btn {
                background-color: #1677ff;
                color: white;
            }

            .primary-btn:hover {
                background-color: #0051aa;
            }

            .secondary-btn {
                background-color: white;
                color: #333;
                border: 1px solid #eee;
            }

            .secondary-btn:hover {
                background-color: #f5f5f5;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <!-- 新增：返回按钮 -->
            <button class="back-btn" title="返回上一页">
                <i class="fas fa-arrow-left"></i>
            </button>

            <div class="success-icon">
                <i class="fas fa-check"></i>
            </div>

            <h1>退款申请提交成功</h1>
            <div class="success-message">我们将尽快处理您的退款请求</div>

            <div class="refund-details">
                <div class="detail-item">
                    <div class="detail-label">退款金额</div>
                    <div class="detail-value amount-value">¥${refundAmount}</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">退款方式</div>
                    <div class="detail-value">${methodName}</div> <!-- 直接显示传递过来的方式名称 -->
                </div>
                <div class="detail-item">
                    <div class="detail-label">申请时间</div>
                    <div class="detail-value">${refundTime}</div>
                </div>
                <div class="detail-item">
                    <div class="detail-label">当前余额</div>
                    <div class="detail-value amount-value">¥${currentBalance}</div>
                </div>
            </div>

            <div class="note-section">
                <div class="note-title">
                    <i class="fas fa-info-circle"></i>
                    退款说明
                </div>
                <div class="note-content">
                    <p>1. 退款将按原支付路径退回，到账时间以银行或支付机构处理为准</p>
                    <p>2. 微信/支付宝退款预计1-3个工作日到账</p>
                    <p>3. 银行卡退款预计3-7个工作日到账</p>
                    <p>4. 您可以在"退款记录"中查看进度</p>
                </div>
            </div>

            <%--            <div class="action-buttons">--%>
            <%--                <button class="action-btn primary-btn" onclick="window.location.href='refund_index.jsp'">--%>
            <%--                    查看退款记录--%>
            <%--                </button>--%>
            <%--                <button class="action-btn secondary-btn" onclick="window.location.href='user_center.jsp'">--%>
            <%--                    返回个人中心--%>
            <%--                </button>--%>
            <%--            </div>--%>
        </div>

        <script>
            // 新增：返回上一页功能
            document.querySelector('.back-btn').addEventListener('click', function() {
                // 尝试返回上一页
                if (window.history.length > 1) {
                    window.history.back();
                } else {
                    // 如果没有历史记录，默认返回退款首页
                    window.location.href = 'refund_index.jsp';
                }
            });
        </script>
    </body>
</html>
    
