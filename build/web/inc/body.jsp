<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Home Page</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css"/>
    <script src="assets/js/bootstrap.bundle.min.js"></script>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <script>
        // Thiết lập biến isLoggedIn dựa trên trạng thái session/user
        // ${user != null} sẽ là 'true' nếu user đã đăng nhập, 'false' nếu chưa.
        
        var isLoggedIn = ${user != null};

        function addToCartHandler(productId) {
            if (!isLoggedIn) {
                Swal.fire({
                    icon: 'info',
                    title: 'Bạn cần đăng nhập',
                    text: 'Vui lòng đăng nhập để thêm vào giỏ hàng',
                    confirmButtonText: 'Đăng nhập',
                    customClass: {
                        confirmButton: 'btn btn-primary' 
                    },
                    buttonsStyling: false 
                }).then((result) => {
                    if (result.isConfirmed) {
                        window.location.href = "login"; 
                    }
                });
                return false;
            }

            // Nếu đã đăng nhập, thực hiện thêm vào giỏ hàng
            window.location.href = "home?id_product=" + productId;
            return true;
        }
    </script>
    <style>
        .section-title {
            font-family: 'Playfair Display', serif;
            font-size: 32px;
            font-weight: 700;
            color: #2c2c2c;
            text-align: center;
            margin-bottom: 20px;
            position: relative;
            animation: fadeInDown 1s ease;
        }

        .section-title::after {
            content: '';
            display: block;
            width: 60px;
            height: 3px;
            background-color: #d71426;
            margin: 10px auto 0;
            border-radius: 2px;
        }

        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display&display=swap" rel="stylesheet">
</head>
<body>
    <!-- Chỉ hiện tìm kiếm khi có keyword -->
    <c:if test="${not empty searchKeyword}">
        <section>
            <div class="container my-5">
                <header class="mb-4">
                    <h3 class="section-title">Search for: "${searchKeyword}"</h3>
                </header>
                <div class="row">
                    <c:forEach var="product" items="${listProduct}">
                        <div class="col-lg-3 col-md-6 d-flex">
                            <div class="card w-100 my-2 shadow-2-strong">
                                <a href="item?id=${product.id}">
                                    <img src="assets/images/${product.image}" 
                                        onerror="this.onerror=null;this.src='assets/images/no_image.png';" 
                                        class="card-img-top" style="aspect-ratio: 16/9; object-fit: cover;"/>
                                </a>
                                <div class="card-body d-flex flex-column">
                                    <h5 class="card-type">
                                        <a href="item?id=${product.id}" style="text-decoration: none; color: inherit;">
                                            ${product.name}
                                        </a>
                                    </h5>
                                    <p class="card-text">${product.formattedPrice}</p>
                                    <div class="card-footer d-flex align-items-end pt-3 px-0 pb-0 mt-auto">
                                        <c:choose>
                                            <c:when test="${product.status}">
                                                <a href="#" onclick="addToCartHandler(${product.id}); return false;" 
                                                   class="btn btn-primary shadow-0 me-1" 
                                                   style="background-color: #65c85f">
                                                    Thêm vào giỏ hàng
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <button class="btn btn-secondary shadow-0 me-1" disabled>Hết hàng</button>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    <c:if test="${empty listProduct}">
                        <p class="text-center mt-3">Không tìm thấy sản phẩm</p>
                    </c:if>
                </div>
            </div>
        </section>
    </c:if>
    
    <!-- Chỉ hiện category được chọn nếu không phải search -->
    <c:if test="${empty searchKeyword and not empty selectedCategory}">
        <section>
            <div class="container my-5">
                <header class="mb-4">
                    <h3 class="section-title" style="color: #65c85f">${selectedCategory.name}</h3>
                </header>
                <div class="row">
                    <c:forEach var="product" items="${listProduct}">
                        <div class="col-lg-3 col-md-6 d-flex">
                            <div class="card w-100 my-2 shadow-2-strong">
                                <a href="item?id=${product.id}">
                                    <img src="assets/images/${product.image}" 
                                        onerror="this.onerror=null;this.src='assets/images/no_image.png';" 
                                        class="card-img-top" style="aspect-ratio: 16/9; object-fit: cover;"/>
                                </a>
                                <div class="card-body d-flex flex-column">
                                    <h5 class="card-type">
                                        <a href="item?id=${product.id}" style="text-decoration: none; color: inherit;">
                                            ${product.name}
                                        </a>
                                    </h5>
                                    <p class="card-text">${product.formattedPrice}</p>
                                    <div class="card-footer d-flex align-items-end pt-3 px-0 pb-0 mt-auto">
                                        <c:choose>
                                            <c:when test="${product.status}">
                                                <a href="#" onclick="addToCartHandler(${product.id}); return false;"
                                                   class="btn btn-primary shadow-0 me-1" 
                                                   style="background-color: #65c85f">
                                                   Thêm vào giỏ hàng
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <button class="btn btn-secondary shadow-0 me-1" disabled>Hết Hàng</button>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </section>
    </c:if>

     <!-- Chỉ hiện tất cả product khi KHÔNG search và KHÔNG chọn category -->
    <c:if test="${empty searchKeyword and empty selectedCategory}">
        <c:forEach var="category" items="${listCategory}">
            <section>
                <div class="container my-5">
                    <header class="mb-4">
                        <h3 class="section-title" style="color: #65c85f">${category.name}</h3>
                    </header>
                    <div class="row">
                        <c:forEach var="product" items="${listProduct}">
                            <c:if test="${product.id_category == category.id}">
                                <div class="col-lg-3 col-md-6 d-flex">
                                    <div class="card w-100 my-2 shadow-2-strong">
                                        <a href="item?id=${product.id}">
                                            <img src="assets/images/${product.image}" 
                                                onerror="this.onerror=null;this.src='assets/images/no_image.png';" 
                                                class="card-img-top" style="aspect-ratio: 16/9; object-fit: cover;"/>
                                        </a>
                                        <div class="card-body d-flex flex-column">
                                            <h5 class="card-type">
                                                <a href="item?id=${product.id}" style="text-decoration: none; color: inherit;">
                                                    ${product.name}
                                                </a>
                                            </h5>
                                            <p class="card-text">${product.formattedPrice}</p>
                                            <div class="card-footer d-flex align-items-end pt-3 px-0 pb-0 mt-auto">
                                                <c:choose>
                                                    <c:when test="${product.status}">
                                                        <a href="#" onclick="addToCartHandler(${product.id}); return false;"
                                                           class="btn btn-primary shadow-0 me-1" 
                                                           style="background-color: #65c85f">
                                                            Thêm vào giỏ hàng
                                                        </a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <button class="btn btn-secondary shadow-0 me-1" disabled>Hết hàng</button>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </div>
                </div>
            </section>
        </c:forEach>
    </c:if>

</body>
</html>