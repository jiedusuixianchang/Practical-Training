<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<html>
    <head>
        <title>选择充值方式</title>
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
                padding-bottom: 100px !important; /* 减少底部预留空间 */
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

            .amount-display {
                background-color: white;
                border-radius: 10px;
                padding: 15px 20px;
                margin-bottom: 30px;
                text-align: center;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
            }

            .amount-label {
                color: #666;
                font-size: 14px;
                margin-bottom: 5px;
            }

            .amount-value {
                font-size: 24px;
                font-weight: 600;
            }

            .method-list {
                list-style: none;
            }

            .method-item {
                display: flex;
                align-items: center;
                padding: 15px 20px;
                background-color: white;
                border-radius: 10px;
                margin-bottom: 10px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
                cursor: pointer;
                transition: transform 0.2s, box-shadow 0.2s;
            }

            .method-item:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }

            .method-icon {
                width: 40px;
                height: 40px;
                border-radius: 8px;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-right: 15px;
                font-size: 20px;
            }

            .wechat-icon {
                background-color: #07c160;
                color: white;
            }

            .alipay-icon {
                background-color: #1677ff;
                color: white;
            }

            .applepay-icon {
                background-color: #000000;
                color: white;
            }

            .card-icon {
                background-color: #ff9500;
                color: white;
            }

            .method-info {
                flex: 1;
            }

            .method-name {
                font-weight: 600;
                margin-bottom: 2px;
            }

            .method-desc {
                color: #666;
                font-size: 12px;
            }

            .select-icon {
                color: #ccc;
                font-size: 20px;
                transition: color 0.2s;
            }

            .method-item.selected .select-icon {
                color: #07c160;
            }

            /* 按钮上移调整 */
            div.confirm-btn {
                position: fixed !important;
                bottom: 20px !important; /* 从30px改为20px，上移10px */
                left: 0 !important;
                right: 0 !important;
                display: flex !important;
                justify-content: center !important;
                padding: 0 20px !important;
                z-index: 100 !important;
            }

            /* 大型绿色按钮样式 */
            div.confirm-btn form button#confirmBtn {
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
                background: linear-gradient(135deg, #07c160 0%, #06a850 100%) !important;
                box-shadow: 0 6px 20px rgba(7, 193, 96, 0.35) !important;
                position: relative !important;
                overflow: hidden !important;
                display: flex !important;
                align-items: center !important;
                justify-content: center !important;
                gap: 10px !important;
            }

            div.confirm-btn form button#confirmBtn:hover:not(:disabled) {
                background: linear-gradient(135deg, #06a850 0%, #058a40 100%) !important;
                box-shadow: 0 8px 25px rgba(7, 193, 96, 0.45) !important;
                transform: translateY(-3px) !important;
            }

            div.confirm-btn form button#confirmBtn:active:not(:disabled) {
                transform: translateY(1px) !important;
                box-shadow: 0 4px 15px rgba(7, 193, 96, 0.35) !important;
            }

            div.confirm-btn form button#confirmBtn:disabled {
                background: #e0e0e0 !important;
                color: #9e9e9e !important;
                cursor: not-allowed !important;
                box-shadow: none !important;
                transform: none !important;
            }

            div.confirm-btn form button#confirmBtn::after {
                content: '' !important;
                position: absolute !important;
                top: -50% !important;
                left: -50% !important;
                width: 200% !important;
                height: 200% !important;
                background: rgba(255, 255, 255, 0.15) !important;
                transform: rotate(30deg) !important;
                transition: all 0.6s ease !important;
            }

            div.confirm-btn form button#confirmBtn:hover:not(:disabled)::after {
                left: 120% !important;
                top: 120% !important;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <button class="back-btn" onclick="window.location.href='recharge_amount.jsp'">
                    <i class="fas fa-arrow-left"></i>
                </button>
                <h1>选择充值方式</h1>
            </div>

            <div class="amount-display">
                <div class="amount-label">充值金额</div>
                <div class="amount-value" id="amountValue">¥0.00</div>
            </div>

            <!-- 表单直接提交到处理Servlet -->
            <form id="rechargeForm" action="processRecharge" method="post">
                <!-- 隐藏字段存储充值金额和用户ID -->
                <input type="hidden" name="amount" id="amountInput" value="">
                <input type="hidden" name="method" id="methodInput" value="">

                <!-- 用户ID从session获取 -->
                <%
                    User user = (User) session.getAttribute("user");
                    if (user != null) {
                %>
                <input type="hidden" name="userId" value="<%= user.getId() %>">
                <%
                    }
                %>

                <ul class="method-list">
                    <li class="method-item" onclick="selectMethod(this, 'wechat')">
                        <div class="method-icon wechat-icon">
                            <i class="fab fa-weixin"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">微信支付</div>
                            <div class="method-desc">推荐使用微信进行支付</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                    <li class="method-item" onclick="selectMethod(this, 'alipay')">
                        <div class="method-icon alipay-icon">
                            <i class="fab fa-alipay"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">支付宝支付</div>
                            <div class="method-desc">推荐使用支付宝进行支付</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                    <li class="method-item" onclick="selectMethod(this, 'applepay')">
                        <div class="method-icon applepay-icon">
                            <i class="fab fa-apple"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">Apple Pay</div>
                            <div class="method-desc">使用Apple Pay快速支付</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                    <li class="method-item" onclick="selectMethod(this, 'card')">
                        <div class="method-icon card-icon">
                            <i class="fas fa-credit-card"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">银行卡支付</div>
                            <div class="method-desc">使用绑定的银行卡支付</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                </ul>

                <div class="confirm-btn">
                    <button type="submit" id="confirmBtn" disabled>
                        <i class="fas fa-check-circle"></i>
                        确认充值
                    </button>
                </div>
            </form>
        </div>

        <script>
            // 从sessionStorage获取充值金额并显示
            const amount = sessionStorage.getItem('rechargeAmount') || '0.00';
            document.getElementById('amountValue').textContent = '¥' + amount;
            document.getElementById('amountInput').value = amount;

            let selectedMethod = null;
            const confirmBtn = document.getElementById('confirmBtn');
            const rechargeForm = document.getElementById('rechargeForm');

            // 选择支付方式
            function selectMethod(element, method) {
                // 移除其他选项的选中状态
                document.querySelectorAll('.method-item').forEach(item => {
                    item.classList.remove('selected');
                });

                // 添加当前选项的选中状态
                element.classList.add('selected');
                selectedMethod = method;
                document.getElementById('methodInput').value = method;

                // 启用确认按钮
                confirmBtn.disabled = false;
            }

            // 表单提交前验证
            rechargeForm.addEventListener('submit', function(e) {
                if (!selectedMethod) {
                    e.preventDefault();
                    alert('请选择支付方式');
                    return false;
                }

                if (parseFloat(amount) <= 0) {
                    e.preventDefault();
                    alert('请输入有效的充值金额');
                    return false;
                }
            });
        </script>
    </body>
</html>

