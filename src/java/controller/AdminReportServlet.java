/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import database.OrderDAO;
import model.RevenueItem;
import java.util.List;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;

/**
 *
 * @author NGOCTU
 */
@WebServlet(name = "AdminReportServlet", urlPatterns = {"/admin/report"})
public class AdminReportServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminReportServlet</title>");            
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminReportServlet at " + request.getContextPath() + "</h1>");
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
        String action = request.getParameter("action");
        OrderDAO dao = new OrderDAO();
        List<RevenueItem> listStats = dao.getRevenueStats();

        // --- XỬ LÝ XUẤT EXCEL ---
        if ("export".equals(action)) {
            exportToExcel(response, listStats);
            return;
        }

        // --- XỬ LÝ HIỂN THỊ BÁO CÁO ---
        // Tính tổng số liệu để hiển thị lên thẻ Card
        double totalRevenue = 0;
        int totalOrders = 0;
        for (RevenueItem item : listStats) {
            totalRevenue += item.getDoanhThu();
            totalOrders += item.getSoDonHang();
        }

        request.setAttribute("listStats", listStats);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("totalOrders", totalOrders);
        
        request.getRequestDispatcher("report.jsp").forward(request, response);
    }

    // Hàm xuất Excel đơn giản (tạo HTML table để Excel đọc)
    private void exportToExcel(HttpServletResponse response, List<RevenueItem> list) throws IOException {
        response.setContentType("application/vnd.ms-excel");
        response.setHeader("Content-Disposition", "attachment; filename=BaoCaoDoanhThu.xls");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        DecimalFormat df = new DecimalFormat("#,###");
        SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy");

        out.println("<html><head><meta charset='UTF-8'></head><body>");
        out.println("<h2 style='text-align:center'>BÁO CÁO DOANH THU</h2>");
        out.println("<table border='1' style='border-collapse:collapse; width:100%'>");
        out.println("<tr style='background-color:#4e73df; color:white; font-weight:bold;'>");
        out.println("<th>Ngày</th><th>Số Đơn Hàng</th><th>Doanh Thu (VNĐ)</th>");
        out.println("</tr>");

        for (RevenueItem item : list) {
            out.println("<tr>");
            out.println("<td style='text-align:center'>" + sdf.format(item.getNgay()) + "</td>");
            out.println("<td style='text-align:center'>" + item.getSoDonHang() + "</td>");
            out.println("<td style='text-align:right'>" + df.format(item.getDoanhThu()) + "</td>");
            out.println("</tr>");
        }
        out.println("</table></body></html>");
    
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
        processRequest(request, response);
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
