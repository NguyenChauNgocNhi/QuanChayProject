package data.impl;

import data.dao.ProductItemDao;
import data.driver.MySQLDriver;
import model.Product;
import model.ProductItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductItemImpl implements ProductItemDao {
    Connection con = MySQLDriver.getConnection();

    @Override
    public Product findProductById(int id) {
        Product product = null;
        try {
            String sql = "SELECT * FROM products WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                product = new Product(rs);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return product;
    }

    @Override
    public List<ProductItem> findImagesByProductId(int productId) {
        List<ProductItem> items = new ArrayList<>();
        try {
            String sql = "SELECT id, product_id, image, note FROM product_items WHERE product_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, productId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                items.add(new ProductItem(rs));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return items;
    }

    @Override
    public void insertProduct(Product product) {
        try {
            String sql = "INSERT INTO products(name, price, quantity, image) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, product.getName());
            ps.setDouble(2, product.getPrice());
            ps.setInt(3, product.getQuantity());
            ps.setString(4, product.getImage());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void insertImage(int productId, String image) {
        try {
            String sql = "INSERT INTO product_items(product_id, image) VALUES (?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, productId);
            ps.setString(2, image);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void insertItem(int productId, String image, String note) {
        try {
            String sql = "INSERT INTO product_items(product_id, image, note) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, productId);
            ps.setString(2, image);
            ps.setString(3, note);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
