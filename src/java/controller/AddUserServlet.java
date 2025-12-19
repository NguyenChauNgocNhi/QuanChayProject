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

@WebServlet("/addUser")
public class AddUserServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("title", "Add User page");
        List<User> listUser = Database.getUserDao().findALL();
        request.setAttribute("listUser", listUser);
        request.getRequestDispatcher("./views/addUser.jsp").include(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String repassword = request.getParameter("repassword");
        String roleParam = request.getParameter("admin"); // "1" hoặc "0"

        String Email_Regex = "^[\\w-\\+]+(\\.[\\w]+)*@[\\w-]+(\\.[\\w]+)*(\\.[a-z]{2,})$";
        String Phone_Regex = "^\\d{10}$"; 

        boolean err = false;

        if (email == null || !email.matches(Email_Regex)) {
            request.getSession().setAttribute("err_email", "Email is invalid!");
            err = true;
        } else {
            request.getSession().removeAttribute("err_email");
        }

        if (phone == null || !phone.matches(Phone_Regex)) {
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
            response.sendRedirect("addUser"); 
            return;
        }

        // kiểm tra tồn tại user
        if (Database.getUserDao().findUser(email) != null || Database.getUserDao().findUser(phone) != null) {
            request.getSession().setAttribute("exist_user", "User has existed in database!");
            response.sendRedirect("addUser");
            return;
        }

        // xử lý role
        String roleStr = "1".equals(roleParam) ? "admin" : "";

        Database.getUserDao().insertUser(name, email, phone, API.getMd5(password), roleStr);

        request.getSession().setAttribute("success", "User added successfully!");
        request.getSession().removeAttribute("exist_user");
        response.sendRedirect("admin"); 
    }

    @Override
    public String getServletInfo() {
        return "Servlet thêm user với xử lý role riêng";
    }
}
