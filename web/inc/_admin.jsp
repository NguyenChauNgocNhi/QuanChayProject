<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
  <link href="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/css/adminlte.min.css" rel="stylesheet">
  <style>
        .filter-input { 
            width: 220px; 
        }
        .btn-add { 
            width: 220px; 
            white-space: nowrap; 
        }
        .table-hover tbody tr:hover { 
            background-color: #f7f7f7; 
        }
        .nav-link.active { 
            font-weight: 600; 
        }
        .card-title { 
            font-size: 1.4rem; 
            font-weight: 800; 
        }
        .card-title i { 
            margin-right: 8px; 
        }
        .brand-gap { 
            margin-left: 6px; 
        }
        .actions { 
            display: flex; 
            align-items: center; 
            gap: .5rem; 
            margin-left: auto; 
            flex-wrap: nowrap; 
        }
        .card { 
            border-radius: 12px; 
            border: 2px solid #0d6efd; 
        }
        .card-header { 
            background-color: #0d6efd !important; 
            color: #fff !important; 
            border-top-left-radius: 12px; 
            border-top-right-radius: 12px; 
        }
        .no-result { 
            font-style: italic; 
            color: #888; 
        }
  </style>
</head>
<body class="hold-transition layout-top-nav">
<div class="wrapper">
     <!-- Navbar -->
    <nav class="main-header navbar navbar-expand navbar-dark bg-primary">
        <div class="container">
            <span class="navbar-brand"><i class="fas fa-user-shield"></i><span class="brand-gap">Admin</span></span>
            
            <!-- Tabs -->
            <ul class="navbar-nav">
                <li class="nav-item"><a class="nav-link active" href="#" data-target="#products">Sản phẩm</a></li>
                <li class="nav-item"><a class="nav-link" href="#" data-target="#users">Người dùng</a></li>
                <li class="nav-item"><a class="nav-link" href="#" data-target="#categories">Loại sản phẩm</a></li>
            </ul>
            
            <!-- Logout riêng -->
            <ul class="navbar-nav ms-auto">
                <li class="nav-item"><span class="nav-link">Xin chào, <strong>${user.name}</strong></span></li>
                <li class="nav-item">
                    <a href="logout" class="nav-link">
                        <i class="fas fa-sign-out-alt"></i> Đăng xuất
                    </a>
                </li>
            </ul>
        </div>
    </nav>

    <!-- Content -->
    <div class="content-wrapper">
        <div class="content pt-3">
            <div class="container">

                <!-- Sản phẩm -->
                <div id="products" class="card mb-4">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h3 class="card-title mb-0"><i class="fas fa-box"></i> Sản phẩm</h3>
                        <div class="actions">
                            <input id="productsNameFilter" type="text" class="form-control form-control-sm filter-input" placeholder="Tìm theo tên...">
                            <input id="productsPriceFilter" type="text" inputmode="numeric" pattern="\d*" class="form-control form-control-sm filter-input" placeholder="Tìm theo giá...">
                            <a href="addProduct" class="btn btn-success btn-sm btn-add"><i class="fas fa-plus"></i> Thêm sản phẩm</a>
                        </div>
                    </div>
                    
                    <div class="card-body">
                        <table id="productsTable" class="table table-bordered table-hover">
                            <thead class="table-light">
                                <tr>
                                    <th>ID</th>
                                    <th>Tên</th>
                                    <th>Giá</th>
                                    <th>Số lượng</th>
                                    <th>Trạng thái</th>
                                    <th>Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="product" items="${listProduct}">
                                    <tr>
                                        <td>${product.id}</td>
                                        <td>${product.name}</td>
                                        <td>${product.getFormattedPrice()}</td>
                                        <td>${product.quantity}</td>
                                        <td>${product.isStatus() ? "Còn hàng" : "Hết hàng"}</td>
                                        <td>
                                          <a href="updateProduct?id=${product.id}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i></a>
                                          <a href="deleteProduct?id=${product.id}" class="btn btn-danger btn-sm"><i class="fas fa-trash"></i></a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                    <!-- Thông báo khi không tìm thấy sản phẩm -->
                                    <tr class="no-result d-none">
                                        <td colspan="4" class="text-center">Không tìm thấy sản phẩm phù hợp</td>
                                    </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Người dùng -->
                <div id="users" class="card mb-4 d-none">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h3 class="card-title mb-0"><i class="fas fa-users"></i> Người dùng</h3>
                        <div class="actions">
                            <input id="usersFilter" type="text" class="form-control form-control-sm filter-input" placeholder="Tìm theo tên / email / vai trò...">
                            <a href="addUser" class="btn btn-success btn-sm btn-add"><i class="fas fa-user-plus"></i> Thêm người dùng</a>
                        </div>
                    </div>
                    <div class="card-body">
                        <table id="usersTable" class="table table-bordered table-hover">
                            <thead class="table-light"><tr><th>ID</th><th>Tên</th><th>Email</th><th>Điện thoại</th><th>Vai trò</th><th>Hành động</th></tr></thead>
                            <tbody>
                              <c:forEach var="u" items="${listUser}">
                                <tr>
                                  <td>${u.id}</td>
                                  <td>${u.name}</td>
                                  <td>${u.email}</td>
                                  <td>${u.phone}</td>
                                  <td><span class="badge ${u.role == 'ADMIN' ? 'bg-danger' : 'bg-secondary'}">${u.role}</span></td>
                                  <td>
                                    <a href="updateUser?id=${u.id}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i></a>
                                    <a href="deleteUser?id=${u.id}" class="btn btn-danger btn-sm"><i class="fas fa-trash"></i></a>
                                  </td>
                                </tr>
                              </c:forEach>
                              <!-- Thông báo khi không tìm thấy người dùng -->
                              <tr class="no-result d-none">
                                <td colspan="6" class="text-center">Không tìm thấy người dùng phù hợp</td>
                              </tr>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Loại sản phẩm -->
                <div id="categories" class="card mb-4 d-none">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h3 class="card-title mb-0"><i class="fas fa-tags"></i> Loại sản phẩm</h3>
                        <div class="actions">
                            <input id="categoriesFilter" type="text" class="form-control form-control-sm filter-input" placeholder="Tìm loại theo tên...">
                            <a href="addCategory" class="btn btn-success btn-sm btn-add"><i class="fas fa-plus"></i> Thêm loại</a>
                        </div>
                    </div>
                    <div class="card-body">
                        <table id="categoriesTable" class="table table-bordered table-hover">
                          <thead class="table-light"><tr><th>ID</th><th>Tên</th><th>Hành động</th></tr></thead>
                          <tbody>
                            <c:forEach var="c" items="${listCategory}">
                              <tr>
                                <td>${c.id}</td>
                                <td>${c.name}</td>
                                <td>
                                  <a href="updateCategory?id=${c.id}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i></a>
                                  <a href="deleteCategory?id=${c.id}" class="btn btn-danger btn-sm"><i class="fas fa-trash"></i></a>
                                </td>
                              </tr>
                            </c:forEach>
                            <!-- Thông báo khi không tìm thấy loại sản phẩm -->
                            <tr class="no-result d-none">
                              <td colspan="3" class="text-center">Không tìm thấy loại sản phẩm phù hợp</td>
                            </tr>
                          </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div> <!-- end wrapper -->

<!-- JS -->
<script src="https://cdn.jsdelivr.net/npm/jquery@3.6.4/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/admin-lte@3.2/dist/js/adminlte.min.js"></script>

<script>
  // Chỉ gắn sự kiện cho các nút tab có data-target (không áp dụng cho Đăng xuất)
  document.querySelectorAll('.navbar-nav .nav-link[data-target]').forEach(link => {
    link.addEventListener('click', function(e){
      e.preventDefault();
      const target = this.getAttribute('data-target');

      // Ẩn tất cả card
      document.querySelectorAll('.content .card').forEach(card => card.classList.add('d-none'));

      // Hiện card mục tiêu
      const el = document.querySelector(target);
      if (el) el.classList.remove('d-none');

      // Active menu cho các tab
      document.querySelectorAll('.navbar-nav .nav-link[data-target]').forEach(l => l.classList.remove('active'));
      this.classList.add('active');
    });
  });

  // Mặc định hiển thị tab Sản phẩm khi tải trang
  (function showDefaultTab(){
    document.querySelectorAll('.content .card').forEach(card => card.classList.add('d-none'));
    const defaultEl = document.querySelector('#products');
    if (defaultEl) defaultEl.classList.remove('d-none');
  })();

  // Hiển thị/ẩn dòng "không tìm thấy" cho một bảng
  function toggleNoResult(tableEl) {
    const rows = Array.from(tableEl.querySelectorAll('tbody tr'))
      .filter(tr => !tr.classList.contains('no-result'));
    const visibleCount = rows.filter(tr => tr.style.display !== 'none').length;
    const noResultRow = tableEl.querySelector('tbody .no-result');
    if (noResultRow) {
      noResultRow.classList.toggle('d-none', visibleCount > 0);
    }
  }

  // Bộ lọc chung theo 1 input cho bảng Users và Categories
  function setupFilter(inputId, tableId) {
    const input = document.getElementById(inputId);
    const table = document.getElementById(tableId);
    if (!input || !table) return;

    input.addEventListener('input', function () {
      const term = this.value.toLowerCase();
      table.querySelectorAll('tbody tr').forEach(tr => {
        if (tr.classList.contains('no-result')) return; // bỏ qua dòng thông báo
        const text = tr.innerText.toLowerCase();
        tr.style.display = text.includes(term) ? '' : 'none';
      });
      toggleNoResult(table);
    });
  }
  setupFilter('usersFilter', 'usersTable');
  setupFilter('categoriesFilter', 'categoriesTable');

  // Chặn nhập ký tự không phải số trong ô giá
  (function enforceNumericOnly(){
    const priceInput = document.getElementById('productsPriceFilter');
    if (!priceInput) return;
    priceInput.addEventListener('keydown', function(e) {
      const allowedKeys = ['Backspace', 'Delete', 'ArrowLeft', 'ArrowRight', 'Tab', 'Home', 'End'];
      const isNumberKey = e.key >= '0' && e.key <= '9';
      if (allowedKeys.includes(e.key) || isNumberKey) {
        return; // cho phép
      }
      e.preventDefault(); // chặn
    });
    priceInput.addEventListener('input', function(e){
      // Trong trường hợp paste, vẫn giữ lại số
      e.target.value = e.target.value.replace(/[^\d]/g, '');
    });
  })();

  // Bộ lọc sản phẩm theo Tên và Giá (chuẩn hóa giá như "60.000 ₫" thành "60000")
  (function setupProductFilter(){
    const nameInput  = document.getElementById('productsNameFilter');
    const priceInput = document.getElementById('productsPriceFilter');
    const table      = document.getElementById('productsTable');
    if (!nameInput || !priceInput || !table) return;

    function filter() {
      const nameTerm  = nameInput.value.trim().toLowerCase();
      const rawInput  = priceInput.value.trim();
      const priceTerm = rawInput.replace(/[^\d]/g, ''); // người dùng nhập: chỉ số

      table.querySelectorAll('tbody tr').forEach(tr => {
        if (tr.classList.contains('no-result')) return; // bỏ qua dòng thông báo

        const nameText  = (tr.children[1]?.innerText || '').toLowerCase(); // cột Tên
        const rawPrice  = tr.children[2]?.innerText || '';                  // cột Giá hiển thị (vd "60.000 ₫")
        const priceText = rawPrice.replace(/[^\d]/g, '');                   // chuẩn hóa -> chỉ số (vd "60000")

        const matchName  = !nameTerm  || nameText.includes(nameTerm);
        const matchPrice = !priceTerm || priceText.includes(priceTerm);

        tr.style.display = (matchName && matchPrice) ? '' : 'none';
      });

      toggleNoResult(table);
    }

    nameInput.addEventListener('input', filter);
    priceInput.addEventListener('input', filter);
  })();
</script>
</body>
</html>
