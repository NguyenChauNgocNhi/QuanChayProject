/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.CategoryDao;
import data.driver.MySQLDriver;
import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.Category;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.logging.Level;
import java.util.logging.Logger;
/**
 *
 * @author 21T10
 */
public class CategoryImpl implements CategoryDao {
    Connection con = MySQLDriver.getConnection();      
    
    @Override
    public List<Category> findALL(){
        List<Category> listCategory = new ArrayList<>();
        String sql = "SELECT * FROM categories";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            while(rs.next()){
                int id = rs.getInt("id");
                String name = rs.getString("name");
                listCategory.add(new Category(id,name));
            }
        } catch (SQLException ex) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listCategory;
    }
    
   @Override
    public boolean insert(String name){
        return true;
    }
    
   @Override
    public boolean update(int id, String name){
        return true;
    }
    
   @Override
    public boolean delete(int id){
        return true;
    }
    
   @Override
    public Category find(int id){
        return null;
    }

    @Override
    public void deleteCategory(String id) {
        String sql = "DELETE FROM categories WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {  //Tạo một đối tượng PreparedStatement từ câu lệnh SQL. Đối tượng con là đối tượng kết nối cơ sở dữ liệu.
            stmt.setString(1, id);  //Thiết lập giá trị cho tham số 
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void updateCategory(String id, String name) {
        String sql = "UPDATE categories SET name = ? WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, name);
            stmt.setString(2, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Category getCategoryById(int id) {
        String sql = "SELECT * FROM categories WHERE id=?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return new Category(rs.getInt("id"), rs.getString("name"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    

    @Override
    public void insertCategory(String name) {
        String sql = "INSERT INTO categories (name) VALUES (?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.executeUpdate();
        } catch (SQLException e) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, e);
        }
    }

    @Override
    public Category findCategory(String name) {
        String sql = "SELECT * FROM categories WHERE name = ?";
        try (PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setString(1, name);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Category(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(CategoryImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
}
