<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>电子钱包 - 登录</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            max-width: 420px;
            margin: 0 auto;
            padding: 20px 15px;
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
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #333;
        }
        input[type="email"],
        input[type="password"],
        input[type="text"] {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 16px;
            transition: border-color 0.3s, box-shadow 0.3s;
        }
        input[type="email"]:focus,
        input[type="password"]:focus,
        input[type="text"]:focus {
            outline: none;
            border-color: #4CAF50;
            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.2);
        }
        input[type="submit"] {
            width: 100%;
            padding: 14px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 500;
            transition: background-color 0.3s;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
        input[type="submit"]:active {
            transform: translateY(1px);
        }
        .error {
            color: #e53935;
            margin-bottom: 15px;
            padding: 10px;
            background-color: #ffebee;
            border-radius: 4px;
        }
        .success {
            color: #2e7d32;
            margin-bottom: 15px;
            padding: 10px;
            background-color: #e8f5e9;
            border-radius: 4px;
        }
        .links {
            margin-top: 20px;
            text-align: center;
            color: #666;
        }
        a {
            color: #2196F3;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        a:hover {
            color: #1976D2;
            text-decoration: underline;
        }
        .captcha-container {
            display: flex;
            gap: 10px;
            align-items: center;
        }
        .captcha-image {
            flex: 1;
            height: 48px;
            background-color: #f5f5f5;
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #555;
            font-size: 20px;
            letter-spacing: 5px;
            user-select: none;
            border: 1px solid #ddd;
        }
        .captcha-refresh {
            background: none;
            border: none;
            cursor: pointer;
            color: #2196F3;
            font-size: 14px;
        }
        .captcha-refresh:hover {
            color: #1976D2;
        }
        .remember-group {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 25px;
        }
        .remember-me {
            display: flex;
            align-items: center;
        }
        .remember-me input {
            margin-right: 8px;
        }
        .logo {
            text-align: center;
            margin-bottom: 25px;
        }
        .logo img {
            max-width: 120px;
        }
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgba(0,0,0,0.4);
        }
        .modal-content {
            background-color: #fefefe;
            margin: 15% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
            max-width: 600px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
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
        .privacy-link {
            text-align: center;
            margin-top: 15px;
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="logo">
        <img src="logo.jpg" alt="电子钱包">
    </div>
    <h2 style="text-align: center; margin-bottom: 20px;">电子钱包 - 登录</h2>
    <p style="text-align: center; color: #666; margin-bottom: 30px;">请使用账号密码登录</p>

    <!-- 错误提示区域 -->
    <% if (request.getAttribute("error") != null) { %>
    <div class="error">
        <%= request.getAttribute("error") %>
    </div>
    <% } %>

    <!-- 成功提示区域 -->
    <% if (request.getAttribute("success") != null) { %>
    <div class="success">
        <%= request.getAttribute("success") %>
    </div>
    <% } %>

    <form action="login" method="post">
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email"
                   value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                   required placeholder="请输入您的邮箱">
        </div>

        <div class="form-group">
            <label for="password">密码</label>
            <input type="password" id="password" name="password" required placeholder="请输入您的密码">
        </div>

        <div class="form-group">
            <label>验证码</label>
            <div class="captcha-container">
                <div class="captcha-image" id="captchaImage">
                    <span><%= session.getAttribute("captcha") != null ? session.getAttribute("captcha") : "" %></span>
                </div>
                <button type="button" class="captcha-refresh" id="refreshCaptcha">
                    <i class="fa fa-refresh"></i> 刷新
                </button>
            </div>
            <input type="text" id="captchaInput" name="captchaInput" required placeholder="请输入验证码">
        </div>

        <div class="remember-group">
            <div class="remember-me">
                <input type="checkbox" id="rememberMe" name="rememberMe">
                <label for="rememberMe" style="margin: 0; cursor: pointer;">记住我</label>
            </div>
            <a href="reset-password?step=1">忘记密码?</a>
        </div>

        <div class="form-group" style="margin-top: 30px;">
            <input type="submit" value="登录" id="loginButton">
        </div>
    </form>

    <div class="links">
        <p>还没有账号? <a href="register">立即注册</a></p>
    </div>

    <div class="privacy-link">
        <a href="#" id="privacyPolicyLink">查看隐私政策</a>
    </div>

    <div id="privacyModal" class="modal">
        <div class="modal-content">
            <span class="close">&times;</span>
            <h3>电子钱包隐私政策</h3>
            <p>1.我们收集您的个人信息以提供更好的服务，包括但不限于：</p>
            <ul>
                <li><strong>账户信息</strong>：您注册电子钱包时提供的电子邮件地址、用户名、密码等。</li>
                <li><strong>支付信息</strong>：为了完成交易，我们可能会收集您的支付卡信息及交易历史。</li>
                <li><strong>设备信息</strong>：我们会收集您使用本应用的设备信息，例如操作系统、设备型号和IP地址。</li>
                <li><strong>位置数据</strong>：在使用某些服务时，我们可能会收集您的位置信息，以便提供基于位置的功能。</li>
            </ul>

            <h3>2. 使用信息</h3>
            <p>我们使用您的信息来：</p>
            <ul>
                <li>提供和改善电子钱包服务。</li>
                <li>处理您的支付和交易。</li>
                <li>为您提供个性化的服务和推荐。</li>
                <li>提供客户支持和解决问题。</li>
                <li>发送重要通知，如账户变动和安全更新。</li>
            </ul>

            <h3>3. 信息的保护</h3>
            <p>我们采用合理的技术和管理措施来保护您的个人信息不被未经授权的访问、泄露、篡改或销毁。所有敏感信息（如支付信息）都通过加密传输和存储。</p>

            <h3>4. 信息的共享</h3>
            <p>我们不会将您的个人信息出售给第三方，但在以下情况下，我们可能会共享您的信息：</p>
            <ul>
                <li><strong>法律要求</strong>：我们可能会在法律要求或法律程序下披露您的信息。</li>
                <li><strong>服务提供商</strong>：我们与提供支付处理、数据分析等服务的第三方合作，这些服务商可能需要访问您的信息，但他们只能根据我们的指导使用这些信息。</li>
                <li><strong>业务转移</strong>：如果我们进行公司合并、收购或出售，您的信息可能会随之转移。</li>
            </ul>

            <h3>5. 用户的权利</h3>
            <p>您有权：</p>
            <ul>
                <li>访问和更新您的个人信息。</li>
                <li>请求删除您的账户及个人数据，前提是我们没有法律义务保留该数据。</li>
                <li>撤销同意，停止接收营销信息。</li>
                <li>向我们提出关于隐私政策的任何疑虑或问题。</li>
            </ul>

            <h3>6. 隐私政策的更新</h3>
            <p>本隐私政策可能会不时更新。我们会在更新后通过应用内通知或电子邮件向您告知，并提供更新的政策内容。</p>

            <h3>7. 联系方式</h3>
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

        // 刷新验证码功能
        document.getElementById('refreshCaptcha').addEventListener('click', function() {
            // 发送AJAX请求获取新的验证码
            fetch('refreshCaptcha')
                .then(response => response.text())
                .then(newCaptcha => {
                    // 更新页面上的验证码
                    document.querySelector('#captchaImage span').textContent = newCaptcha;
                })
                .catch(error => {
                    console.error('Error refreshing captcha:', error);
                    alert('刷新验证码失败，请重试');
                });
        });

        // 登录按钮点击效果
        document.getElementById('loginButton').addEventListener('click', function(e) {
            // 添加按钮点击效果
            this.classList.add('clicked');
            setTimeout(() => {
                this.classList.remove('clicked');
            }, 200);
        });

        // 表单提交前验证
        document.querySelector('form').addEventListener('submit', function(e) {
            const email = document.getElementById('email').value;
            const password = document.getElementById('password').value;
            const captcha = document.getElementById('captchaInput').value;

            if (!email || !password || !captcha) {
                alert('请填写所有必填字段');
                e.preventDefault();
                return;
            }

            // 简单的邮箱格式验证
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                alert('请输入有效的邮箱地址');
                e.preventDefault();
                return;
            }
        });
    </script>
</div>
</body>
</html>
