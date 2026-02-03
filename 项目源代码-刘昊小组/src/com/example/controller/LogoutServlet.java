package com.example.controller; // 必须有此包声明

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

// 类名必须是LogoutServlet，且继承HttpServlet
public class LogoutServlet extends HttpServlet {

    // 必须提供无参构造方法（默认会有，除非手动定义构即可）
    public LogoutServlet() {
        super(); // 可选，调用父类构造
    }

    @Override//重写父类方法
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 登出逻辑：清除session
        request.getSession().invalidate();//退出登录
        response.sendRedirect("login.jsp");//跳转到登录界面
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response); // 复用doGet逻辑
    }
}
