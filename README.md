# Bài 4 - Form Đăng ký Nhà bán hàng 3 bước

## Phân tích và đề xuất 2 giải pháp

### Giải pháp 1: Dùng input hidden

Server gửi dữ liệu bước trước về client bằng các thẻ:

```html
<input type="hidden" name="ownerName" value="...">
```

Sau đó các bước tiếp theo gửi ngược dữ liệu này về server.

Ưu điểm là server không tốn RAM để giữ dữ liệu tạm. Nhược điểm là người dùng có thể F12 sửa HTML, dữ liệu dễ bị can thiệp, và form 50 trường sẽ rất rối.

### Giải pháp 2: Dùng @SessionAttributes

Controller giữ object form tạm trong session bằng `@SessionAttributes("sellerRegisterForm")`.
Bước 1, bước 2 cùng ghi vào một object. Bước 3 xác nhận và lưu DB một lần.

Ưu điểm là dữ liệu không bị đẩy qua lại bằng hidden input, phù hợp form nhiều bước và có thông tin nhạy cảm.
Nhược điểm là tốn RAM server nếu nhiều người nhập dở rồi bỏ đi.

## So sánh

| Tiêu chí | input hidden | @SessionAttributes |
|---|---|---|
| Bảo mật | Thấp hơn, khách có thể F12 sửa HTML | Tốt hơn, dữ liệu tạm nằm trên server |
| Độ phức tạp code | Dễ với form nhỏ, rối với 50 trường | Gọn hơn cho wizard form |
| Rủi ro phình bộ nhớ server | Gần như không | Có, nếu không dọn session |

Chốt giải pháp an toàn hơn: dùng `@SessionAttributes`, nhưng bắt buộc gọi `status.setComplete()` sau khi lưu DB thành công để xóa dữ liệu tạm khỏi session.

## Cách chạy

Đây là project Spring MVC thuần dạng WAR, không dùng Spring Boot.

```powershell
.\gradlew.bat build
```

Deploy file WAR trong `build/libs` lên Tomcat 10 trở lên.
