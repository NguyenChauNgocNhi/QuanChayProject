/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package data.dao;

import java.util.List;
import model.User;


public interface UserDao {
    public User findUser(String emailphone,String password);
    public User findUser(String emailphone);
    public void insertUser(String name, String email, String phone, String password, String role);
    public void deleteUser(String id);
    public void updateUser(int id, String name, String email, String phone, String password, boolean isAdmin);
    public List<User> findALL();
    public User find(int id);
    public User findUser(String name,String email,String phone);  
    User getUserById(int id);
}
