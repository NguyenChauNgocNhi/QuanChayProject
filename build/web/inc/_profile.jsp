<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Hồ sơ khách hàng</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body style="background-color: #eee;">
<div class="container py-5">
    <div class="row">
        <!-- Sidebar -->
        <div class="col-lg-4">
            <div class="card mb-4 text-center">
                <div class="card-body">
                    <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-chat/ava3.webp"
                         alt="avatar" class="rounded-circle img-fluid" style="width: 150px;">
                    <h5 class="my-3">
                        <c:if test="${user!=null}">${user.name}</c:if>
                        <c:if test="${user==null}">Khách hàng</c:if>
                    </h5>
                    <div class="d-flex justify-content-center mb-2">
                        <button class="btn btn-primary">Follow</button>
                        <button class="btn btn-outline-primary ms-1">Message</button>
                    </div>
                </div>
            </div>

            <div class="card mb-4">
                <div class="card-body">
                    <h5>🎁 Điểm thưởng</h5>
                    <p class="mb-1">Tổng điểm: <span class="badge bg-success">1200</span></p>
                    <p>Cấp độ: <strong>Vàng</strong></p>
                </div>
            </div>
        </div>

        <!-- Main content -->
        <div class="col-lg-8">
            <!-- Tabs -->
            <ul class="nav nav-tabs mb-4">
                <li class="nav-item"><a class="nav-link active" href="#info" data-bs-toggle="tab">Thông tin cá nhân</a></li>
                <li class="nav-item"><a class="nav-link" href="#orders" data-bs-toggle="tab">Đơn hàng</a></li>
                <li class="nav-item"><a class="nav-link" href="#wishlist" data-bs-toggle="tab">Yêu thích</a></li>
                <li class="nav-item"><a class="nav-link" href="#reviews" data-bs-toggle="tab">Đánh giá</a></li>
            </ul>

            <div class="tab-content">
                <!-- Info -->
                <div class="tab-pane fade show active" id="info">
                    <div class="card mb-4">
                        <div class="card-body">
                            <div class="row mb-3">
                                <div class="col-sm-3"><strong>Họ tên</strong></div>
                                <div class="col-sm-9 text-muted"><c:out value="${user!=null ? user.name : ''}"/></div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-sm-3"><strong>Email</strong></div>
                                <div class="col-sm-9 text-muted"><c:out value="${user!=null ? user.email : ''}"/></div>
                            </div>
                            <div class="row mb-3">
                                <div class="col-sm-3"><strong>Số điện thoại</strong></div>
                                <div class="col-sm-9 text-muted"><c:out value="${user!=null ? user.phone : ''}"/></div>
                            </div>
                        </div>
                    </div>

                    <!-- Chart -->
                    <div class="card mb-4">
                        <div class="card-body">
                            <div class="d-flex justify-content-between align-items-center mb-3">
                                <h5 class="mb-0">📊 Hoạt động mua sắm theo tháng</h5>
                                <select id="yearSelect" class="form-select form-select-sm" style="width:auto;">
                                    <option value="2024">2024</option>
                                    <option value="2025" selected>2025</option>
                                    <option value="2026">2026</option>
                                </select>
                            </div>
                            <canvas id="orderChart" height="140"></canvas>
                        </div>
                    </div>
                </div>

                <!-- Orders -->
                <div class="tab-pane fade" id="orders">
                    <div class="card mb-4">
                        <div class="card-body">
                            <h5 class="mb-3">📦 Danh sách đơn hàng đã đặt</h5>
                            <table class="table table-striped">
                                <thead>
                                <tr>
                                    <th>Mã đơn</th>
                                    <th>Ngày đặt</th>
                                    <th>Sản phẩm</th>
                                    <th>Tổng tiền</th>
                                    <th>Trạng thái</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="order" items="${orders}">
                                    <tr>
                                        <td>${order.id}</td>
                                        <td>${order.date}</td>
                                        <td>${order.productName}</td>
                                        <td>${order.total} đ</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${order.status=='PAID'}">
                                                    <span class="badge bg-success">Đã thanh toán</span>
                                                </c:when>
                                                <c:when test="${order.status=='PENDING'}">
                                                    <span class="badge bg-warning">Đang xử lý</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge bg-danger">Hủy</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Wishlist -->
                <div class="tab-pane fade" id="wishlist">
                    <p>❤️ Sản phẩm yêu thích sẽ hiển thị ở đây...</p>
                </div>

                <!-- Reviews -->
                <div class="tab-pane fade" id="reviews">
                    <p>⭐ Các đánh giá của bạn sẽ hiển thị ở đây...</p>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Chart.js Script -->
<script>
    const labelsVN = [
        'Tháng 1','Tháng 2','Tháng 3','Tháng 4','Tháng 5','Tháng 6',
        'Tháng 7','Tháng 8','Tháng 9','Tháng 10','Tháng 11','Tháng 12'
    ];

    const orderData = {
        2024: [12, 9, 14, 10, 8, 11, 13, 7, 9, 10, 12, 15],
        2025: [15, 11, 13, 12, 9, 14, 16, 10, 12, 13, 14, 17],
        2026: [18, 14, 15, 13, 12, 16, 19, 11, 13, 15, 17, 20]
    };

    const ctx = document.getElementById('orderChart').getContext('2d');
    let chartInstance = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: labelsVN,
            datasets: [{
                label: '2024',
                data: orderData[2024],
                backgroundColor: 'rgba(54, 162, 235, 0.7)'
            }]
        },
        options: {
            responsive: true,
            scales: { y: { beginAtZero: true, ticks: { stepSize: 1 } } },
            plugins: { title: { display: true, text: 'Số đơn hàng theo tháng (2024)' } }
        }
    });

    document.getElementById('yearSelect').addEventListener('change', function() {
        const year = this.value;
        chartInstance.data.datasets[0].label = year;
        chartInstance.data.datasets[0].data = orderData[year];
        chartInstance.options.plugins.title.text = `Số đơn hàng theo tháng (${year})`;
        chartInstance.update();
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
