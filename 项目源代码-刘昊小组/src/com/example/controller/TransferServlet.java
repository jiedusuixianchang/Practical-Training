package com.example.controller;

import com.example.dao.ContactDAO;
import com.example.dao.TransactionDAO;
import com.example.dao.UserDAO;
import com.example.model.Contact;
import com.example.model.Transaction;
import com.example.model.User;
import com.example.util.DatabaseUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class TransferServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = Logger.getLogger(TransferServlet.class.getName());
    private TransactionDAO transactionDAO = new TransactionDAO();
    private UserDAO userDAO = new UserDAO();
    private ContactDAO contactDAO; // 延迟初始化，在init()中实例化

    @Override
    public void init() throws ServletException {
        super.init();
        try {
            // 初始化ContactDAO，确保资源加载正确
            contactDAO = new ContactDAO();
            logger.log(Level.INFO, "TransferServlet初始化：ContactDAO实例化成功");
        } catch (Exception e) {
            logger.log(Level.SEVERE, "TransferServlet初始化：ContactDAO实例化失败！", e);
            throw new ServletException("初始化ContactDAO失败", e); // 抛出异常，阻止Servlet加载
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        logger.log(Level.INFO, "===== 进入TransferServlet的doPost方法 =====");

        // 1. 验证用户登录状态
        User currentUser = (User) request.getSession().getAttribute("user");
        if (currentUser == null) {
            logger.log(Level.WARNING, "未登录用户尝试发起转账");
            request.setAttribute("error", "请先登录后再进行转账操作");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        logger.log(Level.INFO, "当前登录用户ID: " + currentUser.getId() + ", 用户名: " + currentUser.getUsername());

        // 2. 获取请求参数
        String contactUserIdStr = request.getParameter("contact_user_id");
        String amountStr = request.getParameter("amount");
        String description = request.getParameter("description");
        String remarkName = request.getParameter("remarkName");
        String contactEmail = request.getParameter("contactEmail");

        // 打印接收的参数
        logger.log(Level.INFO, "接收参数：");
        logger.log(Level.INFO, "contact_user_id: " + (contactUserIdStr == null ? "null" : contactUserIdStr));
        logger.log(Level.INFO, "amount: " + (amountStr == null ? "null" : amountStr));
        logger.log(Level.INFO, "description: " + (description == null ? "null" : description));
        logger.log(Level.INFO, "remarkName: " + (remarkName == null ? "null" : remarkName));
        logger.log(Level.INFO, "contactEmail: " + (contactEmail == null ? "null" : contactEmail));

        // 3. 参数校验
        if (!validateParameters(request)) {
            logger.log(Level.WARNING, "参数校验失败，错误信息: " + request.getAttribute("error"));
            request.getRequestDispatcher("transfer_confirm.jsp").forward(request, response);
            return;
        }

        // 4. 解析参数
        int receiverId;
        BigDecimal amount;
        try {
            receiverId = Integer.parseInt(contactUserIdStr);
            amount = new BigDecimal(amountStr);
            logger.log(Level.INFO, "参数解析成功 - receiverId: " + receiverId + ", amount: " + amount);
        } catch (NumberFormatException e) {
            logger.log(Level.SEVERE, "参数解析失败", e);
            request.setAttribute("error", "参数格式错误：请输入有效的数字");
            request.getRequestDispatcher("transfer_confirm.jsp").forward(request, response);
            return;
        }

        // 5. 业务逻辑处理（事务管理）
        Connection conn = null;
        try {
            conn = DatabaseUtil.getConnection();
            conn.setAutoCommit(false);
            logger.log(Level.INFO, "数据库连接开启，事务已禁用自动提交");

            // 5.1 校验收款用户是否存在
            User receiver = userDAO.getUserById(receiverId, conn);
            if (receiver == null) {
                throw new Exception("收款用户不存在，请检查收款方信息");
            }
            logger.log(Level.INFO, "收款用户验证通过，ID: " + receiverId);

            // 5.2 验证余额是否充足
            BigDecimal currentBalance = currentUser.getBalance();
            if (currentBalance == null) {
                throw new Exception("获取账户余额失败，请重试");
            }
            if (currentBalance.compareTo(amount) < 0) {
                throw new Exception("账户余额不足，当前可用余额：" + currentBalance + "元");
            }
            logger.log(Level.INFO, "余额验证通过，当前余额: " + currentBalance + ", 转账金额: " + amount);

            // 5.3 更新转账方余额
            BigDecimal newSenderBalance = currentBalance.subtract(amount);
// 修正参数顺序：Connection作为第一个参数
            userDAO.updateBalance(conn, currentUser.getId(), newSenderBalance);
            logger.log(Level.INFO, "转账方余额更新：" + currentBalance + " → " + newSenderBalance);

// 5.4 更新收款方余额
            BigDecimal receiverBalance = (receiver.getBalance() == null) ? BigDecimal.ZERO : receiver.getBalance();
            BigDecimal newReceiverBalance = receiverBalance.add(amount);
// 修正参数顺序：Connection作为第一个参数
            userDAO.updateBalance(conn, receiverId, newReceiverBalance);
            logger.log(Level.INFO, "收款方余额更新：" + receiverBalance + " → " + newReceiverBalance);


            // 5.5 创建并保存交易记录（修复：传入当前用户ID作为userId）
            Transaction transaction = createTransaction(
                    currentUser.getId(),  // 传入转账方ID作为交易的userId
                    receiverId,
                    amount,
                    description
            );
            if (!transactionDAO.addTransaction(transaction, conn)) {
                throw new Exception("交易记录保存失败");
            }
            logger.log(Level.INFO, "交易记录保存成功，关联用户ID: " + currentUser.getId());

            // 5.6 提交事务并更新会话
            conn.commit();
            currentUser.setBalance(newSenderBalance);
            request.getSession().setAttribute("user", currentUser);
            logger.log(Level.INFO, "事务提交成功，会话已更新");

            // 5.7 跳转至成功页面
            request.setAttribute("transaction", transaction);
            request.setAttribute("receiverName", remarkName != null ? remarkName : receiver.getUsername());
            request.setAttribute("receiverEmail", contactEmail);
            request.getRequestDispatcher("transfer_success.jsp").forward(request, response);

        } catch (Exception e) {
            // 异常处理：回滚事务
            if (conn != null) {
                try {
                    conn.rollback();
                    logger.log(Level.INFO, "事务已回滚");
                } catch (SQLException ex) {
                    logger.log(Level.SEVERE, "事务回滚失败", ex);
                }
            }
            logger.log(Level.SEVERE, "转账处理失败", e);
            request.setAttribute("error", e.getMessage());
            // 回传参数，避免用户重新输入
            request.setAttribute("contact_user_id", contactUserIdStr);
            request.setAttribute("remarkName", remarkName);
            request.setAttribute("contactEmail", contactEmail);
            request.getRequestDispatcher("transfer_confirm.jsp").forward(request, response);
        } finally {
            // 关闭数据库连接
            if (conn != null) {
                try {
                    conn.close();
                    logger.log(Level.INFO, "数据库连接已关闭");
                } catch (SQLException e) {
                    logger.log(Level.SEVERE, "数据库连接关闭失败", e);
                }
            }
            logger.log(Level.INFO, "===== 退出TransferServlet的doPost方法 =====");
        }
    }


    /**
     * 参数校验方法
     */
    private boolean validateParameters(HttpServletRequest request) {
        String contactUserIdStr = request.getParameter("contact_user_id");
        String amountStr = request.getParameter("amount");

        // 非空校验
        if (isEmpty(contactUserIdStr)) {
            request.setAttribute("error", "收款方ID为必填项");
            return false;
        }
        if (isEmpty(amountStr)) {
            request.setAttribute("error", "转账金额为必填项");
            return false;
        }

        // 格式校验
        try {
            // 校验contact_user_id为正整数
            int contactUserId = Integer.parseInt(contactUserIdStr);
            if (contactUserId <= 0) {
                request.setAttribute("error", "收款方ID必须为正整数");
                return false;
            }

            // 校验金额为正数且最多两位小数
            BigDecimal amount = new BigDecimal(amountStr);
            if (amount.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "转账金额必须大于0");
                return false;
            }
            if (amount.scale() > 2) {
                request.setAttribute("error", "转账金额最多只能保留两位小数");
                return false;
            }

        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误：收款方ID必须为数字，金额应为合法数字");
            return false;
        }

        return true;
    }

    /**
     * 创建交易记录
     * @param userId 转账方用户ID（关联到users表的id）
     * @param receiverId 收款方用户ID
     * @param amount 转账金额
     * @param description 交易描述
     * @return 交易记录对象
     */
    private Transaction createTransaction(int userId, int receiverId, BigDecimal amount, String description) {
        Timestamp transactionDate = new Timestamp(System.currentTimeMillis());

        Transaction transaction = new Transaction();
        transaction.setUserId(userId); // 设置外键关联的user_id，解决外键约束问题
        transaction.setAmount(amount);
        transaction.setType("EXPENSE");
        transaction.setDescription((description != null && !description.trim().isEmpty()) ? description : "用户转账支出");
        transaction.setTransactionDate(transactionDate);
        transaction.setReceiverId(receiverId);

        return transaction;
    }

    /**
     * 字符串空值判断
     */
    private boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        logger.log(Level.INFO, "===== 进入TransferServlet的doGet方法 =====");

        try {
            // 验证当前用户
            User currentUser = (User) request.getSession().getAttribute("user");
            if (currentUser == null) {
                logger.log(Level.WARNING, "未登录用户访问联系人列表");
                request.setAttribute("error", "请先登录");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }
            logger.log(Level.INFO, "当前登录用户：" + currentUser.getId());

            // 校验ContactDAO
            if (contactDAO == null) {
                throw new ServletException("ContactDAO未初始化");
            }

            // 查询联系人
            List<Contact> contacts = contactDAO.getContactsByUserId(currentUser.getId());
            logger.log(Level.INFO, "查询到联系人数量：" + (contacts != null ? contacts.size() : 0));

            // 转发到选择页面
            request.setAttribute("contacts", contacts);
            request.getRequestDispatcher("transfer_select_contact.jsp").forward(request, response);

        } catch (Exception e) {
            logger.log(Level.SEVERE, "联系人查询失败", e);
            request.setAttribute("error", "获取联系人失败：" + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }

        logger.log(Level.INFO, "===== 退出TransferServlet的doGet方法 =====");
    }
}

