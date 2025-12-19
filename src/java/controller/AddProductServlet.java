/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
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
import model.User;

/**
 *
 * @author 21T10
 */
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 10,  // 10MB
    maxRequestSize = 1024 * 1024 * 50 // 50MB
)
@WebServlet(name = "AddProductServlet", urlPatterns = {"/addProduct"})
public class AddProductServlet extends HttpServlet {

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
            out.println("<title>Servlet AddProductServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AddProductServlet at " + request.getContextPath() + "</h1>");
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
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }
        request.setAttribute("title", "Add Product page");
        List<Category> listCategory = Database.getCategoryDao().findALL();
        request.setAttribute("listCategory", listCategory);
        request.getRequestDispatcher("./views/addProduct.jsp").include(request, response);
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
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        String err_price="", err_quantity="", err_status="", err_id_category=""; 
        String name = request.getParameter("name");
        String priceStr = request.getParameter("price");
        String quantityStr = request.getParameter("quantity");
        String statusStr = request.getParameter("status");
        String idCategoryStr = request.getParameter("id_category");

        // Xử lý ảnh upload
        Part filePart = request.getPart("image");
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();

        String imagePath;
        if (fileName == null || fileName.isEmpty()) {
            // Không có ảnh được chọn → dùng ảnh mặc định
            imagePath = "no_image.png";
        } else {
            // Có ảnh → lưu vào thư mục
            String uploadPath = getServletContext().getRealPath("/assets/images");
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            filePart.write(uploadPath + File.separator + fileName);
            imagePath = fileName;
        }

        // Regex kiểm tra
        String Price_Regex = "^\\d+(\\.\\d+)?$";
        String Quantity_Regex = "^\\d+$";
        String Status_Regex = "^(true|false|0|1)$";
        String IdCategory_Regex = "^\\d+$";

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

        if (idCategoryStr == null || !idCategoryStr.matches(IdCategory_Regex)) {
            session.setAttribute("err_id_category", "Category ID is invalid!");
            err = true;
        } else {
            session.removeAttribute("err_id_category");
        }

        if (err) {
            response.sendRedirect("addProduct");
            return;
        }

        double price = Double.parseDouble(priceStr);
        int quantity = Integer.parseInt(quantityStr);
        boolean status = statusStr.equals("true") || statusStr.equals("1");
        int idCategory = Integer.parseInt(idCategoryStr);

        if (Database.getProductDao().findProduct(name) != null) {
            session.setAttribute("exist_product", "Product already exists in database");
            response.sendRedirect("addProduct");
        } else {
            Database.getProductDao().insertProduct(name, imagePath, price, quantity, status, idCategory);
            Product product = Database.getProductDao().findProduct(name);
            session.setAttribute("new_product", product);
            session.removeAttribute("exist_product");
            response.sendRedirect("admin");
        }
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
