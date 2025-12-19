package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Product;
import model.ProductItem;
import data.dao.ProductItemDao;
import data.impl.ProductItemImpl;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "ItemServlet", urlPatterns = {"/item"})
public class ItemServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("title", "Thông tin sản phẩm");
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        HttpSession session = request.getSession();
        Object user = session.getAttribute("user");

        // Xử lý thêm vào giỏ hàng nếu có tham số id_product và quantity
        String idProductParam = request.getParameter("id_product");
        String quantityParam = request.getParameter("quantity");

        if (idProductParam != null && quantityParam != null) {
            if (user == null) {
                response.sendRedirect("login");
                return;
            }

            int idProduct = Integer.parseInt(idProductParam);
            int quantity = Integer.parseInt(quantityParam);

            List<Product> cart = (List<Product>) session.getAttribute("cart");
            if (cart == null) cart = new ArrayList<>();

            boolean found = false;
            for (Product p : cart) {
                if (p.getId() == idProduct) {
                    p.setQuantity(p.getQuantity() + quantity);
                    found = true;
                    break;
                }
            }

            if (!found) {
                Product product = new ProductItemImpl().findProductById(idProduct);
                product.setQuantity(quantity);
                cart.add(product);
            }

            session.setAttribute("cart", cart);
            response.sendRedirect("item?id=" + idProduct); 
            return;
        }

        // Hiển thị sản phẩm theo id
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.getWriter().println("<h3 style='color:red'>Thiếu mã sản phẩm</h3>");
            return;
        }

        int id = Integer.parseInt(idParam);
        ProductItemDao dao = new ProductItemImpl();

        Product product = dao.findProductById(id);
        List<ProductItem> images = dao.findImagesByProductId(id);

        if (product == null) {
            response.getWriter().println("<h3 style='color:red'>Không tìm thấy sản phẩm</h3>");
            return;
        }

        request.setAttribute("product", product);
        request.setAttribute("images", images);
        request.getRequestDispatcher("./views/item.jsp").include(request, response);
    }
}
