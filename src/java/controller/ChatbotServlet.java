package controller;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;
import java.util.Collections;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;
import data.impl.ProductImpl;

@WebServlet(name = "ChatbotServlet", urlPatterns = {"/chatbot"})
public class ChatbotServlet extends HttpServlet {

    private ProductImpl productDAO = new ProductImpl();

    // Biến trạng thái bật/tắt bot (mặc định bật)
    private static boolean isBotActive = true;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userMessage = request.getParameter("message");
        String toggle = request.getParameter("active"); // client có thể gửi active=true/false

        // Nếu client gửi tham số active thì cập nhật trạng thái
        if (toggle != null) {
            isBotActive = toggle.equalsIgnoreCase("true");
        }

        String reply = "";

        if (isBotActive) {
            reply = processMessage(userMessage);
        } else {
            reply = "(Bot đang tắt, không phản hồi)";
        }

        response.setContentType("application/json;charset=UTF-8");
        response.getWriter().write("{\"reply\":\"" + reply.replace("\n", "<br>") + "\"}");
    }

    private String processMessage(String userMessage) {
        if (userMessage == null || userMessage.trim().isEmpty()) {
            return "Xin lỗi, tôi chưa hiểu.";
        }

        String msg = userMessage.toLowerCase().trim();
        String reply;

        if (msg.contains("xin chào") || msg.contains("hello")) {
            reply = "Chào bạn 🌱! Tôi là Bot tìm món chay. Bạn có thể hỏi tôi về món khô, món nước, tráng miệng, hoặc lọc theo giá.";
        } else if (msg.contains("giá") || msg.contains(">") || msg.contains("<")) {
            reply = searchByPrice(msg);
        } else if (msg.contains("còn hàng") || msg.contains("available")) {
            reply = searchAvailableProducts();
        } else if (msg.contains("bún")) {
            reply = searchByKeyword("bún");
        } else if (msg.contains("canh")) {
            reply = searchByKeyword("canh");
        } else if (msg.contains("chay")) {
            reply = searchByKeyword("chay");
        } else if (msg.contains("khô")) {
            reply = searchByCategory(1);
        } else if (msg.contains("nước")) {
            reply = searchByCategory(2);
        } else if (msg.contains("tráng miệng") || msg.contains("chè")) {
            reply = searchByCategory(3);
        } else {
            reply = searchByName(msg);
        }

        return reply;
    }

    private String searchByPrice(String msg) {
        List<Product> products = productDAO.findALL();
        double price = extractPrice(msg);
        boolean greater = msg.contains(">");

        List<Product> matched = products.stream()
                .filter(p -> (greater && p.getPrice() > price) || (!greater && p.getPrice() < price))
                .collect(Collectors.toList());

        if (matched.isEmpty()) {
            return suggestOtherProducts("Không tìm thấy món với giá " + price);
        }

        StringBuilder sb = new StringBuilder();
        for (Product p : matched) {
            sb.append(p.getName()).append(" - ").append(p.getPrice()).append(" VND");
            sb.append(p.isStatus() ? " (còn hàng)" : " (hết hàng)").append("\n");
        }
        return sb.toString();
    }

    private double extractPrice(String msg) {
        String num = msg.replaceAll("[^0-9]", "");
        if (num.isEmpty()) return 0;
        try { return Double.parseDouble(num); } catch (Exception e) { return 0; }
    }

    private String searchByName(String msg) {
        List<Product> products = productDAO.findByName(msg);
        if (products.isEmpty()) {
            return suggestOtherProducts("Không tìm thấy món bạn cần.");
        }

        StringBuilder sb = new StringBuilder();
        for (Product p : products) {
            sb.append(p.getName()).append(" - ").append(p.getPrice()).append(" VND");
            sb.append(p.isStatus() ? " (còn hàng)" : " (hết hàng)").append("\n");
        }
        return sb.toString();
    }

    private String searchByKeyword(String keyword) {
        List<Product> products = productDAO.findALL().stream()
                .filter(p -> p.getName().toLowerCase().contains(keyword.toLowerCase()))
                .collect(Collectors.toList());

        if (products.isEmpty()) {
            return suggestOtherProducts("Không tìm thấy món chứa từ '" + keyword + "'.");
        }

        StringBuilder sb = new StringBuilder();
        for (Product p : products) {
            sb.append(p.getName()).append(" - ").append(p.getPrice()).append(" VND");
            sb.append(p.isStatus() ? " (còn hàng)" : " (hết hàng)").append("\n");
        }
        return sb.toString();
    }

    private String searchByCategory(int categoryId) {
        List<Product> products = productDAO.findALL().stream()
                .filter(p -> p.getId_category() == categoryId)
                .collect(Collectors.toList());

        if (products.isEmpty()) {
            return suggestOtherProducts("Không có món trong danh mục này.");
        }

        StringBuilder sb = new StringBuilder();
        for (Product p : products) {
            sb.append(p.getName()).append(" - ").append(p.getPrice()).append(" VND");
            sb.append(p.isStatus() ? " (còn hàng)" : " (hết hàng)").append("\n");
        }
        return sb.toString();
    }

    private String searchAvailableProducts() {
        List<Product> products = productDAO.findALL().stream()
                .filter(Product::isStatus)
                .collect(Collectors.toList());

        if (products.isEmpty()) {
            return suggestOtherProducts("Hiện không có món nào còn hàng.");
        }

        StringBuilder sb = new StringBuilder();
        for (Product p : products) {
            sb.append(p.getName()).append(" - ").append(p.getPrice()).append(" VND (còn hàng)\n");
        }
        return sb.toString();
    }

    private String suggestOtherProducts(String message) {
        List<Product> products = productDAO.findALL();
        if (products.isEmpty()) return message;

        Collections.shuffle(products);
        int max = Math.min(products.size(), 5);
        int randomLimit = 3 + (int)(Math.random() * (max - 2));

        List<Product> suggestions = products.stream()
                .limit(randomLimit)
                .collect(Collectors.toList());

        StringBuilder sb = new StringBuilder(message + "<br>Thay vào đó, bạn có thể thử:<br>");
        for (Product p : suggestions) {
            sb.append(p.getName()).append(" - ").append(p.getPrice()).append(" VND<br>");
        }
        return sb.toString();
    }
}
