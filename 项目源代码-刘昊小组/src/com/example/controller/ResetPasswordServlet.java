package com.example.controller;

import com.example.dao.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

//@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String step = request.getParameter("step");

        if (step == null || step.equals("1")) {
            // 第一步：输入邮箱
            request.getRequestDispatcher("reset_password.jsp").forward(request, response);
        } else if (step.equals("2")) {
            // 第二步：设置新密码（简化处理，实际项目中应有验证码验证）
            request.getRequestDispatcher("create_new_password.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String step = request.getParameter("step");

        if (step == null || step.equals("1")) {
            // 处理第一步：验证邮箱
            String email = request.getParameter("email");

            if (email == null || email.isEmpty()) {
                request.setAttribute("error", "邮箱不能为空");
                request.getRequestDispatcher("reset_password.jsp").forward(request, response);
                return;
            }

            if (userDAO.isEmailExists(email)) {
                // 邮箱存在，保存到session，进入下一步
                HttpSession session = request.getSession();
                session.setAttribute("resetEmail", email);
                response.sendRedirect("reset-password?step=2");
            } else {
                request.setAttribute("error", "该邮箱未注册");
                request.setAttribute("email", email);
                request.getRequestDispatcher("reset_password.jsp").forward(request, response);
            }
        } else if (step.equals("2")) {
            // 处理第二步：更新密码
            HttpSession session = request.getSession();
            String email = (String) session.getAttribute("resetEmail");

            if (email == null) {
                // 如果session中没有邮箱，返回第一步
                response.sendRedirect("reset-password?step=1");
                return;
            }

            String newPassword = request.getParameter("newPassword");
            String confirmPassword = request.getParameter("confirmPassword");

            if (newPassword == null || newPassword.isEmpty() ||
                    confirmPassword == null || confirmPassword.isEmpty()) {
                request.setAttribute("error", "密码不能为空");
                request.getRequestDispatcher("create_new_password.jsp").forward(request, response);
                return;
            }

            if (!newPassword.equals(confirmPassword)) {
                request.setAttribute("error", "两次输入的密码不一致");
                request.getRequestDispatcher("create_new_password.jsp").forward(request, response);
                return;
            }

            if (userDAO.updatePassword(email, newPassword)) {
                // 密码更新成功，清除session中的邮箱，跳转到登录页
                session.removeAttribute("resetEmail");
                request.setAttribute("success", "密码重置成功，请登录");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "密码重置失败，请稍后再试");
                request.getRequestDispatcher("create_new_password.jsp").forward(request, response);
            }
        }
    }
}
