/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import model.Product;
import java.util.List;

/**
 *
 * @author 21T10
 */
public interface ProductDao {
    public List<Product> findALL();
    public boolean insert(String name);
    public boolean update(int id,String name);
    public boolean delete(int id);
    public void deleteProduct(String id);
    public void updateProduct(int id, String name, String image, double price, int quantity, boolean status);
    public void insertProduct (String name, String image, double price, int quantity, boolean status, int id_category);
    public Product getProductById(int id);
    public Product findProduct(int id_product);
    public Product findProduct(String name);    
    List<Product> findByName(String keyword);
}
