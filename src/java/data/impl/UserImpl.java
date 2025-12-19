/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.UserDao;
import model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import data.driver.MySQLDriver;
import data.utils.API;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
/**
 *
 * @author 21T10
 */
public class UserImpl implements UserDao {
    Connection con = MySQLDriver.getConnection();
    
    @Override
    public User findUser(String emailphone, String password){
        String sql;
        if (emailphone.contains("@"))  //Kiểm tra chuỗi nhập vào có chứa @ hay không? Nếu có thì là email.
            sql = "SELECT * FROM users WHERE email='"+emailphone+"' AND password='"+API.getMd5(password)+"'";
        else 
            sql = "SELECT * FROM users WHERE phone='"+emailphone+"' AND password='"+API.getMd5(password)+"'";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if(rs.next()){
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String pass = rs.getString("password");
                String role = rs.getString("role");
                return new User(id, name, email, phone, password, role);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public User findUser(String emailphone){
        String sql;
        if (emailphone.contains("@"))
            sql = "SELECT * FROM users WHERE email='"+emailphone+ "'";
        else    
            sql = "SELECT * FROM users WHERE phone='"+emailphone+"'";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if(rs.next()){
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String pass = rs.getString("password");
                String role = rs.getString("role");
                return new User(id, name, email, phone, pass, role);
            }
        } catch (SQLException ex) {
            Logger.getLogger(UserImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public void insertUser(String name, String email, String phone, String password, String role) {
        String sql = "INSERT INTO users(name, email, phone, password, role) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setString(1, name);
            sttm.setString(2, email);
            sttm.setString(3, phone);
            sttm.setString(4, password);
            sttm.setString(5, role); // truyền role từ Servlet ("admin" hoặc "")
            sttm.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<User> findALL(){
    List<User> listUser = new ArrayList<>();
     String sql = "SELECT * FROM users";
       try {
           PreparedStatement sttm = con.prepareStatement(sql);
           ResultSet rs = sttm.executeQuery();
           while(rs.next()){
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String pass = rs.getString("password");
                String role = rs.getString("role");
                listUser.add(new User(id, name, email, phone, pass, role));
           }
       } catch (SQLException ex) {
           Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
       }
     return listUser;
    }

    @Override
    public User find(int id) {
        return null;
    }

    @Override
    public User findUser(String name, String email, String phone) {
        throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
    }

    @Override
    public void deleteUser(String id) {
        String sql = "DELETE FROM users WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateUser(int id, String name, String email, String phone, String password, boolean isAdmin) {
        String sql = "UPDATE users SET name = ?, email = ?, phone = ?, password = ?, role = ? WHERE id = ?";

        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, name);
            stmt.setString(2, email);
            stmt.setString(3, phone);
            stmt.setString(4, password);
            stmt.setString(5, isAdmin ? "admin" : "user"); // role: 1 => admin / 0 => user
            stmt.setInt(6, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public User getUserById(int id) {
        String sql = "SELECT * FROM users WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new User(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("phone"),
                        rs.getString("password"),
                        rs.getString("role") // "admin" hoặc ""
                    );
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}