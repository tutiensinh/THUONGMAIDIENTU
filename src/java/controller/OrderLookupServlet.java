/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import database.OrderDAO;
import model.Order;
import model.OrderItem;
import java.util.List;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.ArrayList;

/**
 *
 * @author NGOCTU
 */
public class OrderLookupServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try ( PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet OrderLookupServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet OrderLookupServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Chỉ hiển thị trang tra cứu
        request.getRequestDispatcher("order-lookup.jsp").forward(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       // 1. Lấy mã đơn hàng từ form
    String orderIdStr = request.getParameter("orderId");
    
    OrderDAO dao = new OrderDAO();
    List<Order> orders = new ArrayList<>();
    
    try {
        // 2. Chuyển đổi sang số nguyên và gọi DAO
        int orderId = Integer.parseInt(orderIdStr);
        orders = dao.findOrderById(orderId);
    } catch (NumberFormatException e) {
        // Xử lý nếu người dùng nhập không phải số
        request.setAttribute("errorMessage", "Mã đơn hàng phải là số!");
        request.getRequestDispatcher("order-lookup.jsp").forward(request, response);
        return;
    }

    // 3. Gửi dữ liệu sang trang kết quả
    request.setAttribute("orders", orders);
    request.setAttribute("searchTerm", orderIdStr); // Để hiển thị lại mã đã tìm
    
    // Nếu không tìm thấy
    if(orders.isEmpty()){
        request.setAttribute("error", "notfound");
    }
    
    request.getRequestDispatcher("order-results.jsp").forward(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
