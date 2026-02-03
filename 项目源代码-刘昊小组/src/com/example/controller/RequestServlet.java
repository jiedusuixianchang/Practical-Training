package com.example.controller;

import com.example.dao.ContactDAO;
import com.example.dao.RequestDAO;
import com.example.dao.UserDAO;
import com.example.model.Contact;
import com.example.model.Request;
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

public class RequestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final Logger logger = Logger.getLogger(RequestServlet.class.getName());
    private RequestDAO requestDAO = new RequestDAO();
    private UserDAO userDAO = new UserDAO();
    private ContactDAO contactDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        try {
            contactDAO = new ContactDAO();
            logger.log(Level.INFO, "RequestServlet初始化：ContactDAO实例化成功");
        } catch (Exception e) {
            logger.log(Level.SEVERE, "RequestServlet初始化：ContactDAO实例化失败！", e);
            throw new ServletException("初始化ContactDAO失败", e);
        }
    }

    // 显示联系人列表，供选择请求打款的对象
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        logger.log(Level.INFO, "===== 进入RequestServlet的doGet方法 =====");

        // 验证用户登录状态
        User currentUser = (User) request.getSession().getAttribute("user");
        if (currentUser == null) {
            logger.log(Level.WARNING, "未登录用户尝试访问打款请求页面");
            request.setAttribute("error", "请先登录");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        logger.log(Level.INFO, "当前登录用户ID: " + currentUser.getId());

        try {
            // 查询联系人
            List<Contact> contacts = contactDAO.getContactsByUserId(currentUser.getId());
            logger.log(Level.INFO, "查询到联系人数量：" + (contacts != null ? contacts.size() : 0));

            // 转发到选择联系人页面
            request.setAttribute("contacts", contacts);
            request.getRequestDispatcher("request_select_contact.jsp").forward(request, response);

        } catch (Exception e) {
            logger.log(Level.SEVERE, "联系人查询失败", e);
            request.setAttribute("error", "获取联系人失败：" + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }

        logger.log(Level.INFO, "===== 退出RequestServlet的doGet方法 =====");
    }

    // 处理打款请求提交
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        logger.log(Level.INFO, "===== 进入RequestServlet的doPost方法 =====");

        // 1. 验证用户登录状态
        User currentUser = (User) request.getSession().getAttribute("user");
        if (currentUser == null) {
            logger.log(Level.WARNING, "未登录用户尝试发起打款请求");
            request.setAttribute("error", "请先登录后再进行操作");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        logger.log(Level.INFO, "当前登录用户ID: " + currentUser.getId() + ", 用户名: " + currentUser.getUsername());

        // 2. 获取请求参数
        String targetUserIdStr = request.getParameter("target_user_id");
        String amountStr = request.getParameter("amount");
        String description = request.getParameter("description");
        String remarkName = request.getParameter("remarkName");

        // 打印接收的参数
        logger.log(Level.INFO, "接收参数：");
        logger.log(Level.INFO, "target_user_id: " + (targetUserIdStr == null ? "null" : targetUserIdStr));
        logger.log(Level.INFO, "amount: " + (amountStr == null ? "null" : amountStr));
        logger.log(Level.INFO, "description: " + (description == null ? "null" : description));
        logger.log(Level.INFO, "remarkName: " + (remarkName == null ? "null" : remarkName));

        // 3. 参数校验
        if (!validateParameters(request)) {
            logger.log(Level.WARNING, "参数校验失败，错误信息: " + request.getAttribute("error"));
            request.getRequestDispatcher("request_confirm.jsp").forward(request, response);
            return;
        }

        // 4. 解析参数
        int targetUserId;
        BigDecimal amount;
        try {
            targetUserId = Integer.parseInt(targetUserIdStr);
            amount = new BigDecimal(amountStr);
            logger.log(Level.INFO, "参数解析成功 - targetUserId: " + targetUserId + ", amount: " + amount);
        } catch (NumberFormatException e) {
            logger.log(Level.SEVERE, "参数解析失败", e);
            request.setAttribute("error", "参数格式错误：请输入有效的数字");
            request.getRequestDispatcher("request_confirm.jsp").forward(request, response);
            return;
        }

        // 5. 业务逻辑处理
        Connection conn = null;
        try {
            conn = DatabaseUtil.getConnection();
            conn.setAutoCommit(false);
            logger.log(Level.INFO, "数据库连接开启，事务已禁用自动提交");

            // 5.1 校验目标用户是否存在
            User targetUser = userDAO.getUserById(targetUserId, conn);
            if (targetUser == null) {
                throw new Exception("目标用户不存在，请检查信息");
            }
            logger.log(Level.INFO, "目标用户验证通过，ID: " + targetUserId);

            // 5.2 创建并保存打款请求
            Request requestObj = createRequest(currentUser.getId(), targetUserId, amount, description);
            if (!requestDAO.addRequest(requestObj, conn)) {
                throw new Exception("打款请求保存失败");
            }
            logger.log(Level.INFO, "打款请求保存成功");

            // 5.3 提交事务
            conn.commit();
            logger.log(Level.INFO, "事务提交成功");

            // 5.4 跳转至成功页面
            request.setAttribute("request", requestObj);
            request.setAttribute("targetUserName", remarkName != null ? remarkName : targetUser.getUsername());
            request.getRequestDispatcher("request_success.jsp").forward(request, response);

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
            logger.log(Level.SEVERE, "打款请求处理失败", e);
            request.setAttribute("error", e.getMessage());
            // 回传参数，避免用户重新输入
            request.setAttribute("target_user_id", targetUserIdStr);
            request.setAttribute("remarkName", remarkName);
            request.getRequestDispatcher("request_confirm.jsp").forward(request, response);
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
            logger.log(Level.INFO, "===== 退出RequestServlet的doPost方法 =====");
        }
    }

    /**
     * 参数校验方法
     */
    private boolean validateParameters(HttpServletRequest request) {
        String targetUserIdStr = request.getParameter("target_user_id");
        String amountStr = request.getParameter("amount");

        // 非空校验
        if (isEmpty(targetUserIdStr)) {
            request.setAttribute("error", "收款方ID为必填项");
            return false;
        }
        if (isEmpty(amountStr)) {
            request.setAttribute("error", "请求金额为必填项");
            return false;
        }

        // 格式校验
        try {
            // 校验target_user_id为正整数
            int targetUserId = Integer.parseInt(targetUserIdStr);
            if (targetUserId <= 0) {
                request.setAttribute("error", "目标用户ID必须为正整数");
                return false;
            }

            // 校验金额为正数且最多两位小数
            BigDecimal amount = new BigDecimal(amountStr);
            if (amount.compareTo(BigDecimal.ZERO) <= 0) {
                request.setAttribute("error", "请求金额必须大于0");
                return false;
            }
            if (amount.scale() > 2) {
                request.setAttribute("error", "请求金额最多只能保留两位小数");
                return false;
            }

        } catch (NumberFormatException e) {
            request.setAttribute("error", "参数格式错误：目标用户ID必须为数字，金额应为合法数字");
            return false;
        }

        return true;
    }
    /**
     * 创建打款请求记录
     */
    private Request createRequest(int requesterId, int targetUserId, BigDecimal amount, String description) {
        Timestamp createdAt = new Timestamp(System.currentTimeMillis());

        Request request = new Request();
        request.setRequesterId(requesterId);
        request.setTargetUserId(targetUserId);
        request.setAmount(amount);
        request.setDescription((description != null && !description.trim().isEmpty()) ? description : "请求打款");
        request.setStatus("PENDING");
        request.setCreatedAt(createdAt);

        return request;
    }

    /**
     * 字符串空值判断
     */
    private boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }
}
