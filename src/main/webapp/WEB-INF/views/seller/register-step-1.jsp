<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Bài 4 - Bước 1</title>
</head>
<body>
<h1>Bước 1: Thông tin cá nhân</h1>

<form action="<%= request.getContextPath() %>/seller/register/step-1" method="post">
    <div>
        <label>Họ tên chủ shop</label>
        <input name="ownerName" value="${sellerRegisterForm.ownerName}" required>
    </div>
    <div>
        <label>Email</label>
        <input name="email" value="${sellerRegisterForm.email}" type="email" required>
    </div>
    <div>
        <label>Số điện thoại</label>
        <input name="phone" value="${sellerRegisterForm.phone}" required>
    </div>
    <button type="submit">Tiếp</button>
</form>
</body>
</html>
