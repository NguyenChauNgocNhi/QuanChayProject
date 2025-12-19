/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import model.Category;
import model.Product;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author 21T10
 */
@WebServlet(name = "HomeServlet", urlPatterns = {"/home"})
public class HomeServlet extends HttpServlet {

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
            out.println("<title>Servlet HomeServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet HomeServlet at " + request.getContextPath() + "</h1>");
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
        request.setAttribute("title", "Home page");
        
        // Lấy toàn bộ danh mục và sản phẩm
        List<Category> listCategory = Database.getCategoryDao().findALL();
        List<Product> listProduct = Database.getProductDao().findALL();
        request.setAttribute("listCategory", listCategory);

        // Thêm sản phẩm vào giỏ nếu có
        addProductToCart(request);

        // Tính số lượng sản phẩm trong giỏ
        List<Product> cart = (List<Product>) request.getSession().getAttribute("cart");
        int cartSize = 0;
        if (cart != null) {
            for (Product p : cart) {
                cartSize += p.getQuantity(); 
            }
        }
        HttpSession session = request.getSession();
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        request.setAttribute("cartSize", cartSize);
        
        // Lấy danh sách sản phẩm
        String keyword = request.getParameter("keyword");

        if (keyword != null && !keyword.trim().isEmpty()) {
            listProduct = Database.getProductDao().findByName(keyword.trim());
            request.setAttribute("searchKeyword", keyword);
        } else {
            listProduct = Database.getProductDao().findALL();
        }
        
        // Lọc sản phẩm theo danh mục nếu có
        String idCategoryParam = request.getParameter("id_category");
        if (idCategoryParam != null && !idCategoryParam.isEmpty()) {
            try {
                int idCategory = Integer.parseInt(idCategoryParam);

                List<Product> filteredProducts = new ArrayList<>();
                for (Product p : listProduct) {
                    if (p.getId_category() == idCategory) {
                        filteredProducts.add(p);
                    }
                }

                Category selectedCategory = null;
                for (Category c : listCategory) {
                    if (c.getId() == idCategory) {
                        selectedCategory = c;
                        break;
                    }
                }

                request.setAttribute("listProduct", filteredProducts);
                request.setAttribute("selectedCategory", selectedCategory);

            } catch (NumberFormatException e) {
                request.setAttribute("listProduct", listProduct);
            }
        } else {
            request.setAttribute("listProduct", listProduct);
        }
            request.getRequestDispatcher("./views/home.jsp").include(request, response);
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
    
    void addProductToCart(HttpServletRequest request) {
        String idParam = request.getParameter("id_product");
        String quantityParam = request.getParameter("quantity");

        int id_product = 0;
        int quantity = 1;  // mặc định 1

        // kiểm tra id sản phẩm
        if (idParam != null && idParam.matches("\\d+")) {
            id_product = Integer.parseInt(idParam);
        }

        // kiểm tra số lượng được nhập
        if (quantityParam != null && quantityParam.matches("\\d+")) {
            quantity = Integer.parseInt(quantityParam);
            if (quantity <= 0) quantity = 1;
        }

        // lấy giỏ hàng hiện tại
        List<Product> cart = (List<Product>) request.getSession().getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();

        if (id_product > 0) {

            Product product = Database.getProductDao().findProduct(id_product);
            boolean isProductInCart = false;

            for (Product pro : cart) {
                if (pro.getId() == id_product) {
                    pro.setQuantity(pro.getQuantity() + quantity);   // Cộng số lượng được chọn
                    isProductInCart = true;
                    break;
                }
            }

            if (!isProductInCart) {
                product.setQuantity(quantity);
                cart.add(product);
            }

            request.getSession().setAttribute("cart", cart);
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
