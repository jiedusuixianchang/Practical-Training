<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>添加联系人</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 20px;
    }
    label {
      display: block;
      margin: 5px 0;
    }
    input[type="email"],
    input[type="text"] {
      padding: 8px;
      width: 100%;
      max-width: 300px;
      margin-bottom: 10px;
    }
    button {
      padding: 10px 20px;
      background-color: #4CAF50;
      color: white;
      border: none;
      cursor: pointer;
    }
    button:hover {
      background-color: #45a049;
    }
    .error {
      color: red;
      font-size: 0.9em;
    }
    .return-link {
      display: inline-block;
      margin-top: 10px;
    }
  </style>
  <script>
    // 实时验证邮箱格式
    function validateEmail(email) {
      const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
      return re.test(email);
    }

    function checkForm() {
      const emailInput = document.getElementById('contactEmail');
      const errorMsg = document.getElementById('emailError');

      if (!emailInput.value) {
        errorMsg.textContent = '邮箱地址不能为空';
        return false;
      }

      if (!validateEmail(emailInput.value)) {
        errorMsg.textContent = '请输入有效的邮箱地址';
        return false;
      }

      errorMsg.textContent = ''; // 清除错误提示
      return true;
    }
  </script>
</head>
<body>
<h3>添加新联系人</h3>

<%
  // 获取来源页面参数，默认为请求打款页面
  String fromPage = request.getParameter("from");
  fromPage = (fromPage == null || fromPage.trim().isEmpty()) ? "request" : fromPage;
%>

<% if (request.getAttribute("error") != null) { %>
<p class="error"><%= request.getAttribute("error") %></p>
<% } %>

<form action="request" method="post" onsubmit="return checkForm()">
  <!-- 隐藏字段：记录来源页面和操作类型 -->
  <input type="hidden" name="action" value="addContact">
  <input type="hidden" name="from" value="<%= fromPage %>">

  <div>
    <label for="contactEmail">联系人邮箱：</label>
    <input type="email" id="contactEmail" name="contactEmail" required>
    <span id="emailError" class="error"></span>
  </div>
  <div>
    <label for="remarkName">备注名称（可选）：</label>
    <input type="text" name="remarkName" id="remarkName" placeholder="给联系人起个名字">
  </div>
  <div>
    <button type="submit">添加</button>
  </div>
  <div class="return-link">
    <a href="<%= fromPage.equals("transfer") ? "transfer.jsp" : "request" %>">返回</a>
  </div>
</form>
</body>
</html>
