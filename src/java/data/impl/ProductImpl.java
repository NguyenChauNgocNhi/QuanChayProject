/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.ProductDao;
import data.driver.MySQLDriver;
import model.Product;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author 21T10
 */
public class ProductImpl implements ProductDao {
    Connection con = MySQLDriver.getConnection();
    
    @Override
    public List<Product> findALL(){
    List<Product> ListProduct = new ArrayList<>();
    String sql = "select * from products";
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            while(rs.next()){
                int id = rs.getInt("id");
                int id_category = rs.getInt("id_category");
                int quantity = rs.getInt("quantity");
                String name = rs.getString("name");
                String image = rs.getString("image");
                double price = rs.getDouble("price");
                boolean status = rs.getBoolean("status");
                ListProduct.add(new Product(id, id_category, name, image, price, quantity, status));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
    return ListProduct;
    }
   
    @Override
    public boolean insert(String name){
        return true;
    }       
    
    @Override
    public boolean update(int id,String name){
        return true;
    }       
    
    @Override
    public boolean delete(int id){
        return true;
    }
        
    
    @Override
    public Product findProduct(int id_product){
        String sql= "SELECT * FROM products WHERE id="+id_product;
        try {
            PreparedStatement sttm = con.prepareStatement(sql);
            ResultSet rs = sttm.executeQuery();
            if(rs.next())return new Product(rs);
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }

    @Override
    public void insertProduct(String name, String image, double price, int quantity, boolean status, int id_category) {
        String sql = "INSERT INTO products (name, image, price, quantity, status, id_category) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, image);
            ps.setDouble(3, price);
            ps.setInt(4, quantity);
            ps.setBoolean(5, status);
            ps.setInt(6, id_category);
            ps.executeUpdate();
        } catch (SQLException e) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, e);
        }
    }

    @Override
    public Product findProduct(String name) {
        String sql = "SELECT * FROM products WHERE name = ?";
        try (PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setString(1, name);
            ResultSet rs = sttm.executeQuery();
            if (rs.next()) {
                return new Product(rs);
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return null;
    }
    
    @Override
    public void deleteProduct(String id) {
        String sql = "DELETE FROM products WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    @Override
    public void updateProduct(int id, String name, String image, double price, int quantity, boolean status) {
        String sql = "UPDATE products SET name=?, image=?, price=?, quantity=?, status=? WHERE id=?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setString(1, name);
            stmt.setString(2, image);
            stmt.setDouble(3, price);
            stmt.setInt(4, quantity);
            stmt.setBoolean(5, status);
            stmt.setInt(6, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Product> findByName(String keyword) {
        List<Product> listProduct = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE name LIKE ?";
        try (PreparedStatement sttm = con.prepareStatement(sql)) {
            sttm.setString(1, "%" + keyword + "%");
            ResultSet rs = sttm.executeQuery();
            while (rs.next()) {
                listProduct.add(new Product(rs));
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductImpl.class.getName()).log(Level.SEVERE, null, ex);
        }
        return listProduct;
    }

    @Override
    public Product getProductById(int id) {
        String sql = "SELECT * FROM products WHERE id = ?";
        try (PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Product product = new Product();
                    product.setId(rs.getInt("id"));
                    product.setName(rs.getString("name"));
                    product.setImage(rs.getString("image"));
                    product.setPrice(rs.getDouble("price"));
                    product.setQuantity(rs.getInt("quantity"));
                    product.setStatus(rs.getBoolean("status"));
                    product.setId_category(rs.getInt("id_category"));
                    return product;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
