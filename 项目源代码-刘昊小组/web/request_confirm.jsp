<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
    <head>
        <title>确认打款请求</title>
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
            }

            .header {
                display: flex;
                align-items: center;
                margin-bottom: 30px;
                padding-bottom: 15px;
                border-bottom: 1px solid #eee;
            }

            .back-btn {
                background: none;
                border: none;
                font-size: 20px;
                color: #333;
                cursor: pointer;
                margin-right: 15px;
            }

            h1 {
                font-size: 22px;
                font-weight: 600;
            }

            .error-message {
                color: #ff3b30;
                padding: 10px;
                background-color: #ffebe9;
                border-radius: 8px;
                margin-bottom: 20px;
                text-align: center;
            }

            .contact-info {
                background-color: white;
                border-radius: 10px;
                padding: 20px;
                margin-bottom: 20px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
            }

            .contact-header {
                font-size: 14px;
                color: #666;
                margin-bottom: 10px;
            }

            .contact-name {
                font-size: 18px;
                font-weight: 600;
            }

            .amount-input-section {
                background-color: white;
                border-radius: 10px;
                padding: 20px;
                margin-bottom: 20px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
            }

            .amount-label {
                font-size: 14px;
                color: #666;
                margin-bottom: 10px;
            }

            .amount-input {
                font-size: 36px;
                border: none;
                outline: none;
                width: 100%;
                padding: 10px 0;
                border-bottom: 1px solid #eee;
            }

            .description-section {
                background-color: white;
                border-radius: 10px;
                padding: 20px;
                margin-bottom: 30px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
            }

            .description-label {
                font-size: 14px;
                color: #666;
                margin-bottom: 10px;
            }

            .description-input {
                width: 100%;
                padding: 12px;
                border: 1px solid #eee;
                border-radius: 8px;
                font-size: 16px;
                resize: none;
                min-height: 80px;
            }

            .submit-btn {
                width: 100%;
                padding: 15px;
                background-color: #007aff;
                color: white;
                border: none;
                border-radius: 8px;
                font-size: 18px;
                font-weight: 600;
                cursor: pointer;
                transition: background-color 0.2s;
            }

            .submit-btn:hover {
                background-color: #0066cc;
            }

            form {
                display: flex;
                flex-direction: column;
                gap: 15px;
            }

            input[type="hidden"] {
                display: none;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <button class="back-btn" onclick="window.history.back()">
                    <i class="fas fa-arrow-left"></i>
                </button>
                <h1>请求打款</h1>
            </div>

            <%
                String error = (String) request.getAttribute("error");
                if (error != null && !error.isEmpty()) {
            %>
            <div class="error-message"><%= error %></div>
            <% } %>

            <form action="request" method="post">
                <%
                    String targetUserId = (String) request.getAttribute("target_user_id");
                    if (targetUserId == null) {
                        targetUserId = request.getParameter("target_user_id");
                    }

                    String remarkName = (String) request.getAttribute("remarkName");
                    if (remarkName == null) {
                        remarkName = request.getParameter("remarkName");
                    }
                %>

                <input type="hidden" name="target_user_id" value="<%= targetUserId %>">
                <input type="hidden" name="remarkName" value="<%= remarkName %>">

                <div class="contact-info">
                    <div class="contact-header">请求打款对象</div>
                    <div class="contact-name"><%= remarkName != null ? remarkName : "未知联系人" %></div>
                </div>

                <div class="amount-input-section">
                    <div class="amount-label">请求金额 (元)</div>
                    <input type="number" step="0.01" min="0.01" class="amount-input" name="amount" placeholder="0.00" required>
                </div>

                <div class="description-section">
                    <div class="description-label">请求说明 (可选)</div>
                    <textarea class="description-input" name="description" placeholder="请输入请求说明..."></textarea>
                </div>

                <button type="submit" class="submit-btn">确认请求</button>
            </form>
        </div>
    </body>
</html>
