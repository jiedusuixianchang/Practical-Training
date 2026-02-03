<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.model.Contact" %>
<%@ page import="com.example.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.net.URLEncoder" %>
<html>
    <head>
        <title>选择转账联系人</title>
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
            .search-container {
                padding: 15px;
                background-color: white;
            }
            .search-bar {
                width: 100%;
                padding: 10px 15px;
                border: 1px solid #ddd;
                border-radius: 20px;
                box-sizing: border-box;
                font-size: 14px;
            }
            .add-contact {
                display: block;
                margin: 15px;
                padding: 12px;
                background-color: #8bc34a;
                color: white;
                text-align: center;
                border-radius: 8px;
                text-decoration: none;
                font-weight: bold;
            }
            .contact-list {
                margin-top: 10px;
            }
            .contact-item {
                display: flex;
                align-items: center;
                padding: 15px;
                background-color: white;
                border-bottom: 1px solid #f0f0f0;
                cursor: pointer;
                transition: background-color 0.2s;
            }
            .contact-item:hover {
                background-color: #f0f9ea;
            }
            .contact-avatar {
                width: 50px;
                height: 50px;
                border-radius: 50%;
                background-color: #e8f5e9;
                display: flex;
                justify-content: center;
                align-items: center;
                font-size: 20px;
                color: #8bc34a;
                margin-right: 15px;
                font-weight: bold;
            }
            .contact-info {
                flex: 1;
            }
            .contact-name {
                font-size: 16px;
                font-weight: bold;
                margin-bottom: 3px;
                display: flex;
                align-items: center;
            }
            .remark-tag {
                font-size: 12px;
                color: #8bc34a;
                margin-left: 8px;
                background-color: #f1f8e9;
                padding: 2px 6px;
                border-radius: 4px;
            }
            .contact-email {
                font-size: 14px;
                color: #666;
            }
            .empty-state {
                text-align: center;
                padding: 50px 20px;
                color: #666;
            }
            .empty-icon {
                font-size: 50px;
                margin-bottom: 15px;
                color: #ddd;
            }
            .debug-panel {
                background: #fff3cd;
                padding: 10px;
                margin: 10px;
                border-radius: 4px;
                font-size: 12px;
                color: #856404;
            }
            .item-debug {
                font-size: 12px;
                color: #666;
                margin-top: 5px;
                padding-top: 5px;
                border-top: 1px dashed #eee;
            }
        </style>
    </head>
    <body>
        <!-- 页面级调试信息 -->
<%--        <div class="debug-panel">--%>
<%--            <p>【选择页调试信息】</p>--%>
<%--            <p>1. 联系人列表是否存在：<%= request.getAttribute("contacts")!= null? "是" : "否" %></p>--%>
<%--            <p>2. 联系人数量：<%= request.getAttribute("contacts")!= null? ((List<Contact>)request.getAttribute("contacts")).size() : 0 %></p>--%>
<%--            <p>3. 当前登录用户：<%= session.getAttribute("user")!= null? ((User)session.getAttribute("user")).getUsername() : "未登录" %></p>--%>
<%--            <p>4. 点击联系人后将传递 contact_user_id 和 remarkName 到确认页</p>--%>
<%--        </div>--%>

        <div class="header">
            <a href="javascript:history.back()" class="back-btn">←</a>
            选择转账联系人
        </div>

        <div class="search-container">
            <input type="text" class="search-bar" placeholder="搜索联系人...">
        </div>

        <a href="add_contact.jsp" class="add-contact">+ 添加新联系人</a>

        <div class="contact-list">
            <%
                // 获取联系人列表
                List<Contact> contacts = (List<Contact>) request.getAttribute("contacts");
                if (contacts == null) {
                    contacts = new ArrayList<>();
                }

                if (!contacts.isEmpty()) {
                    for (Contact contact : contacts) {
                        // 获取当前联系人字段
                        int contactUserId = contact.getContactUserId();
                        String remarkName = contact.getRemarkName();
                        String displayName = (remarkName!= null &&!remarkName.trim().isEmpty())
                                ? remarkName.trim()
                                : "未命名联系人";
                        String contactEmail = contact.getContactEmail()!= null
                                ? contact.getContactEmail()
                                : "未填写邮箱";

                        // 对备注名进行URL编码（处理特殊字符）
                        String encodedRemark = URLEncoder.encode(displayName, "UTF-8");
            %>
            <!-- 联系人项：点击时传递参数到确认页 -->
            <div class="contact-item"
                 onclick="window.location.href='transfer_confirm.jsp?contact_user_id=<%= contactUserId %>&remarkName=<%= encodedRemark %>'">
                <div class="contact-avatar"><%= displayName.charAt(0) %></div>
                <div class="contact-info">
                    <div class="contact-name">
                        <%= displayName %>
                        <% if (remarkName!= null &&!remarkName.trim().isEmpty()) { %>
                        <span class="remark-tag">备注</span>
                        <% } %>
                    </div>
                    <div class="contact-email"><%= contactEmail %></div>

                    <!-- 单个联系人的参数调试 -->
<%--                    <div class="item-debug">--%>
<%--                        传递参数：contact_user_id=<%= contactUserId %> | remarkName=<%= displayName %>（编码后：<%= encodedRemark %>）--%>
<%--                    </div>--%>
                </div>
            </div>
            <%
                }
            } else {
            %>
            <div class="empty-state">
                <div class="empty-icon">👥</div>
                <p>暂无联系人</p>
                <p style="font-size: 14px; margin-top: 5px;">请点击"添加新联系人"按钮添加</p>
            </div>
            <% } %>
        </div>

        <script>
            // 搜索功能
            document.querySelector('.search-bar').addEventListener('input', function(e) {
                const searchTerm = e.target.value.toLowerCase();
                const contactItems = document.querySelectorAll('.contact-item');

                contactItems.forEach(item => {
                    const name = item.querySelector('.contact-name').textContent.toLowerCase();
                    const email = item.querySelector('.contact-email').textContent.toLowerCase();
                    item.style.display = (name.includes(searchTerm) || email.includes(searchTerm))? 'flex' : 'none';
                });
            });
        </script>
    </body>
</html>
