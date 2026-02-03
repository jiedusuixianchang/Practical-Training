<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.net.URLDecoder" %>
<%@ page import="com.example.model.User" %>
<html>
    <head>
        <title>确认转账</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background-color: #f9f9f9;
            }
            .header {
                background-color: #8bc34a;
                color: white;
                padding: 15px;
                text-align: center;
                font-size: 18px;
                position: relative;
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
            .form-container {
                max-width: 600px;
                margin: 20px auto;
                padding: 20px;
                background-color: white;
                border-radius: 8px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            }
            .form-item {
                margin-bottom: 20px;
            }
            .form-label {
                display: block;
                font-weight: bold;
                margin-bottom: 8px;
                color: #333;
                font-size: 14px;
            }
            .form-input {
                width: 100%;
                padding: 12px;
                border: 1px solid #ddd;
                border-radius: 5px;
                box-sizing: border-box;
                font-size: 16px;
            }
            .form-textarea {
                width: 100%;
                padding: 12px;
                border: 1px solid #ddd;
                border-radius: 5px;
                box-sizing: border-box;
                min-height: 100px;
                font-family: inherit;
                font-size: 16px;
                resize: vertical;
            }
            .button-container {
                text-align: right;
                margin-top: 30px;
            }
            .cancel-button {
                padding: 10px 20px;
                background-color: #f4f4f4;
                border: 1px solid #ddd;
                border-radius: 5px;
                cursor: pointer;
                margin-right: 10px;
                font-size: 16px;
                transition: background-color 0.2s;
            }
            .cancel-button:hover {
                background-color: #e9e9e9;
            }
            .confirm-button {
                padding: 10px 20px;
                background-color: #8bc34a;
                border: none;
                border-radius: 5px;
                color: white;
                cursor: pointer;
                font-size: 16px;
                transition: background-color 0.2s;
            }
            .confirm-button:hover {
                background-color: #7aad39;
            }
            .receiver-info {
                padding: 15px;
                background-color: #f1f8e9;
                border-radius: 5px;
                border-left: 3px solid #8bc34a;
            }
            .receiver-name {
                font-size: 18px;
                font-weight: bold;
                color: #333;
                margin-bottom: 5px;
            }
            .receiver-id {
                font-size: 14px;
                color: #666;
            }
            .debug-panel {
                background: #fff3cd;
                padding: 10px;
                margin: 10px 0;
                border-radius: 4px;
                font-size: 12px;
                color: #856404;
            }
            .error-message {
                color: #dc3545;
                padding: 10px;
                background-color: #f8d7da;
                border-radius: 5px;
                margin-bottom: 15px;
            }
        </style>
    </head>
    <body>
        <div class="header">
            <a href="javascript:history.back()" class="back-btn">←</a>
            确认转账
        </div>

        <div class="form-container">
            <%
                // 1. 从URL参数接收选择页传递的字段
                String contactUserId = request.getParameter("contact_user_id");
                String remarkNameEncoded = request.getParameter("remarkName");

                // 2. 解码备注名（处理中文/特殊字符）
                String remarkName = "";
                if (remarkNameEncoded!= null) {
                    remarkName = URLDecoder.decode(remarkNameEncoded, "UTF-8");
                }

                // 3. 验证参数是否存在
                boolean hasError = false;
                if (contactUserId == null || contactUserId.trim().isEmpty()) {
                    out.println("<div class='error-message'>错误：未获取到收款人ID</div>");
                    hasError = true;
                }
                if (remarkName.isEmpty()) {
                    out.println("<div class='error-message'>错误：未获取到收款人名称</div>");
                    hasError = true;
                }
            %>

            <!-- 4. 参数接收调试信息（默认隐藏，需要时取消注释） -->
            <%--            <div class="debug-panel">--%>
            <%--                <p>【确认页参数调试】</p>--%>
            <%--                <p>1. 接收的contact_user_id：<%= contactUserId %></p>--%>
            <%--                <p>2. 接收的remarkName（编码后）：<%= remarkNameEncoded %></p>--%>
            <%--                <p>3. 接收的remarkName（解码后）：<%= remarkName %></p>--%>
            <%--                <p>4. 当前URL：<%= request.getRequestURL() + "?" + request.getQueryString() %></p>--%>
            <%--            </div>--%>

            <% if (!hasError) { %>
            <!-- 5. 显示收款人信息（直接使用传递的参数） -->
            <div class="form-item">
                <label class="form-label">收款人信息</label>
                <div class="receiver-info">
                    <div class="receiver-name"><%= remarkName %></div>
                    <%--                    <div class="receiver-id">收款人ID：<%= contactUserId %></div>--%>
                </div>
            </div>

            <!-- 6. 转账表单（携带参数到Servlet） -->
            <form action="transfer" method="post">
                <!-- 隐藏字段：传递参数到Servlet -->
                <input type="hidden" name="contact_user_id" value="<%= contactUserId %>">
                <input type="hidden" name="remarkName" value="<%= remarkName %>">

                <div class="form-item">
                    <label class="form-label">转账金额（元）</label>
                    <input type="text" class="form-input" name="amount" placeholder="请输入转账金额" required>
                </div>

                <div class="form-item">
                    <label class="form-label">转账备注（可选）</label>
                    <textarea class="form-textarea" name="description" placeholder="请输入转账备注"></textarea>
                </div>

                <div class="button-container">
                    <button type="button" class="cancel-button" onclick="history.back()">取消</button>
                    <button type="submit" class="confirm-button">确认转账</button>
                </div>
            </form>
            <% } %>
        </div>
    </body>
</html>
