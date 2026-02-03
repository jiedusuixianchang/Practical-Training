package com.example.controller;

import com.example.dao.TransactionDAO;
import com.example.model.Transaction;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

public class WalletServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private TransactionDAO transactionDAO = new TransactionDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        // 检查用户是否登录
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 获取用户的交易记录
        List<Transaction> transactions = transactionDAO.getTransactionsByUserId(user.getId());

        // 将交易记录存入请求属性，传递给JSP
        request.setAttribute("transactions", transactions);

        // 转发到钱包页面
        request.getRequestDispatcher("wallet.jsp").forward(request, response);
    }
}
