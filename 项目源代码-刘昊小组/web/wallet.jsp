<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.User" %>
<%@ page import="com.example.model.Transaction" %>
<%@ page import="com.example.dao.UserDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.math.BigDecimal" %>
<html>
<head>
    <title>电子钱包</title>
    <!-- 引入 particles.js 库 -->
    <script src="C:\Users\HUAWEI\Desktop\代码\java\money-manage - 副本\web\particles.js-master\particles.min.js"></script>  <!-- 本地路径，根据实际存放位置调整 -->
    <style>
        /* 整体页面样式 */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f9f9f9;
        }

        /* 主要内容容器样式 */
        .content-container {
            max-width: 1200px; /* 限制内容最大宽度 */
            margin: 0 auto; /* 水平居中 */
            padding: 0 20px; /* 左右内边距 */
            position: relative;
            z-index: 1; /* 确保内容显示在粒子特效之上 */
        }

        .header {
            background-color: #f3bb0c;
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 24px;
            position: relative;
            margin-top: 20px; /* 顶部边距 */
            border-radius: 10px; /* 圆角 */
        }
        .back-btn {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            text-decoration: none;
            font-size: 20px;
        }

        /* 帮助按钮样式 */
        .help-btn {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: white;
            text-decoration: none;
            font-size: 20px;
            cursor: pointer;
        }

        /* 电子钱包头部样式 */
        .wallet-header {
            background-color: #4ac3bf;
            color: white;
            padding: 20px;
            text-align: center;
            margin-top: 20px; /* 顶部边距 */
            border-radius: 10px; /* 圆角 */
        }

        /* 余额样式 */
        .balance {
            font-size: 36px;
            margin-bottom: 10px;
        }

        /* 操作按钮容器样式 */
        .action-buttons {
            display: flex;
            justify-content: space-around;
            margin-top: 10px;
        }

        /* 单个操作按钮样式 */
        .action-button {
            display: flex;
            flex-direction: column;
            align-items: center;
            cursor: pointer;
        }

        /* 操作按钮图标样式 */
        .action-icon {
            width: 50px;
            height: 50px;
            background-color: #a90ed1;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 24px;
            margin-bottom: 5px;
        }

        /* 操作按钮文字样式 */
        .action-text {
            font-size: 14px;
        }

        /* 交易记录容器样式 */
        .transaction-container {
            margin: 20px 0; /* 调整边距 */
            background-color: white;
            border-radius: 10px; /* 圆角 */
            box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
        }

        /* 交易记录头部样式 */
        .transaction-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 20px;
            border-bottom: 1px solid #e0e0e0;
        }

        /* 交易记录标题样式 */
        .transaction-title {
            font-size: 20px;
            font-weight: bold;
        }

        /* 查看全部链接样式 */
        .view-all {
            color: #555;
            text-decoration: none;
            font-size: 14px;
        }

        /* 交易记录列表样式 */
        .transaction-list {
            padding: 10px 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        .income {
            color: green;
        }

        .expense {
            color: red;
        }

        .transfer {
            color: blue;
        }

        .error-message {
            color: #dc3545;
            padding: 10px;
            background-color: #f8d7da;
            border-radius: 5px;
            margin: 10px 0;
            text-align: center;
        }

        .logout-btn {
            margin: 20px 0;
            padding: 8px 16px;
            background-color: #f44336;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        #particles-js {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 0; /* 背景层级 */
            background-color: rgba(139, 195, 74, 0.1); /* 半透明背景，便于粒子显示 */
        }
        /* 内容容器样式（确保内容在粒子上方） */
        .content-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            position: relative;
            z-index: 1; /* 内容层级高于粒子 */
        }

        /* 帮助文档模态框样式 */
        .modal {
            display: none; /* 默认隐藏 */
            position: fixed;
            z-index: 1000; /* 确保在最上层 */
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4); /* 黑色半透明背景 */
        }

        .modal-content {
            background-color: #fefefe;
            margin: 5% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
            max-width: 800px;
            border-radius: 10px;
            position: relative;
            max-height: 80vh;
            overflow-y: auto;
        }

        .close-btn {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
            cursor: pointer;
        }

        .close-btn:hover,
        .close-btn:focus {
            color: black;
            text-decoration: none;
        }

        .help-section {
            margin-bottom: 20px;
        }

        .help-section h3 {
            color: #8bc34a;
            border-bottom: 1px solid #ddd;
            padding-bottom: 5px;
        }

        .help-content {
            padding: 10px 0;
            line-height: 1.6;
        }

        .help-list {
            margin: 10px 0;
            padding-left: 20px;
        }

        .help-list li {
            margin-bottom: 8px;
        }
    </style>
</head>
<body>
<!-- 粒子特效容器 -->
<div id="particles-js"></div>

<!-- 主要内容容器 -->
<div class="content-container">
    <%
        // 获取当前登录用户
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 从数据库获取当前用户的最新余额
        BigDecimal balance = null;
        try {
            UserDAO userDAO = new UserDAO();
            // 调用UserDAO方法，根据用户ID查询balance
            balance = userDAO.getBalanceById(user.getId());
            // 如果数据库中余额为null，默认设为0.00
            if (balance == null) {
                balance = BigDecimal.ZERO;
            }
        } catch (Exception e) {
            // 捕获数据库查询异常
            out.println("<div class='error-message'>获取余额失败：" + e.getMessage() + "</div>");
            // 异常时默认显示0.00
            balance = BigDecimal.ZERO;
        }

        List<Transaction> transactions = (List<Transaction>) request.getAttribute("transactions");
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
    %>
    <div class="header">
        <a href="javascript:history.back()" class="back-btn">←</a>
        电子钱包
        <div class="help-btn" id="helpBtn">帮助文档</div> <!-- 帮助按钮 -->
    </div>

    <!-- 电子钱包头部（显示数据库中的余额） -->
    <div class="wallet-header">
        <div class="balance"><%= balance.setScale(2, BigDecimal.ROUND_HALF_UP) %> ¥</div>
        <div class="available-balance">可用余额</div>
        <div class="action-buttons">
            <div class="action-button" onclick="window.location.href='transfer';">
                <div class="action-icon">✈</div>
                <div class="action-text">转账</div>
            </div>
            <div class="action-button" onclick="window.location.href='request'">
                <div class="action-icon">⬇</div>
                <div class="action-text">请求</div>
            </div>
            <div class="action-button" onclick="window.location.href='recharge'">
                <div class="action-icon">⬆</div>
                <div class="action-text">充值</div>
            </div>
            <div class="action-button" onclick="window.location.href='ProcessRefundServlet'">
                <div class="action-icon">↩</div>
                <div class="action-text">退款</div>
            </div>
        </div>
    </div>

    <!-- 交易记录部分 -->
    <div class="transaction-container">
        <div class="transaction-header">
            <div class="transaction-title">交易记录</div>
            <a href="#" class="view-all">查看全部 ></a>
        </div>
        <div class="transaction-list">
            <% if (transactions != null &&!transactions.isEmpty()) { %>
            <table>
                <tr>
                    <th>日期时间</th>
                    <th>类型</th>
                    <th>金额</th>
                    <th>描述</th>
                </tr>
                <% for (Transaction t : transactions) { %>
                <tr>
                    <td><%= sdf.format(t.getTransactionDate()) %></td>
                    <td>
                        <%
                            String typeClass = "";
                            switch (t.getType()) {
                                case "INCOME":
                                    typeClass = "income";
                                    break;
                                case "EXPENSE":
                                    typeClass = "expense";
                                    break;
                                case "TRANSFER":
                                    typeClass = "transfer";
                                    break;
                            }
                        %>
                        <span class="<%= typeClass %>"><%= t.getType() %></span>
                    </td>
                    <td class="<%= typeClass %>"><%= t.getAmount() %> ¥</td>
                    <td><%= t.getDescription() != null? t.getDescription() : "" %></td>
                </tr>
                <% } %>
            </table>
            <% } else { %>
            <p>暂无交易记录</p>
            <% } %>
        </div>
    </div>


    <form action="logout" method="post">
        <button type="submit" class="logout-btn">退出登录</button>
    </form>
</div>

<!-- 帮助文档模态框 -->
<div id="helpModal" class="modal">
    <div class="modal-content">
        <span class="close-btn">&times;</span>
        <h2>电子钱包使用帮助</h2>

        <div class="help-section">
            <h3>1. 功能概览</h3>
            <div class="help-content">
                <p>电子钱包是您进行资金管理的核心工具，提供以下主要功能：</p>
                <ul class="help-list">
                    <li>查看账户余额</li>
                    <li>向其他用户转账</li>
                    <li>发起收款请求</li>
                    <li>账户充值</li>
                    <li>申请退款</li>
                    <li>查看交易记录</li>
                </ul>
            </div>
        </div>

        <div class="help-section">
            <h3>2. 转账操作</h3>
            <div class="help-content">
                <p>点击"转账"按钮(✈图标)，您可以：</p>
                <ul class="help-list">
                    <li>输入收款方账户信息</li>
                    <li>填写转账金额（需小于等于可用余额）</li>
                    <li>添加转账备注（可选）</li>
                    <li>确认转账信息并提交</li>
                </ul>
                <p><strong>注意：</strong>转账操作一旦提交无法撤销，请仔细核对收款方信息。</p>
            </div>
        </div>

        <div class="help-section">
            <h3>3. 收款请求</h3>
            <div class="help-content">
                <p>点击"请求"按钮(⬇图标)，您可以向其他用户发起收款请求：</p>
                <ul class="help-list">
                    <li>输入付款方账户信息</li>
                    <li>填写请求金额</li>
                    <li>添加请求说明（可选）</li>
                    <li>提交请求后，对方将收到通知</li>
                </ul>
                <p>您可以在"请求管理"中查看所有请求的处理状态。</p>
            </div>
        </div>

        <div class="help-section">
            <h3>4. 账户充值</h3>
            <div class="help-content">
                <p>点击"充值"按钮(⬆图标)，您可以为账户充值：</p>
                <ul class="help-list">
                    <li>选择充值方式</li>
                    <li>输入充值金额</li>
                    <li>按照提示完成支付流程</li>
                    <li>充值成功后，余额将实时更新</li>
                </ul>
                <p>所有充值操作均经过加密处理，保障您的资金安全。</p>
            </div>
        </div>

        <div class="help-section">
            <h3>5. 退款申请</h3>
            <div class="help-content">
                <p>点击"退款"按钮(↩图标)，您可以申请退款：</p>
                <ul class="help-list">
                    <li>选择需要退款的交易记录</li>
                    <li>填写退款原因</li>
                    <li>提交退款申请</li>
                </ul>
                <p>退款申请将在1-3个工作日内处理，请留意系统通知。</p>
            </div>
        </div>

        <div class="help-section">
            <h3>6. 常见问题</h3>
            <div class="help-content">
                <ul class="help-list">
                    <li><strong>Q: 转账后多久到账？</strong><br>
                        A: 通常情况下，转账会实时到账，特殊情况可能延迟但不超过24小时。</li>
                    <li><strong>Q: 如何查询交易详情？</strong><br>
                        A: 点击"查看全部"可以查看完整交易记录，点击单条记录可查看详情。</li>
                    <li><strong>Q: 忘记支付密码怎么办？</strong><br>
                        A: 请在个人中心选择"找回支付密码"，按照提示操作。</li>
                </ul>
            </div>
        </div>
    </div>
</div>

<!-- 初始化粒子特效和帮助文档功能 -->
<script>
    // 确保particles.js已加载，然后初始化
    document.addEventListener('DOMContentLoaded', function() {
        // 粒子特效初始化
        if (typeof particlesJS !== 'undefined') {
            particlesJS('particles-js', {
                "particles": {
                    "number": { "value": 80, "density": { "enable": true, "value_area": 800 } },
                    "color": { "value": "#2d6f93" },
                    "shape": { "type": "circle" },
                    "opacity": { "value": 0.5 },
                    "size": { "value": 3, "random": true },
                    "line_linked": {
                        "enable": true,
                        "distance": 150,
                        "color": "#560f78",
                        "opacity": 0.4,
                        "width": 1
                    },
                    "move": { "enable": true, "speed": 6 }
                },
                "interactivity": {
                    "onhover": { "enable": true, "mode": "grab" },
                    "onclick": { "enable": true, "mode": "push" }
                }
            });
        } else {
            console.error('particles.js未加载成功，请检查本地文件路径');
        }

        // 帮助文档模态框功能
        const modal = document.getElementById("helpModal");
        const helpBtn = document.getElementById("helpBtn");
        const closeBtn = document.getElementsByClassName("close-btn")[0];

        // 打开帮助文档
        helpBtn.onclick = function() {
            modal.style.display = "block";
        }

        // 关闭帮助文档
        closeBtn.onclick = function() {
            modal.style.display = "none";
        }

        // 点击模态框外部关闭
        window.onclick = function(event) {
            if (event.target == modal) {
                modal.style.display = "none";
            }
        }
    });
</script>
</body>
</html>
