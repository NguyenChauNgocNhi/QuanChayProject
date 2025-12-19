<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<style>
  .navbar {
    background: linear-gradient(90deg, #28a745, #218838); 
    box-shadow: 0 2px 6px rgba(0,0,0,0.2);
  }
  .navbar-brand img {
    transition: transform 0.3s ease;
  }
  .navbar-brand img:hover {
    transform: scale(1.05);
  }
  .navbar-nav .nav-link {
    font-weight: 600;
    color: #fff !important;
    padding: 8px 16px;
    transition: color 0.3s ease, background-color 0.3s ease;
    border-radius: 6px;
  }
  .navbar-nav .nav-link:hover {
    color: #ffd700 !important;
    background-color: rgba(255,255,255,0.1);
  }
  .dropdown-menu {
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
  }
  .dropdown-item {
    font-weight: 500;
    transition: background-color 0.3s ease;
  }
  .dropdown-item:hover {
    background-color: #f1f1f1;
    color: #28a745 !important;
  }
  .cart-icon {
    width: 28px;
    height: 28px;
    transition: transform 0.3s ease;
  }
  .cart-icon:hover {
    transform: scale(1.1);
  }
  .cart-badge {
    font-size: 0.75rem;
    padding: 4px 6px;
  }
  .form-control {
    border-radius: 20px;
    padding: 6px 12px;
  }
  .btn-outline-light {
    border-radius: 20px;
    font-weight: 600;
    transition: all 0.3s ease;
  }
</style>

<nav class="navbar navbar-expand-lg navbar-dark">
  <div class="container-fluid">
    <!-- Logo -->
    <a class="navbar-brand" href="home">
      <img src="assets/icon/logo.png" width="70" height="70" alt="Logo"/>
    </a>

    <!-- Toggle cho mobile -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
            data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent"
            aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- N?i dung navbar -->
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav mx-auto mb-2 mb-lg-0 d-flex justify-content-center">
            <!-- Home -->
            <li class="nav-item">
              <a class="nav-link active" href="home">Home</a>
            </li>

            <!-- User dropdown -->
            <c:if test="${user != null}">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                      Hi ${user.splitName(user.getName())}
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="userDropdown">
                      <li><a class="dropdown-item" href="profile">Profile</a></li>
                      <li><a class="dropdown-item" href="logout">Logout</a></li>
                    </ul>
                </li>
            </c:if>
            <c:if test="${user == null}">
                <li class="nav-item">
                    <a class="nav-link" href="login">Login</a>
                </li>
            </c:if>

            <!-- Cart -->
            <li class="nav-item">
                <a class="nav-link position-relative" href="cart" title="Gi? hàng">
                    <img src="assets/icon/cart.png" alt="Cart" class="cart-icon"/>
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
