package com.example.controller;

import com.example.dao.UserDAO;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

// 这个Servlet处理用户登录请求
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();  // 创建UserDAO对象，用于与数据库交互

    // 处理GET请求，通常用来显示登录页面
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 获取用户的session
        HttpSession session = request.getSession();

        // 如果用户已经登录（session中有"user"属性），直接跳转到钱包页面
        if (session.getAttribute("user") != null) {
            response.sendRedirect("wallet.jsp");
            return;
        }

        // 如果没有登录，转发请求到登录页面
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    // 处理POST请求，验证用户的登录信息
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 从请求中获取用户输入的邮箱、密码和验证码
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String captchaInput = request.getParameter("captchaInput");

        // 获取当前session中的验证码
        HttpSession session = request.getSession();
        String captcha = (String) session.getAttribute("captcha");

        // 验证用户输入的验证码是否正确
        if (captcha == null || !captcha.equals(captchaInput)) {
            request.setAttribute("error", "验证码错误");
            // 如果验证码错误，转发请求回登录页面，并显示错误信息
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // 对用户输入的邮箱和密码做简单验证，确保不为空
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "邮箱和密码不能为空");
            // 如果邮箱或密码为空，转发请求回登录页面，并显示错误信息
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // 使用UserDAO从数据库中查询用户信息
        User user = userDAO.getUserByEmail(email);

        // 如果找到了用户并且密码匹配
        if (user != null && user.getPassword().equals(password)) {
            // 登录成功，将用户信息存入session
            session.setAttribute("user", user);

            // 处理"记住我"功能
            String rememberMe = request.getParameter("rememberMe");
            if (rememberMe != null && rememberMe.equals("on")) {
                // 如果勾选了"记住我"，设置session的最大有效期为7天
                session.setMaxInactiveInterval(60 * 60 * 24 * 7); // 7天
            } else {
                // 否则设置为30分钟
                session.setMaxInactiveInterval(60 * 30); // 30分钟
            }

            // 登录成功后，跳转到钱包页面（通过WalletServlet获取交易记录）
            request.getSession().setAttribute("user", user);
            response.sendRedirect("wallet"); // 这里使用servlet映射来处理请求，而不是直接访问jsp页面
        } else {
            // 如果邮箱或密码错误，返回登录页面并显示错误信息
            request.setAttribute("error", "邮箱或密码错误");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
