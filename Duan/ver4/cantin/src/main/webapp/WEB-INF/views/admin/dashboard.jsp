<c:set var="pageTitle" value="Quản trị"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h2>Quản trị căn tin</h2>
<div class="dash">
  <a class="card" href="${ctx}/admin/orders?status=Chờ xử lý"><div class="n">${pendingOrders}</div>Đơn hàng chờ xử lý</a>
  <a class="card" href="${ctx}/admin/contacts?status=Chưa đọc"><div class="n">${unreadContacts}</div>Liên hệ chưa đọc</a>
  <a class="card" href="${ctx}/admin/dishes"><h3>Quản lý món ăn</h3>Thêm, sửa, xóa món</a>
  <a class="card" href="${ctx}/admin/news"><h3>Quản lý tin tức</h3>Đăng và chỉnh sửa bài viết</a>
  <a class="card" href="${ctx}/admin/jobs"><h3>Quản lý tuyển dụng</h3>Tin tuyển dụng</a>
  <a class="card" href="${ctx}/admin/users"><h3>Quản lý tài khoản</h3>Khóa / mở khóa / xóa khách hàng</a>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
