<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Product</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css"/>
</head>
<body>
<div class="container mt-5">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h4 class="mb-0">Update Product</h4>
        </div>
        <div class="card-body">
            <form action="updateProduct" method="post" enctype="multipart/form-data">
                <form action="updateProduct" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${product.id}" />

                <!-- Name -->
                <div class="mb-3">
                    <label for="name" class="form-label">Product Name</label>
                    <input type="text" class="form-control" id="name" name="name" 
                           value="${product.name}" required>
                </div>

                <!-- Image -->
                <div class="mb-3">
                    <label for="image" class="form-label">Product Image</label>
                    <input type="file" class="form-control" id="image" name="image" accept="image/*"/>
                    <!-- hiển thị ảnh hiện tại -->
                    <img src="${product.image}" alt="Current Image" style="max-width:150px; margin-top:10px;"
                         onerror="this.src='assets/images/no_image.png'"/>
                </div>

                <!-- Price -->
                <div class="mb-3">
                    <label for="price" class="form-label">Price</label>
                    <input type="number" step="0.01" class="form-control" id="price" name="price" 
                           value="${product.price}" required>
                </div>
                
                <!-- Quantity -->
                <div class="mb-3">
                    <label for="quantity" class="form-label">Quantity</label>
                    <input type="number" class="form-control" id="quantity" name="quantity" 
                           value="${product.quantity}" min="0" required>
                </div>

                <!-- Status -->
                <div class="mb-3">
                    <label for="status" class="form-label">Status</label>
                    <select class="form-select" id="status" name="status" required>
                        <option value="true" <c:if test="${product.status}">selected</c:if>>Còn hàng</option>
                        <option value="false" <c:if test="${!product.status}">selected</c:if>>Hết hàng</option>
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
