package com.example.controller;

import com.example.util.CaptchaUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/refreshCaptcha")
public class RefreshCaptchaServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 生成新的验证码
        String captcha = CaptchaUtil.generateCaptcha();

        // 将新验证码存储到session
        HttpSession session = request.getSession();
        session.setAttribute("captcha", captcha);

        // 返回新验证码给客户端
        response.setContentType("text/plain");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(captcha);
    }
}