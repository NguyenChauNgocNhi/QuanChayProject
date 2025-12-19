<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Home Page</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
    <link rel="stylesheet" href="assets/css/bootstrap.min.css"/>
    <script src="assets/js/bootstrap.bundle.min.js"></script>
    <style>
        footer {
            background-color: #28a745;;
            color: white;
            padding: 40px 20px 20px;
            font-size: 15px;
        }

        .footer-content {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            max-width: 1200px;
            margin: auto;
            gap: 50px;
        }

            .footer-content div {
                flex: 1;
                min-width: 250px;
            }

            .footer-content h4 {
                font-size: 22px;
                margin-bottom: 15px;
            }

            .footer-content p,
            .footer-content a {
                color: white;
                text-decoration: none;
            }

        .social a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: white;
            color: #14a44d;
            font-size: 18px;
            margin-right: 8px;
            transition: 0.3s;
            text-decoration: none;
        }

            .social a:hover {
                background-color: #0e7a38;
                color: white;
            }

        .links {
            flex: 1;
            min-width: 200px; 
        }

            .links a {
                color: var(--white);
                display: block; 
                margin-bottom: 8px; 
                font-size: 1em;
                transition: color 0.3s ease;
            }

                .links a:hover {
                    text-decoration: underline;
                }

        .copy {
            text-align: center;
            padding-top: 20px;
            font-size: 14px;
            border-top: 1px solid rgba(255,255,255,0.3);
            margin-top: 20px;
        }
    </style>
</head>
<body>

<footer id="main-footer">
    <div class="footer-content">
        <div class="about">
            <h4>Cửa hàng chay</h4>
            <p>Chúng tôi chuyên cung cấp các món chay chất lượng cao.</p>
            <p><b>Địa chỉ:</b> 77 Nguyễn Huệ, Huế</p>
            <p><b>Liên hệ:</b> 0123.456.789</p>
            <p><b>Giờ làm việc:</b> Thứ 2 - Chủ Nhật: 10h - 22h</p>
        </div>
        <div class="social">
            <h4>Kết nối với chúng tôi</h4>
            <a href="#"><i class="fa-brands fa-facebook"></i></a>
            <a href="#"><i class="fa-brands fa-instagram"></i></a>
            <a href="#"><i class="fa-brands fa-youtube"></i></a>
        </div>
        <div class="links">
            <h4>Liên kết hữu ích</h4>
            <a href="#">Trang chủ</a>
            <a href="#">Liên hệ chúng tôi</a>
        </div>
    </div>
    <div class="copy">© 2025 Ngọc Nhi. Tất cả các quyền được bảo lưu.</div>
</footer>

</body>
</html>
