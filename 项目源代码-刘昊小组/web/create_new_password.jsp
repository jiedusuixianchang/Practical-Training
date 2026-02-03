<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
    <head>
        <title>电子钱包 - 设置新密码</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                max-width: 400px;
                margin: 0 auto;
                padding: 20px;
                background-image: url('background.jpg'); /* 替换为你的背景图路径 */
                background-size: cover; /* 背景图铺满 */
                background-position: center; /* 居中显示 */
                background-repeat: no-repeat; /* 不重复 */
                background-attachment: fixed; /* 背景固定，不随滚动移动 */
            }
            .container {
                background-color: white;
                border-radius: 12px;
                box-shadow: 0 4px 20px rgba(0,0,0,0.08);
                padding: 25px 30px;
                margin-top: 30px;
            }
            .form-group {
                margin-bottom: 15px;
            }
            label {
                display: block;
                margin-bottom: 5px;
            }
            input[type="password"] {
                width: 100%;
                padding: 8px;
                box-sizing: border-box;
            }
            input[type="submit"] {
                width: 100%;
                padding: 10px;
                background-color: #4CAF50;
                color: white;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background-color: #45a049;
            }
            .error {
                color: red;
                margin-bottom: 15px;
            }
            .links {
                margin-top: 15px;
                text-align: center;
            }
            a {
                color: #0066cc;
                text-decoration: none;
            }
            a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>电子钱包 - 创建新密码</h2>
            <p>请创建新密码，旧密码将会被重置</p>

            <% if (request.getAttribute("error") != null) { %>
            <div class="error"><%= request.getAttribute("error") %></div>
            <% } %>

            <form action="reset-password?step=2" method="post">
                <div class="form-group">
                    <label for="newPassword">新密码</label>
                    <input type="password" id="newPassword" name="newPassword" required>
                </div>

                <div class="form-group">
                    <label for="confirmPassword">确认新密码</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" required>
                </div>

                <div class="form-group">
                    <input type="submit" value="重置密码">
                </div>
            </form>

            <div class="links">
                <p><a href="login">返回登录</a></p>
            </div>
        </div>
    </body>
</html>
