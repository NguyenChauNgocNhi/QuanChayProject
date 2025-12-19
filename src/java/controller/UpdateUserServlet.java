package controller;

import data.dao.Database;
import data.driver.MySQLDriver;
import data.utils.API;
import model.User;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "UpdateUserServlet", urlPatterns = {"/updateUser"})

public class UpdateUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Lấy id từ query string
        String idStr = request.getParameter("id");
        int id = Integer.parseInt(idStr);

        // Lấy user theo id
        User user = Database.getUserDao().getUserById(id);

        // Truyền user sang JSP
        request.setAttribute("user", user);
        request.setAttribute("title", "Update User page");
        
        request.getRequestDispatcher("./views/updateUser.jsp").include(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String repassword = request.getParameter("repassword"); // có thể null
        String roleParam = request.getParameter("admin"); // "1" hoặc "0"

        String Email_Regex = "^[\\w-\\+]+(\\.[\\w]+)*@[\\w-]+(\\.[\\w]+)*(\\.[a-z]{2,})$";
        String Phone_Regex = "^\\d{10}$";

        boolean err = false;

        if (email != null && !email.matches(Email_Regex)) {
            request.getSession().setAttribute("err_email", "Email is invalid!");
            err = true;
        } else {
            request.getSession().removeAttribute("err_email");
        }

        if (phone != null && !phone.matches(Phone_Regex)) {
            request.getSession().setAttribute("err_phone", "Phone has 10 digis!");
            err = true;
        } else {
            request.getSession().removeAttribute("err_phone");
        }

        if (repassword != null && !repassword.equals(password)) {
            request.getSession().setAttribute("err_repassword", "Not match Password!");
            err = true;
        } else {
            request.getSession().removeAttribute("err_repassword");
        }

        if (err) {
            response.sendRedirect("admin.jsp");
        } else {
            try (Connection conn = MySQLDriver.getConnection()) {
                String sql = "UPDATE users SET name=?, email=?, phone=?, password=?, role=? WHERE id=?";
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, phone);
                    ps.setString(4, API.getMd5(password));

                    // ✅ xử lý role: admin -> "admin", user thường -> ""
                    String roleStr = "0".equals(roleParam) ? "" : "admin";
                    ps.setString(5, roleStr);

                    ps.setInt(6, id); 
                    ps.executeUpdate();
                }
            } catch (SQLException e) {
                e.printStackTrace();
            }

            request.getSession().setAttribute("success", "User update successful!");
            response.sendRedirect("admin");
        }
    }


    @Override
    public String getServletInfo() {
        return "Servlet cập nhật user với xử lý role và kiểm tra repassword an toàn";
    }
}
