<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.rikkeimall.bai4.dto.SellerRegisterForm" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Bài 4 - Thành công</title>
</head>
<body>
<h1>Đăng ký thành công</h1>
<p>Dữ liệu tạm trong session đã được dọn bằng <code>SessionStatus#setComplete()</code>.</p>

<h2>Danh sách nhà bán hàng đã lưu giả lập</h2>
<ul>
<%
    List<SellerRegisterForm> sellers = (List<SellerRegisterForm>) request.getAttribute("sellers");
    for (SellerRegisterForm seller : sellers) {
%>
    <li><%= seller.getShopName() %></li>
<%
    }
%>
</ul>

<p><a href="<%= request.getContextPath() %>/seller/register/step-1">Đăng ký shop khác</a></p>
</body>
</html>
