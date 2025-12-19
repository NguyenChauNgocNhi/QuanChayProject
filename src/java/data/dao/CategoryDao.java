/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;
import java.util.List;
import model.Category;


/**
 *
 * @author 21T10
 */
public interface CategoryDao {
    public List<Category> findALL();
    public boolean insert(String name);
    public boolean update(int id, String name);
    public boolean delete(int id);
    public Category find(int id);
    public Category findCategory(String name);
    public void deleteCategory(String id);
    public void updateCategory(String id, String name);
    public void insertCategory (String name);
    Category getCategoryById(int id);
}
