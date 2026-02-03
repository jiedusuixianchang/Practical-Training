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

@WebServlet("/processRecharge")
public class ProcessRechargeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = Logger.getLogger(ProcessRechargeServlet.class.getName());//记录日志
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 1. 获取当前登录用户
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("user");

        // 检查用户是否登录
        if (currentUser == null) {
            request.setAttribute("error", "请先登录再进行充值操作");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // 2. 从sessionStorage获取充值金额和支付方式
        String amountStr = (String) session.getAttribute("rechargeAmount");
        String paymentMethod = (String) session.getAttribute("rechargeMethod");

        // 从请求参数中获取（双重保障）
        if (amountStr == null || amountStr.isEmpty()) {
            amountStr = request.getParameter("amount");
        }
        if (paymentMethod == null || paymentMethod.isEmpty()) {
            paymentMethod = request.getParameter("method");
        }

        // 3. 验证金额
        if (amountStr == null || amountStr.trim().isEmpty()) {
            request.setAttribute("error", "充值金额不能为空");
            request.getRequestDispatcher("recharge_amount.jsp").forward(request, response);
            return;
        }

        BigDecimal rechargeAmount;//转换类型
        try {
            rechargeAmount = new BigDecimal(amountStr);
            if (rechargeAmount.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "充值金额必须大于0");
                request.getRequestDispatcher("recharge_amount.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "金额格式错误，请重新输入");
            request.getRequestDispatcher("recharge_amount.jsp").forward(request, response);
            return;
        }

        // 4. 数据库操作：更新余额
        Connection conn = null;
        try {
            conn = DatabaseUtil.getConnection();
            conn.setAutoCommit(false); // 开启事务

            // 4.1 获取当前用户余额
            BigDecimal currentBalance = userDAO.getBalanceById(currentUser.getId());
            if (currentBalance == null) {
                currentBalance = BigDecimal.ZERO;
            }

            // 4.2 计算新余额（当前余额 + 充值金额）
            BigDecimal newBalance = currentBalance.add(rechargeAmount);

            // 4.3 更新数据库中的余额
            boolean updateSuccess = userDAO.updateBalance(conn, currentUser.getId(), newBalance);
            if (!updateSuccess) {
                throw new Exception("更新用户余额失败");
            }

            // 4.4 提交事务
            conn.commit();

            // 4.5 更新session中的用户对象
            currentUser.setBalance(newBalance);
            session.setAttribute("user", currentUser);

            // 5. 准备跳转成功页面的数据
            request.setAttribute("rechargeAmount", rechargeAmount);
            request.setAttribute("newBalance", newBalance);
            request.setAttribute("paymentMethod", paymentMethod);

            // 6. 跳转到充值成功页面
            request.getRequestDispatcher("recharge_success.jsp").forward(request, response);

        } catch (Exception e) {
            // 异常时回滚事务
            if (conn != null) {
                try {
                    conn.rollback();
                    logger.log(Level.WARNING, "充值事务已回滚");
                } catch (SQLException ex) {
                    logger.log(Level.SEVERE, "事务回滚失败", ex);
                }
            }
            logger.log(Level.SEVERE, "充值处理失败", e);
            request.setAttribute("error", "充值失败：" + e.getMessage());
            request.getRequestDispatcher("recharge_confirm.jsp").forward(request, response);
        } finally {
            // 关闭数据库连接
            if (conn != null) {
                try {
                    conn.close();
                } catch (SQLException e) {
                    logger.log(Level.SEVERE, "数据库连接关闭失败", e);
                }
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // GET请求重定向到充值金额页面
        response.sendRedirect("recharge_amount.jsp");
    }
}
