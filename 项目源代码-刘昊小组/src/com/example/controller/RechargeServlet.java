package com.example.controller;

import com.example.dao.UserDAO;
import com.example.model.User;
import com.example.util.DatabaseUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

public class RechargeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = Logger.getLogger(RechargeServlet.class.getName());
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 1. 获取当前登录用户
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 2. 获取充值金额
        String amountStr = request.getParameter("amount");
        if (amountStr == null || amountStr.trim().isEmpty()) {
            request.setAttribute("error", "请输入充值金额");
            request.getRequestDispatcher("recharge_amount.jsp").forward(request, response);
            return;
        }

        // 3. 金额验证
        BigDecimal rechargeAmount;
        try {
            rechargeAmount = new BigDecimal(amountStr);
            if (rechargeAmount.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "充值金额必须大于0");
                request.getRequestDispatcher("recharge_amount.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "金额格式错误");
            request.getRequestDispatcher("recharge_amount.jsp").forward(request, response);
            return;
        }

        // 4. 数据库操作：更新用户余额
        Connection conn = null;
        try {
            conn = DatabaseUtil.getConnection();
            conn.setAutoCommit(false); // 开启事务

            // 4.1 获取当前余额
            BigDecimal currentBalance = userDAO.getBalanceById(user.getId());
            if (currentBalance == null) {
                currentBalance = BigDecimal.ZERO;
            }

            // 4.2 计算新余额（当前余额 + 充值金额）
            BigDecimal newBalance = currentBalance.add(rechargeAmount);

            // 4.3 更新数据库中的余额
            boolean updateSuccess = userDAO.updateUserBalance(conn, user.getId(), newBalance);
            if (!updateSuccess) {
                throw new Exception("余额更新失败");
            }

            // 4.4 提交事务
            conn.commit();

            // 4.5 更新session中的用户余额
            user.setBalance(newBalance);
            session.setAttribute("user", user);

            // 5. 跳转至成功页面
            request.setAttribute("rechargeAmount", rechargeAmount);
            request.setAttribute("newBalance", newBalance);
            request.getRequestDispatcher("recharge_success.jsp").forward(request, response);

        } catch (Exception e) {
            // 异常时回滚事务
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    logger.log(Level.SEVERE, "事务回滚失败", ex);
                }
            }
            logger.log(Level.SEVERE, "充值处理失败", e);
            request.setAttribute("error", "充值失败，请稍后重试");
            request.getRequestDispatcher("recharge_amount.jsp").forward(request, response);
        } finally {
            // 关闭数据库连接
            DatabaseUtil.closeConnection(conn);
        }
    }

    // 支持GET请求访问
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("recharge_amount.jsp");
    }
}
