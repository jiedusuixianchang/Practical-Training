<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>电子钱包 - 注册</title>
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
        input[type="email"],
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

        /* 弹窗样式 */
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgb(0,0,0);
            background-color: rgba(0,0,0,0.4);
            padding-top: 60px;
        }

        .modal-content {
            background-color: #fefefe;
            margin: 5% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
        }

        .close {
            color: #aaa;
            float: right;
            font-size: 28px;
            font-weight: bold;
        }

        .close:hover,
        .close:focus {
            color: black;
            text-decoration: none;
            cursor: pointer;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>电子钱包 - 创建账户</h2>
    <p>请输入您的电子邮件和密码进行注册</p>

    <% if (request.getAttribute("error") != null) { %>
    <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="register" method="post">
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email"
                   value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                   required>
        </div>

        <div class="form-group">
            <label for="password">密码</label>
            <input type="password" id="password" name="password" required>
        </div>

        <div class="form-group">
            <label for="confirmPassword">确认密码</label>
            <input type="password" id="confirmPassword" name="confirmPassword" required>
        </div>

        <div class="form-group">
            <input type="checkbox" id="agree" name="agree" required>
            <label for="agree" style="display: inline;">我同意
                <a href="javascript:void(0);" id="privacyPolicyLink">《电子钱包隐私政策》</a>
            </label>
        </div>

        <div class="form-group">
            <input type="submit" value="注册">
        </div>
    </form>

    <div class="links">
        <p>已经有帐户了吗? <a href="login">登录</a></p>
    </div>
</div>

<!-- 弹窗 -->
<div id="privacyModal" class="modal">
    <div class="modal-content">
        <span class="close">&times;</span>
        <h4>电子钱包隐私政策</h4>
        <p>1.我们收集您的个人信息以提供更好的服务，包括但不限于：</p>
        <ul>
            <li><strong>账户信息</strong>：您注册电子钱包时提供的电子邮件地址、用户名、密码等。</li>
            <li><strong>支付信息</strong>：为了完成交易，我们可能会收集您的支付卡信息及交易历史。</li>
            <li><strong>设备信息</strong>：我们会收集您使用本应用的设备信息，例如操作系统、设备型号和IP地址。</li>
            <li><strong>位置数据</strong>：在使用某些服务时，我们可能会收集您的位置信息，以便提供基于位置的功能。</li>
        </ul>

        <h4>2. 使用信息</h4>
        <p>我们使用您的信息来：</p>
        <ul>
            <li>提供和改善电子钱包服务。</li>
            <li>处理您的支付和交易。</li>
            <li>为您提供个性化的服务和推荐。</li>
            <li>提供客户支持和解决问题。</li>
            <li>发送重要通知，如账户变动和安全更新。</li>
        </ul>

        <h4>3. 信息的保护</h4>
        <p>我们采用合理的技术和管理措施来保护您的个人信息不被未经授权的访问、泄露、篡改或销毁。所有敏感信息（如支付信息）都通过加密传输和存储。</p>

        <h4>4. 信息的共享</h4>
        <p></p>我们不会将您的个人信息出售给第三方，但在以下情况下，我们可能会共享您的信息：</p>
        <ul>
            <li><strong>法律要求</strong>：我们可能会在法律要求或法律程序下披露您的信息。</li>
            <li><strong>服务提供商</strong>：我们与提供支付处理、数据分析等服务的第三方合作，这些服务商可能需要访问您的信息，但他们只能根据我们的指导使用这些信息。</li>
            <li><strong>业务转移</strong>：如果我们进行公司合并、收购或出售，您的信息可能会随之转移。</li>
        </ul>

        <h4>5. 用户的权利</h4>
        <p>您有权：</p>
        <ul>
            <li>访问和更新您的个人信息。</li>
            <li>请求删除您的账户及个人数据，前提是我们没有法律义务保留该数据。</li>
            <li>撤销同意，停止接收营销信息。</li>
            <li>向我们提出关于隐私政策的任何疑虑或问题。</li>
        </ul>

        <h4>6. 隐私政策的更新</h4>
        <p>本隐私政策可能会不时更新。我们会在更新后通过应用内通知或电子邮件向您告知，并提供更新的政策内容。</p>

        <h4>7. 联系方式</h4>
        <p>如果您对我们的隐私政策或您的个人数据有任何问题或疑虑，请通过以下方式与我们联系：</p>
        <ul>
            <li><strong>电子邮件</strong>：[support@example.com](mailto:support@example.com)</li>
            <li><strong>客服电话</strong>：123-456-7890</li>
        </ul>
    </div>
</div>

<script>
    // 获取弹窗和关闭按钮
    var modal = document.getElementById("privacyModal");
    var btn = document.getElementById("privacyPolicyLink");
    var span = document.getElementsByClassName("close")[0];

    // 点击隐私政策链接时打开弹窗
    btn.onclick = function() {
        modal.style.display = "block";
    }

    // 点击关闭按钮时关闭弹窗
    span.onclick = function() {
        modal.style.display = "none";
    }

    // 点击弹窗外部区域时关闭弹窗
    window.onclick = function(event) {
        if (event.target == modal) {
            modal.style.display = "none";
        }
    }
</script>
</body>
</html>
