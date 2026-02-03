<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<html>
    <head>
        <title>选择退款方式</title>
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
                color: #e65100;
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
                color: #ff5252;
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

            .confirm-btn form button#confirmBtn {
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

            .confirm-btn form button#confirmBtn:hover:not(:disabled) {
                background: linear-gradient(135deg, #d32f2f 0%, #b71c1c 100%) !important;
                box-shadow: 0 8px 25px rgba(229, 57, 53, 0.45) !important;
                transform: translateY(-3px) !important;
            }

            .confirm-btn form button#confirmBtn:disabled {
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
                <button class="back-btn" onclick="window.location.href='refund_amount.jsp'">
                    <i class="fas fa-arrow-left"></i>
                </button>
                <h1>选择退款方式</h1>
            </div>

            <div class="amount-display">
                <div class="amount-label">退款金额</div>
                <div class="amount-value" id="amountValue">¥0.00</div>
            </div>

            <!-- 表单直接提交到处理Servlet -->
            <form id="refundForm" action="ProcessRefundServlet" method="post">
                <!-- 隐藏字段存储退款金额和用户ID -->
                <input type="hidden" name="amount" id="amountInput" value="">
                <input type="hidden" name="method" id="methodInput" value="">
                <input type="hidden" name="methodName" id="methodNameInput" value="">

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
                    <li class="method-item" onclick="selectMethod(this, 'wechat', '原路退回微信')">
                        <div class="method-icon wechat-icon">
                            <i class="fab fa-weixin"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">原路退回微信</div>
                            <div class="method-desc">预计1-3个工作日到账</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                    <li class="method-item" onclick="selectMethod(this, 'alipay', '原路退回支付宝')">
                        <div class="method-icon alipay-icon">
                            <i class="fab fa-alipay"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">原路退回支付宝</div>
                            <div class="method-desc">预计1-3个工作日到账</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                    <li class="method-item" onclick="selectMethod(this, 'applepay', '原路退回Apple Pay')">
                        <div class="method-icon applepay-icon">
                            <i class="fab fa-apple"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">原路退回Apple Pay</div>
                            <div class="method-desc">预计1-3个工作日到账</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                    <li class="method-item" onclick="selectMethod(this, 'card', '原路退回银行卡')">
                        <div class="method-icon card-icon">
                            <i class="fas fa-credit-card"></i>
                        </div>
                        <div class="method-info">
                            <div class="method-name">原路退回银行卡</div>
                            <div class="method-desc">预计3-7个工作日到账</div>
                        </div>
                        <i class="fas fa-check select-icon"></i>
                    </li>
                </ul>

                <div class="confirm-btn">
                    <button type="submit" id="confirmBtn" disabled>
                        <i class="fas fa-check-circle"></i>
                        确认退款
                    </button>
                </div>
            </form>
        </div>

        <script>
            // 从sessionStorage获取退款金额并显示
            const amount = sessionStorage.getItem('refundAmount') || '0.00';
            document.getElementById('amountValue').textContent = '¥' + amount;
            document.getElementById('amountInput').value = amount;

            let selectedMethod = null;
            const confirmBtn = document.getElementById('confirmBtn');
            const refundForm = document.getElementById('refundForm');

            // 选择退款方式 - 新增参数存储方式名称
            function selectMethod(element, method, methodName) {
                // 移除其他选项的选中状态
                document.querySelectorAll('.method-item').forEach(item => {
                    item.classList.remove('selected');
                });

                // 添加当前选项的选中状态
                element.classList.add('selected');
                selectedMethod = method;
                document.getElementById('methodInput').value = method;
                document.getElementById('methodNameInput').value = methodName; // 存储方式名称

                // 启用确认按钮
                confirmBtn.disabled = false;
            }

            // 表单提交前验证
            refundForm.addEventListener('submit', function(e) {
                if (!selectedMethod) {
                    e.preventDefault();
                    alert('请选择退款方式');
                    return false;
                }

                const amountValue = parseFloat(amount);
                if (amountValue <= 0) {
                    e.preventDefault();
                    alert('请输入有效的退款金额');
                    return false;
                }

                // 获取选中的方式名称
                const methodName = document.getElementById('methodNameInput').value;

                // 显示确认对话框
                if (!confirm(`确定要以${methodName}方式退款 ¥${amountValue.toFixed(2)} 吗？`)) {
                    e.preventDefault();
                    return false;
                }
            });
        </script>
    </body>
</html>

