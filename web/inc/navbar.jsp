<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>${title}</title>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css"/>
    <script src="assets/js/bootstrap.bundle.min.js"></script>
    <style>
        .navbar-nav .nav-link {
            font-weight: 600;  
            color: #fff !important; 
        }
        .navbar-nav .nav-link:hover {
            color: #ffd700 !important; 
        }
        .navbar-brand {
            font-weight: 700;
            color: #fff !important;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark" style="background-color: #28a745;">
        <div class="container-fluid">
            <!-- Logo -->
            <a class="navbar-brand" href="home">
                <img src="assets/icon/logo.png" width="70" height="70" alt="Logo"/>
            </a>

            <!-- Nút toggle cho mobile -->
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                    data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
                    aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <!-- N?i dung navbar -->
            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0" style="margin: 0 auto">
                    <!-- Home -->
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="home">Home</a>
                    </li>

                    <!-- Category -->
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button"
                           data-bs-toggle="dropdown" aria-expanded="false">
                            Category
                        </a>
                        <ul class="dropdown-menu">
                            <c:forEach var="category" items="${listCategory}">
                                <li>
                                    <a class="dropdown-item" href="home?id_category=${category.getId()}">
                                        ${category.getName()}
                                    </a>
                                </li>
                            </c:forEach>
                        </ul>
                    </li>

                    <!-- Login / Profile -->
                    <c:if test="${user==null}">
                        <li class="nav-item">
                            <a class="nav-link" href="login">Login</a>
                        </li>
                    </c:if>
                    <c:if test="${user!=null}">
                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button"
                               data-bs-toggle="dropdown" aria-expanded="false">
                                Hi ${user.splitName(user.getName())}
                            </a>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="profile">Profile</a></li>
                                <li><a class="dropdown-item" href="logout">Logout</a></li>
                            </ul>
                        </li>
                    </c:if>

                    <!-- Cart -->
                    <li class="nav-item">
                        <a class="nav-link" href="cart">
                            <img src="assets/icon/cart.png" width="30" height="30" alt="Cart"/>
                            <i>${cart.size()}</i>
                        </a>
                    </li>
                </ul>

                <!-- Search -->
                <form class="d-flex" role="search" action="home" method="get">
                    <input class="form-control me-2" type="search" name="keyword"
                           placeholder="Search..." aria-label="Search"
                           value="${searchKeyword != null ? searchKeyword : ''}" />
                    <button class="btn btn-outline-light" type="submit"
                            onmouseover="this.style.backgroundColor='#fff'; this.style.color='#28a745';"
                            onmouseout="this.style.backgroundColor='transparent'; this.style.color='#fff';">
                        Search
                    </button>
                </form>
            </div>
        </div>
    </nav>
</body>

