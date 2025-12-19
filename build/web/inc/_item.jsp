<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page pageEncoding="UTF-8" %>
<%@ page import="model.Product, model.ProductItem, java.util.*" %>

<%
    Product product = (Product) request.getAttribute("product");
    List<ProductItem> items = (List<ProductItem>) request.getAttribute("images");
    Object user = session.getAttribute("user");
    boolean isLoggedIn = (user != null);

    StringBuilder noteBuilder = new StringBuilder();
    Set<String> seen = new HashSet<>();
    for (ProductItem item : items) {
        String note = item.getNote();
        if (note != null && !note.trim().isEmpty() && !seen.contains(note)) {
            if (noteBuilder.length() > 0) noteBuilder.append("\n\n");
            noteBuilder.append(note.trim());
            seen.add(note);
        }
    }
    String itemNotes = noteBuilder.toString();
%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><%= product.getName() %> | Món chay</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css"/>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body {
            background: linear-gradient(to right, #f0f2f5, #fafafa);
            font-family: 'Segoe UI', sans-serif;
        }
        .product-container {
            max-width: 1400px;
            margin: 60px auto;
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 8px 24px rgba(0,0,0,0.1);
            padding: 40px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .product-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 32px rgba(0,0,0,0.15);
        }
        .image-box {
            width: 560px;
            height: 315px;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 6px 16px rgba(0,0,0,0.1);
            margin: 0 auto 15px auto;
        }
        .main-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }
        .main-image:hover {
            transform: scale(1.05);
        }
        .thumbnail-img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border: 2px solid #ddd;
            border-radius: 8px;
            cursor: pointer;
            margin: 5px;
            transition: border-color 0.3s, transform 0.3s;
        }
        .thumbnail-img:hover {
            border-color: #d71426;
            transform: scale(1.1);
        }
        .product-name {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 10px;
            color: #333;
        }
        .product-price {
            font-size: 1.5rem;
            color: #28a745;
            font-weight: bold;
            margin-bottom: 10px;
        }
        .stock-info {
            color: #555;
            margin-bottom: 15px;
        }
        .quantity-row {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 15px;
        }
        #quantity {
            max-width: 120px;
        }
        .product-description {
            width: 100%;
            aspect-ratio: 5 / 1.5;
            background: linear-gradient(135deg, #fff8f0, #fffdf8);
            border-left: 6px solid #f5c6cb;
            border-radius: 12px;
            padding: 20px;
            color: #333;
            font-size: 1rem;
            line-height: 1.6;
            overflow-y: auto;
            box-shadow: inset 0 2px 6px rgba(0,0,0,0.05);
            transition: box-shadow 0.3s ease;
        }
        .product-description:hover {
            box-shadow: 0 0 12px rgba(215,20,38,0.25);
        }
        .product-description h5 {
            font-size: 1.2rem;
            color: #d71426;
            margin-bottom: 10px;
            font-weight: 600;
        }
        .btn-add-cart {
            background: linear-gradient(45deg, #d71426, #ff4d4d);
            color: #fff;
            border: none;
            padding: 12px 25px;
            font-weight: bold;
            cursor: pointer;
            border-radius: 10px;
            margin-top: 25px;
            transition: background 0.3s, transform 0.3s;
        }
        .btn-add-cart:hover {
            background: linear-gradient(45deg, #a50f1c, #d71426);
            transform: scale(1.05);
        }
    </style>
</head>
<body>
<div class="product-container">
    <div class="row">
        <!-- Ảnh sản phẩm -->
        <div class="col-md-6 text-center">
            <div class="image-box">
                <% if (items != null && !items.isEmpty()) { %>
                    <img id="mainImage" src="assets/images/<%= items.get(0).getImage() %>" 
                         alt="<%= product.getName() %>" class="main-image"/>
                <% } else { %>
                    <img id="mainImage" src="${pageContext.request.contextPath}/assets/images/no-image.png" 
                         alt="No image" class="main-image"/>
                <% } %>
            </div>

            <div class="d-flex justify-content-center flex-wrap">
                <% for (ProductItem item : items) { %>
                    <img src="assets/images/<%= item.getImage() %>" class="thumbnail-img"
                         onclick="changeMainImage(this.src)" alt="Ảnh sản phẩm"/>
                <% } %>
            </div>
        </div>

        <!-- Thông tin sản phẩm -->
        <div class="col-md-6">
            <h1 class="product-name"><%= product.getName() %></h1>
            <div class="product-price"><%= product.getFormattedPrice() %></div>
            <div class="stock-info">Còn lại: <%= product.getQuantity() %> sản phẩm</div>

            <!-- Số lượng -->
            <div class="quantity-row">
                <label for="quantity">Số lượng:</label>
                <input type="number" id="quantity" name="quantity" value="1" min="1"
                       max="<%= product.getQuantity() %>" class="form-control"/>
            </div>

            <!-- Mô tả món ăn -->
            <div class="product-description">
                <h5>📄 Mô tả món ăn</h5>
                <% if (!itemNotes.isEmpty()) { %>
                    <p><%= itemNotes %></p>
                <% } else { %>
                    <p>Chưa có mô tả cho món này.</p>
                <% } %>
            </div>

            <!-- Nút thêm vào giỏ hàng -->
            <form id="cartForm" action="home" method="get" onsubmit="return handleAddToCart();">
                <input type="hidden" name="id_product" value="<%= product.getId() %>"/>
                <input type="hidden" name="quantity" id="hiddenQuantity" value="1"/>
                <button type="submit" class="btn-add-cart">
                    <i class="fas fa-cart-plus"></i> Thêm vào giỏ hàng
                </button>
            </form>
        </div>
    </div>
</div>

<script>
    const maxQuantity = <%= product.getQuantity() %>;
    const isLoggedIn = <%= isLoggedIn %>;

    function changeMainImage(src) {
        const img = document.getElementById("mainImage");
        img.style.transform = "scale(1.03)";
        img.src = src;
        setTimeout(() => { img.style.transform = "scale(1)"; }, 200);
    }

    function handleAddToCart() {
        const quantityInput = document.getElementById("quantity");
        const val = parseInt(quantityInput.value);

        if (isNaN(val) || val <= 0) {
            Swal.fire({
                icon: 'error',
                title: 'Số lượng không hợp lệ',
                text: 'Vui lòng nhập số lượng lớn hơn 0!'
            });
            return false;
        }

        if (val > maxQuantity) {
            Swal.fire({
                icon: 'warning',
                title: 'Số lượng vượt quá tồn kho',
                text: 'Chỉ còn ' + maxQuantity + ' sản phẩm!'
            });
            return false;
        }

        document.getElementById("hiddenQuantity").value = val;

        if (!isLoggedIn) {
            Swal.fire({
                icon: 'info',
                title: 'Bạn cần đăng nhập',
                text: 'Vui lòng đăng nhập để thêm vào giỏ hàng',
                confirmButtonText: 'Đăng nhập'
            }).then(() => {
                window.location.href = "login";
            });
            return false;
        }

        return true;
    }

    document.getElementById("quantity").addEventListener("input", function () {
        let val = parseInt(this.value);
        if (isNaN(val) || val <= 0) {
            this.value = 1;
        } else if (val > maxQuantity) {
            this.value = maxQuantity;
        }
        document.getElementById("hiddenQuantity").value = this.value;
    });
</script>
</body>
</html>
