<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Bài 4 - Bước 2</title>
</head>
<body>
<h1>Bước 2: Thông tin Gian hàng</h1>

<form action="<%= request.getContextPath() %>/seller/register/step-2" method="post">
    <div>
        <label>Tên gian hàng</label>
        <input name="shopName" value="${sellerRegisterForm.shopName}" required>
    </div>
    <div>
        <label>Địa chỉ gian hàng</label>
        <input name="shopAddress" value="${sellerRegisterForm.shopAddress}" required>
    </div>
    <div>
        <label>Loại hình kinh doanh</label>
        <input name="businessType" value="${sellerRegisterForm.businessType}" required>
    </div>
    <button type="submit">Tiếp</button>
</form>
</body>
</html>
