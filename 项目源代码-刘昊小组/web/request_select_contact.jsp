<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.Contact" %>
<%@ page import="java.util.List" %>
<html>
    <head>
        <title>选择请求打款的联系人</title>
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

            .contact-list {
                list-style: none;
            }

            .contact-item {
                display: flex;
                align-items: center;
                padding: 15px;
                background-color: white;
                border-radius: 10px;
                margin-bottom: 10px;
                box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
                cursor: pointer;
                transition: transform 0.2s;
            }

            .contact-item:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            }

            .contact-avatar {
                width: 50px;
                height: 50px;
                border-radius: 50%;
                background-color: #007aff;
                color: white;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 20px;
                font-weight: bold;
                margin-right: 15px;
            }

            .contact-info {
                flex: 1;
            }

            .contact-name {
                font-weight: 600;
                margin-bottom: 3px;
            }

            .contact-email {
                color: #666;
                font-size: 14px;
            }

            .arrow-icon {
                color: #ccc;
                font-size: 20px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <div class="header">
                <button class="back-btn" onclick="window.history.back()">
                    <i class="fas fa-arrow-left"></i>
                </button>
                <h1>选择请求打款的联系人</h1>
            </div>

            <%
                String error = (String) request.getAttribute("error");
                if (error != null && !error.isEmpty()) {
            %>
            <div class="error-message"><%= error %></div>
            <% } %>

            <ul class="contact-list">
                <%
                    List<Contact> contacts = (List<Contact>) request.getAttribute("contacts");
                    if (contacts != null && !contacts.isEmpty()) {
                        for (Contact contact : contacts) {
                %>
                <li class="contact-item" onclick="window.location.href='request_confirm.jsp?target_user_id=<%= contact.getContactUserId() %>&remarkName=<%= contact.getRemarkName() %>'">
                    <div class="contact-avatar">
                        <%= contact.getRemarkName() != null && !contact.getRemarkName().isEmpty() ? contact.getRemarkName().charAt(0) : '?' %>
                    </div>
                    <div class="contact-info">
                        <div class="contact-name"><%= contact.getRemarkName() %></div>
                        <!-- 修正：将getContactUserEmail()改为正确的getter方法 -->
                        <div class="contact-email"><%= contact.getContactEmail() %></div>
                    </div>
                    <i class="fas fa-chevron-right arrow-icon"></i>
                </li>
                <%
                    }
                } else {
                %>
                <li style="text-align: center; padding: 20px; color: #666;">
                    没有找到联系人，请先添加联系人
                </li>
                <% } %>
            </ul>
        </div>
    </body>
</html>
