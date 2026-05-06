<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Bài 4 - Bước 3</title>
</head>
<body>
<h1>Bước 3: Xác nhận thông tin</h1>

<ul>
    <li>Họ tên chủ shop: ${seller.ownerName}</li>
    <li>Email: ${seller.email}</li>
    <li>Số điện thoại: ${seller.phone}</li>
    <li>Tên gian hàng: ${seller.shopName}</li>
    <li>Địa chỉ gian hàng: ${seller.shopAddress}</li>
    <li>Loại hình kinh doanh: ${seller.businessType}</li>
</ul>

<form action="<%= request.getContextPath() %>/seller/register/complete" method="post">
    <button type="submit">Hoàn tất</button>
</form>
</body>
</html>
