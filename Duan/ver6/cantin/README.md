# Website Căn tin - Java Servlet/JSP (MVC thuần) + JDBC + MySQL

Không dùng Spring/Hibernate. Model = POJO + DAO (JDBC `PreparedStatement`), View = JSP + JSTL, Controller = Servlet.

## Yêu cầu
- JDK 17+, Maven 3.8+, Tomcat **10.1** (Jakarta EE 10), MySQL 8
- Dùng Tomcat 9? Đổi `jakarta.servlet` -> `javax.servlet` trong code, và URI JSTL `jakarta.tags.*` -> `http://java.sun.com/jsp/jstl/*`

## Chạy
1. Tạo CSDL + dữ liệu mẫu: `mysql -u root -p --default-character-set=utf8mb4 < database/schema.sql`
2. Sửa `src/main/resources/app.properties` (db.user, db.password...).
3. `mvn clean package` -> copy `target/cantin.war` vào `TOMCAT/webapps/` -> mở http://localhost:8080/cantin/
   (hoặc cấu hình Tomcat trong IntelliJ/Eclipse/NetBeans, import dạng Maven project).

## Tài khoản mẫu
| Vai trò | Đăng nhập | Mật khẩu |
|---|---|---|
| Quản trị | admin@cantin.vn | admin123 |
| Khách hàng | khach@cantin.vn | 123456 |

## Ghi chú
- Email (OTP, xác nhận đơn, phản hồi liên hệ): mặc định `mail.enabled=false` -> in ra console Tomcat và OTP hiện trên màn hình (demo). Đặt `mail.enabled=true` + thông tin SMTP SSL (cổng 465, ví dụ Gmail App Password) để gửi thật.
- Thanh toán chuyển khoản / ví điện tử dùng cổng giả lập (`/account/payment`).
- Điểm đánh giá món (`dishes.rating`) chỉ là cột dữ liệu mẫu vì đặc tả không có use case đánh giá.
- Ảnh upload lưu ở `upload.dir` (mặc định `~/cantin-uploads`), phục vụ qua `/uploads/*`.
- Giao diện chỉ dùng Bootstrap 5.3 (nạp từ CDN jsDelivr trong `common/header.jspf` và `common/footer.jspf`), không còn file CSS riêng. Cần có Internet khi chạy; muốn chạy offline thì tải bootstrap.min.css / bootstrap.bundle.min.js về `webapp/assets/` rồi đổi đường dẫn ở hai file trên.
