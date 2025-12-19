-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 19, 2025 lúc 07:54 AM
-- Phiên bản máy phục vụ: 10.4.27-MariaDB
-- Phiên bản PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `dulieu`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Món chay khô'),
(2, 'Món chay nước'),
(3, 'Tráng miệng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `image` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `price` double NOT NULL DEFAULT 0,
  `quantity` int(6) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `id_category` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `name`, `image`, `price`, `quantity`, `status`, `id_category`) VALUES
(1, 'Rau củ xào chay', 'raucuxao1.png', 32000, 25, 1, 1),
(2, 'Mì xào chay', 'mychay1.png', 41000, 0, 0, 1),
(3, 'Bún xào chay', 'bunxaochay1.png', 35000, 18, 1, 1),
(4, 'Đậu hũ chiên', 'dauhuchien1.png', 27000, 12, 1, 1),
(5, 'Chả chay', 'chachay1.png', 29000, 0, 0, 1),
(6, 'Phở chay', 'phochay1.png', 42000, 45, 1, 2),
(7, 'Canh chua chay', 'canhchuachay1.png', 31000, 0, 0, 2),
(8, 'Canh rau củ chay', 'canhraucuchay1.png', 33000, 28, 1, 2),
(9, 'Cháo nấm chay', 'chaonamchay1.png', 36000, 35, 1, 2),
(10, 'Bún bò Huế chay', 'bunbohue1.png', 45000, 0, 0, 2),
(11, 'Chè bắp', 'chebap1.png', 20000, 50, 1, 3),
(12, 'Chè đậu đỏ', 'chedaudo1.png', 23000, 0, 0, 3),
(13, 'Chè hạt sen', 'chehatsen1.png', 25000, 38, 1, 3),
(14, 'Chè khoai môn', 'chekhoaimon1.png', 24000, 0, 0, 3),
(15, 'Chè trôi nước', 'chetroinuoc1.png', 26000, 42, 1, 3),
(61, 'bcd', 'no_image.png', 27000, 10, 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_items`
--

CREATE TABLE `product_items` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL COMMENT 'liên kết sản phẩm',
  `image` varchar(250) NOT NULL COMMENT 'tên ảnh',
  `note` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product_items`
--

INSERT INTO `product_items` (`id`, `product_id`, `image`, `note`) VALUES
(1, 1, 'raucuxao1.png', 'Hỗn hợp bông cải, cà rốt, nấm và đậu que xào lửa lớn giữ trọn độ giòn. Món có nhiều màu sắc tươi sáng, hấp dẫn thị giác. Gia vị nêm nhẹ để giữ nguyên vị rau củ tự nhiên. Rất thích hợp cho người ăn lành mạnh và ít dầu mỡ.'),
(2, 1, 'raucuxao2.png', 'Hỗn hợp bông cải, cà rốt, nấm và đậu que xào lửa lớn giữ trọn độ giòn. Món có nhiều màu sắc tươi sáng, hấp dẫn thị giác. Gia vị nêm nhẹ để giữ nguyên vị rau củ tự nhiên. Rất thích hợp cho người ăn lành mạnh và ít dầu mỡ.'),
(3, 1, 'raucuxao3.png', 'Hỗn hợp bông cải, cà rốt, nấm và đậu que xào lửa lớn giữ trọn độ giòn. Món có nhiều màu sắc tươi sáng, hấp dẫn thị giác. Gia vị nêm nhẹ để giữ nguyên vị rau củ tự nhiên. Rất thích hợp cho người ăn lành mạnh và ít dầu mỡ.'),
(4, 2, 'mychay1.png', 'Mì xào kết hợp cải ngọt, cà rốt và nấm mang lại màu sắc bắt mắt. Sợi mì mềm vừa, thấm đều gia vị nhẹ nhàng. Dầu mè tạo thêm hương thơm đặc trưng của món Á. Thích hợp cho bữa sáng hoặc bữa nhẹ.'),
(5, 2, 'mychay2.png', 'Mì xào kết hợp cải ngọt, cà rốt và nấm mang lại màu sắc bắt mắt. Sợi mì mềm vừa, thấm đều gia vị nhẹ nhàng. Dầu mè tạo thêm hương thơm đặc trưng của món Á. Thích hợp cho bữa sáng hoặc bữa nhẹ.'),
(6, 2, 'mychay3.png', 'Mì xào kết hợp cải ngọt, cà rốt và nấm mang lại màu sắc bắt mắt. Sợi mì mềm vừa, thấm đều gia vị nhẹ nhàng. Dầu mè tạo thêm hương thơm đặc trưng của món Á. Thích hợp cho bữa sáng hoặc bữa nhẹ.'),
(7, 3, 'bunxaochay1.png', 'Bún gạo xào nhanh tay nên vẫn giữ được độ tơi và thơm. Kết hợp rau củ tươi làm món ăn thanh, ít dầu mỡ. Món có vị dịu, nhẹ bụng, phù hợp với mọi lứa tuổi. Dễ kết hợp với đậu hũ hoặc nấm để tăng dinh dưỡng.'),
(8, 3, 'bunxaochay2.png', 'Bún gạo xào nhanh tay nên vẫn giữ được độ tơi và thơm. Kết hợp rau củ tươi làm món ăn thanh, ít dầu mỡ. Món có vị dịu, nhẹ bụng, phù hợp với mọi lứa tuổi. Dễ kết hợp với đậu hũ hoặc nấm để tăng dinh dưỡng.'),
(9, 3, 'bunxaochay3.png', 'Bún gạo xào nhanh tay nên vẫn giữ được độ tơi và thơm. Kết hợp rau củ tươi làm món ăn thanh, ít dầu mỡ. Món có vị dịu, nhẹ bụng, phù hợp với mọi lứa tuổi. Dễ kết hợp với đậu hũ hoặc nấm để tăng dinh dưỡng.'),
(10, 4, 'dauhuchien1.png', 'Đậu hũ non được ráo nước rồi chiên đến khi lớp ngoài giòn rụm. Lớp trong vẫn mềm và béo nhẹ tạo cảm giác tương phản thú vị. Có thể dùng với nước tương tỏi ớt hoặc muối tiêu chanh. Món đơn giản nhưng luôn được yêu thích.'),
(11, 4, 'dauhuchien2.png', 'Đậu hũ non được ráo nước rồi chiên đến khi lớp ngoài giòn rụm. Lớp trong vẫn mềm và béo nhẹ tạo cảm giác tương phản thú vị. Có thể dùng với nước tương tỏi ớt hoặc muối tiêu chanh. Món đơn giản nhưng luôn được yêu thích.'),
(12, 4, 'dauhuchien3.png', 'Đậu hũ non được ráo nước rồi chiên đến khi lớp ngoài giòn rụm. Lớp trong vẫn mềm và béo nhẹ tạo cảm giác tương phản thú vị. Có thể dùng với nước tương tỏi ớt hoặc muối tiêu chanh. Món đơn giản nhưng luôn được yêu thích.'),
(13, 5, 'chachay1.png', 'Chả chay từ đậu nành được rim với nước tương và đường tạo độ bóng đẹp. Gia vị thấm sâu làm từng miếng chả đậm đà. Mùi thơm của tỏi boa rô giúp món hấp dẫn hơn. Rất hợp để ăn kèm cơm hoặc làm món mặn trong mâm cơm.'),
(14, 5, 'chachay2.png', 'Chả chay từ đậu nành được rim với nước tương và đường tạo độ bóng đẹp. Gia vị thấm sâu làm từng miếng chả đậm đà. Mùi thơm của tỏi boa rô giúp món hấp dẫn hơn. Rất hợp để ăn kèm cơm hoặc làm món mặn trong mâm cơm.'),
(15, 5, 'chachay3.png', 'Chả chay từ đậu nành được rim với nước tương và đường tạo độ bóng đẹp. Gia vị thấm sâu làm từng miếng chả đậm đà. Mùi thơm của tỏi boa rô giúp món hấp dẫn hơn. Rất hợp để ăn kèm cơm hoặc làm món mặn trong mâm cơm.'),
(16, 6, 'phochay1.png', 'Nước dùng rau củ được hầm lâu với nấm tạo độ đậm đà tự nhiên. Sợi phở mềm nhưng không nát, thấm nước dùng. Ăn kèm đậu hũ, tàu hũ ky và rau thơm rất hài hòa. Thích hợp cho bữa sáng thanh đạm mà vẫn đầy đủ năng lượng.'),
(17, 6, 'phochay2.png', 'Nước dùng rau củ được hầm lâu với nấm tạo độ đậm đà tự nhiên. Sợi phở mềm nhưng không nát, thấm nước dùng. Ăn kèm đậu hũ, tàu hũ ky và rau thơm rất hài hòa. Thích hợp cho bữa sáng thanh đạm mà vẫn đầy đủ năng lượng.'),
(18, 6, 'phochay3.png', 'Nước dùng rau củ được hầm lâu với nấm tạo độ đậm đà tự nhiên. Sợi phở mềm nhưng không nát, thấm nước dùng. Ăn kèm đậu hũ, tàu hũ ky và rau thơm rất hài hòa. Thích hợp cho bữa sáng thanh đạm mà vẫn đầy đủ năng lượng.'),
(19, 7, 'canhchuachay1.png', 'Nấu với thơm, cà chua, bạc hà và đậu bắp tạo vị chua ngọt hài hòa. Nước canh mát, thơm và rất dễ ăn. Thích hợp cho bữa cơm gia đình vào ngày nóng. Món nhẹ nhưng vẫn đầy đủ hương vị.'),
(20, 7, 'canhchaychua2.png', 'Nấu với thơm, cà chua, bạc hà và đậu bắp tạo vị chua ngọt hài hòa. Nước canh mát, thơm và rất dễ ăn. Thích hợp cho bữa cơm gia đình vào ngày nóng. Món nhẹ nhưng vẫn đầy đủ hương vị.'),
(21, 7, 'canhchaychua3.png', 'Nấu với thơm, cà chua, bạc hà và đậu bắp tạo vị chua ngọt hài hòa. Nước canh mát, thơm và rất dễ ăn. Thích hợp cho bữa cơm gia đình vào ngày nóng. Món nhẹ nhưng vẫn đầy đủ hương vị.'),
(22, 8, 'canhraucuchay1.png', 'Gồm cà rốt, su su, bắp non và bông cải hầm nhẹ. Nước canh trong, vị ngọt tự nhiên từ các loại rau củ tươi. Món nhẹ bụng và giàu vitamin, rất hợp cho bữa ăn gia đình. Mang đến cảm giác thanh đạm nhưng vẫn đầy đủ dinh dưỡng.'),
(23, 8, 'canhraucuchay2.png', 'Gồm cà rốt, su su, bắp non và bông cải hầm nhẹ. Nước canh trong, vị ngọt tự nhiên từ các loại rau củ tươi. Món nhẹ bụng và giàu vitamin, rất hợp cho bữa ăn gia đình. Mang đến cảm giác thanh đạm nhưng vẫn đầy đủ dinh dưỡng.'),
(24, 8, 'canhraucuchay3.png', 'Gồm cà rốt, su su, bắp non và bông cải hầm nhẹ. Nước canh trong, vị ngọt tự nhiên từ các loại rau củ tươi. Món nhẹ bụng và giàu vitamin, rất hợp cho bữa ăn gia đình. Mang đến cảm giác thanh đạm nhưng vẫn đầy đủ dinh dưỡng.'),
(25, 9, 'chaonamchay1.png', 'Gạo được nấu cùng nhiều loại nấm cho hương vị ngọt tự nhiên. Cháo mịn, thơm và dễ tiêu hóa, thích hợp cho người lớn tuổi hoặc trẻ nhỏ. Món đơn giản nhưng đầy dinh dưỡng. Dùng nóng giúp ấm bụng và khỏe người.'),
(26, 9, 'chaonamchay2.png', 'Gạo được nấu cùng nhiều loại nấm cho hương vị ngọt tự nhiên. Cháo mịn, thơm và dễ tiêu hóa, thích hợp cho người lớn tuổi hoặc trẻ nhỏ. Món đơn giản nhưng đầy dinh dưỡng. Dùng nóng giúp ấm bụng và khỏe người.'),
(27, 9, 'chaonamchay3.png', 'Gạo được nấu cùng nhiều loại nấm cho hương vị ngọt tự nhiên. Cháo mịn, thơm và dễ tiêu hóa, thích hợp cho người lớn tuổi hoặc trẻ nhỏ. Món đơn giản nhưng đầy dinh dưỡng. Dùng nóng giúp ấm bụng và khỏe người.'),
(28, 10, 'bunbohue1.png', 'Nước dùng được nấu từ sả, thơm và các loại rau củ nên đậm vị tự nhiên. Sợi bún lớn ăn mềm, đi cùng chả chay và nấm tạo cảm giác tròn vị như món mặn. Hương sả nổi bật làm món thơm đặc trưng. Thích hợp cho người thích món đậm đà mà không béo.'),
(29, 10, 'bunbohue2.png', 'Nước dùng được nấu từ sả, thơm và các loại rau củ nên đậm vị tự nhiên. Sợi bún lớn ăn mềm, đi cùng chả chay và nấm tạo cảm giác tròn vị như món mặn. Hương sả nổi bật làm món thơm đặc trưng. Thích hợp cho người thích món đậm đà mà không béo.'),
(30, 10, 'bunbohue3.png', 'Nước dùng được nấu từ sả, thơm và các loại rau củ nên đậm vị tự nhiên. Sợi bún lớn ăn mềm, đi cùng chả chay và nấm tạo cảm giác tròn vị như món mặn. Hương sả nổi bật làm món thơm đặc trưng. Thích hợp cho người thích món đậm đà mà không béo.'),
(31, 11, 'chebap1.png', 'Hạt bắp dẻo mềm nấu chung với nước cốt dừa tạo hương thơm đặc trưng. Món có vị ngọt tự nhiên từ bắp. Dùng lạnh rất mát và dễ chịu. Phù hợp cho trẻ em và cả người lớn.'),
(32, 11, 'chebap2.png', 'Hạt bắp dẻo mềm nấu chung với nước cốt dừa tạo hương thơm đặc trưng. Món có vị ngọt tự nhiên từ bắp. Dùng lạnh rất mát và dễ chịu. Phù hợp cho trẻ em và cả người lớn.'),
(33, 11, 'chebap3.png', 'Hạt bắp dẻo mềm nấu chung với nước cốt dừa tạo hương thơm đặc trưng. Món có vị ngọt tự nhiên từ bắp. Dùng lạnh rất mát và dễ chịu. Phù hợp cho trẻ em và cả người lớn.'),
(34, 12, 'chedaudo1.png', 'Đậu đỏ hầm mềm cho vị ngọt thanh và mùi thơm nhẹ. Nước chè có màu đỏ đẹp mắt, tự nhiên. Dùng nóng ấm bụng, dùng lạnh thì rất mát. Món thích hợp vào cả mùa nóng và mùa lạnh.'),
(35, 12, 'chedaudo2.png', 'Đậu đỏ hầm mềm cho vị ngọt thanh và mùi thơm nhẹ. Nước chè có màu đỏ đẹp mắt, tự nhiên. Dùng nóng ấm bụng, dùng lạnh thì rất mát. Món thích hợp vào cả mùa nóng và mùa lạnh.'),
(36, 12, 'chedaudo3.png', 'Đậu đỏ hầm mềm cho vị ngọt thanh và mùi thơm nhẹ. Nước chè có màu đỏ đẹp mắt, tự nhiên. Dùng nóng ấm bụng, dùng lạnh thì rất mát. Món thích hợp vào cả mùa nóng và mùa lạnh.'),
(37, 13, 'chehatsen1.png', 'Hạt sen nấu chín mềm, giữ được vị bùi nhẹ và thơm. Món có vị ngọt thanh không gắt, dễ ăn. Tốt cho giấc ngủ và hệ thần kinh. Thường được dùng trong các bữa tiệc chay trang nhã.'),
(38, 13, 'chehatsen2.png', 'Hạt sen nấu chín mềm, giữ được vị bùi nhẹ và thơm. Món có vị ngọt thanh không gắt, dễ ăn. Tốt cho giấc ngủ và hệ thần kinh. Thường được dùng trong các bữa tiệc chay trang nhã.'),
(39, 13, 'chehatsen3.png', 'Hạt sen nấu chín mềm, giữ được vị bùi nhẹ và thơm. Món có vị ngọt thanh không gắt, dễ ăn. Tốt cho giấc ngủ và hệ thần kinh. Thường được dùng trong các bữa tiệc chay trang nhã.'),
(40, 14, 'chekhoaimon1.png', 'Khoai môn bùi, thơm và mềm được nấu cùng nước dừa. Vị béo nhẹ và ngọt dịu làm món ăn hấp dẫn. Kết cấu khoai mềm tan nhưng không nát. Rất hợp dùng làm món kết thúc bữa ăn.'),
(41, 14, 'chekhoaimon2.png', 'Khoai môn bùi, thơm và mềm được nấu cùng nước dừa. Vị béo nhẹ và ngọt dịu làm món ăn hấp dẫn. Kết cấu khoai mềm tan nhưng không nát. Rất hợp dùng làm món kết thúc bữa ăn.'),
(42, 14, 'chekhoaimon3.png', 'Khoai môn bùi, thơm và mềm được nấu cùng nước dừa. Vị béo nhẹ và ngọt dịu làm món ăn hấp dẫn. Kết cấu khoai mềm tan nhưng không nát. Rất hợp dùng làm món kết thúc bữa ăn.'),
(43, 15, 'chetroinuoc1.png', 'Bánh làm từ bột nếp nhân đậu xanh được luộc đến khi nổi lên mặt nước. Nước đường gừng thơm ấm giúp món ăn đậm đà. Lớp vỏ mềm dẻo, nhân ngọt vừa đủ. Rất phù hợp với các dịp lễ chay.'),
(44, 15, 'chetroinuoc2.png', 'Bánh làm từ bột nếp nhân đậu xanh được luộc đến khi nổi lên mặt nước. Nước đường gừng thơm ấm giúp món ăn đậm đà. Lớp vỏ mềm dẻo, nhân ngọt vừa đủ. Rất phù hợp với các dịp lễ chay.'),
(45, 15, 'chetroinuoc3.png', 'Bánh làm từ bột nếp nhân đậu xanh được luộc đến khi nổi lên mặt nước. Nước đường gừng thơm ấm giúp món ăn đậm đà. Lớp vỏ mềm dẻo, nhân ngọt vừa đủ. Rất phù hợp với các dịp lễ chay.');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `phone` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `role` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `role`) VALUES
(1, 'Lê Văn Tèo', 'lvteo@gmail.com', '0913333333', '123', ''),
(2, 'Trần Thị Út', 'ttut@gmail.com', '0903333333', '123', 'admin'),
(3, 'Hồ Mai', 'homai@gmail.com', '0123456789', 'd41d8cd98f00b204e9800998ecf8427e', ''),
(5, 'Ngọc Nhi', 'ngocnhi@gmail.com', '0911695856', 'e10adc3949ba59abbe56e057f20f883e', 'admin'),
(7, 'Trung', 'trung@gmail.com', '0987654321', '202cb962ac59075b964b07152d234b70', ''),
(11, 'Tú', 'tu@gmail.com', '0987878787', '202cb962ac59075b964b07152d234b70', ''),
(12, 'Trần Ngọc', 'tranngoc@gmail.com', '0956565656', 'c4ca4238a0b923820dcc509a6f75849b', ''),
(13, 'Đỗ A', 'abc@gmail.com', '0123123123', 'eccbc87e4b5ce2fe28308fd9f2a7baf3', '');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_category` (`id_category`);

--
-- Chỉ mục cho bảng `product_items`
--
ALTER TABLE `product_items`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT cho bảng `product_items`
--
ALTER TABLE `product_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`id_category`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
