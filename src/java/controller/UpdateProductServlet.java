/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import data.dao.ProductDao;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.nio.file.Paths;
import java.util.List;
import model.Category;
import model.Product;

/**
 *
 * @author 21T10
 */
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 10,  // 10MB
    maxRequestSize = 1024 * 1024 * 50 // 50MB
)
@WebServlet(name = "UpdateProductServlet", urlPatterns = {"/updateProduct"})
public class UpdateProductServlet extends HttpServlet {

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
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UpdateProductServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet UpdateProductServlet at " + request.getContextPath() + "</h1>");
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
        // Lấy id từ request và parse sang int
        String idStr = request.getParameter("id");
        int id = Integer.parseInt(idStr);

        // Gọi DAO để lấy sản phẩm theo id
        ProductDao productDao = Database.getProductDao();
        Product product = productDao.getProductById(id);

        // Đặt attribute để JSP hiển thị
        request.setAttribute("product", product);
        request.setAttribute("title", "Update Product page");

        request.getRequestDispatcher("./views/updateProduct.jsp").include(request, response);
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
        HttpSession session = request.getSession();

        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String quantityStr = request.getParameter("quantity");
        String statusStr = request.getParameter("status");

        String Price_Regex = "^\\d+(\\.\\d+)?$";
        String Quantity_Regex = "^\\d+$";
        String Status_Regex = "^(true|false|0|1)$";

        boolean err = false;

        if (priceStr == null || !priceStr.matches(Price_Regex)) {
            session.setAttribute("err_price", "Price is invalid!");
            err = true;
        } else {
            session.removeAttribute("err_price");
        }

        if (quantityStr == null || !quantityStr.matches(Quantity_Regex)) {
            session.setAttribute("err_quantity", "Quantity is invalid!");
            err = true;
        } else {
            session.removeAttribute("err_quantity");
        }

        if (statusStr == null || !statusStr.matches(Status_Regex)) {
            session.setAttribute("err_status", "Status is invalid!");
            err = true;
        } else {
            session.removeAttribute("err_status");
        }

        if (err) {
            response.sendRedirect("updateProduct?id=" + idStr);
            return;
        }

        int id = Integer.parseInt(idStr);
        double price = Double.parseDouble(priceStr);
        int quantity = Integer.parseInt(quantityStr);
        boolean status = statusStr.equals("true") || statusStr.equals("1");

        Product existing = Database.getProductDao().findProduct(name);
        if (existing != null && existing.getId() != id) {
            session.setAttribute("exist_product", "Product already exists in database");
            response.sendRedirect("updateProduct?id=" + id);
            return;
        }

        // Nếu có upload ảnh thì xử lý bằng Part, còn nếu không thì giữ ảnh cũ
        Part filePart = request.getPart("image");
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String imagePath;
        if (fileName == null || fileName.isEmpty()) {
            imagePath = Database.getProductDao().findProduct(id).getImage();
        } else {
            String uploadPath = getServletContext().getRealPath("/assets/images");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();
            filePart.write(uploadPath + File.separator + fileName);
            imagePath = fileName;
        }

        Database.getProductDao().updateProduct(id, name, imagePath, price, quantity, status);

        Product product = Database.getProductDao().findProduct(id);
        session.setAttribute("update_product", product);
        session.removeAttribute("exist_product");
        response.sendRedirect("admin");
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
