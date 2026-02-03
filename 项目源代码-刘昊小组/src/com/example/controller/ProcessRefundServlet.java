package com.example.controller;

import com.example.dao.UserDAO;
import com.example.dao.RefundRecordDAO;
import com.example.model.User;
import com.example.model.RefundRecord;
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
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;

@WebServlet("/ProcessRefundServlet")
public class ProcessRefundServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = Logger.getLogger(ProcessRefundServlet.class.getName());
    private UserDAO userDAO = new UserDAO();
    private RefundRecordDAO refundRecordDAO = new RefundRecordDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        // 1. 获取请求参数
        String amountStr = request.getParameter("amount");
        String method = request.getParameter("method");
        String methodName = request.getParameter("methodName"); // 获取方式名称
        String userIdStr = request.getParameter("userId");

        // 2. 验证参数
        if (amountStr == null || amountStr.trim().isEmpty() ||
                userIdStr == null || userIdStr.trim().isEmpty() ||
                method == null || method.trim().isEmpty() ||
                methodName == null || methodName.trim().isEmpty()) {
            request.setAttribute("error", "参数不完整，请重新操作");
            request.getRequestDispatcher("refund_method.jsp").forward(request, response);
            return;
        }

        // 3. 解析用户ID和金额
        int userId;
        BigDecimal refundAmount;
        try {
            userId = Integer.parseInt(userIdStr);
            refundAmount = new BigDecimal(amountStr);

            if (refundAmount.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "退款金额必须大于0");
                request.getRequestDispatcher("refund_method.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "数据格式错误，请重新操作");
            request.getRequestDispatcher("refund_method.jsp").forward(request, response);
            return;
        }

        // 4. 数据库操作：处理退款
        Connection conn = null;
        try {
            conn = DatabaseUtil.getConnection();
            conn.setAutoCommit(false); // 开启事务

            // 4.1 获取当前余额
            BigDecimal currentBalance = userDAO.getBalanceById(userId);
            if (currentBalance == null) {
                currentBalance = BigDecimal.ZERO;
            }

            // 4.2 检查余额是否充足
            if (currentBalance.compareTo(refundAmount) < 0) {
                throw new Exception("余额不足，无法完成退款");
            }

            // 4.3 计算新余额（当前余额 - 退款金额）
            BigDecimal newBalance = currentBalance.subtract(refundAmount);

            // 4.4 更新用户余额
            boolean updateSuccess = userDAO.updateBalance(conn, userId, newBalance);
            if (!updateSuccess) {
                throw new Exception("更新余额失败");
            }

            // 4.5 记录退款记录（仅记录，不实际处理支付渠道）
            RefundRecord record = new RefundRecord();
            record.setUserId(userId);
            record.setAmount(refundAmount);
            record.setMethod(method);
            record.setStatus("COMPLETED"); // 直接标记为已完成，因为不需要实际处理支付渠道
            record.setCreateTime(new Date());
            record.setCompleteTime(new Date());

            int recordId = refundRecordDAO.insert(conn, record);
            if (recordId <= 0) {
                throw new Exception("记录退款信息失败");
            }

            // 4.6 提交事务
            conn.commit();

            // 4.7 更新session中的用户余额
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");
            if (user != null && user.getId() == userId) {
                user.setBalance(newBalance);
                session.setAttribute("user", user);
            }

            // 5. 准备退款成功页面需要的数据
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            request.setAttribute("refundAmount", refundAmount.setScale(2, BigDecimal.ROUND_HALF_UP));
            request.setAttribute("methodName", methodName); // 传递方式名称
            request.setAttribute("refundTime", sdf.format(new Date()));
            request.setAttribute("currentBalance", newBalance.setScale(2, BigDecimal.ROUND_HALF_UP));

            // 6. 跳转到成功页面
            request.getRequestDispatcher("refund_success.jsp").forward(request, response);

        } catch (Exception e) {
            // 回滚事务
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ex) {}
            }
            logger.log(Level.SEVERE, "退款失败", e);
            request.setAttribute("error", "退款失败：" + e.getMessage());
            request.getRequestDispatcher("refund_method.jsp").forward(request, response);
        } finally {
            // 关闭连接
            if (conn != null) {
                try { conn.close(); } catch (SQLException e) {}
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 防止直接访问，重定向到退款首页
        response.sendRedirect("refund_index.jsp");
    }
}

