<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update User</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css"/>
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Update User</h4>
        </div>
        <div class="card-body">
            <form action="updateUser" method="post">
                <!-- hidden id -->
                <input type="hidden" name="id" value="${user.id}" />

                <!-- name -->
                <div class="mb-3">
                    <label for="name" class="form-label">User Name</label>
                    <input type="text" class="form-control" id="name" name="name" value="${user.name}" required>
                </div>

                <!-- email -->
                <div class="mb-3">
                    <label for="email" class="form-label">Email</label>
                    <input type="text" class="form-control" id="email" name="email" value="${user.email}" required>
                </div>
                
                <!-- phone -->
                <div class="mb-3">
                    <label for="phone" class="form-label">Phone</label>
                    <input type="number" class="form-control" id="phone" name="phone" value="${user.phone}" min="0" required>
                </div>

                <!-- password -->
                <div class="mb-3">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" class="form-control" id="password" name="password" placeholder="Nhập mật khẩu mới nếu muốn đổi">
                </div>

                <!-- repassword -->
                <div class="mb-3">
                    <label for="repassword" class="form-label">Re-enter Password</label>
                    <input type="password" class="form-control" id="repassword" name="repassword" placeholder="Nhập lại mật khẩu">
                </div>

                <!-- role -->
                <div class="mb-3">
                    <label for="admin" class="form-label">Role</label>
                    <select class="form-select" id="admin" name="admin">
                        <option value="1" ${user.role == 'admin' ? 'selected' : ''}>Admin</option>
                        <option value="0" ${user.role != 'admin' ? 'selected' : ''}>User</option>
                    </select>
                </div>
       
                <button type="submit" class="btn btn-success">Update</button>
                <a href="admin" class="btn btn-secondary ms-2">Cancel</a>
            </form>
        </div>
    </div>
</div>
</body>
</html>
