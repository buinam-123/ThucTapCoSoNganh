<c:set var="pageTitle" value="Quản trị"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h1 class="h3 mb-3">Quản trị căn tin</h1>
<div class="row g-3 mb-4">
  <div class="col-sm-6">
    <a class="card text-body text-decoration-none h-100" href="${ctx}/admin/orders?status=Chờ xử lý">
      <div class="card-body"><div class="display-6 fw-semibold">${pendingOrders}</div><div class="text-body-secondary">Đơn hàng chờ xử lý</div></div>
    </a>
  </div>
  <div class="col-sm-6">
    <a class="card text-body text-decoration-none h-100" href="${ctx}/admin/contacts?status=Chưa đọc">
      <div class="card-body"><div class="display-6 fw-semibold">${unreadContacts}</div><div class="text-body-secondary">Liên hệ chưa đọc</div></div>
    </a>
  </div>
</div>
<div class="list-group">
  <a class="list-group-item list-group-item-action py-3" href="${ctx}/admin/dishes"><div class="fw-semibold">Quản lý món ăn</div><div class="small text-body-secondary">Thêm, sửa, xóa món</div></a>
  <a class="list-group-item list-group-item-action py-3" href="${ctx}/admin/news"><div class="fw-semibold">Quản lý tin tức</div><div class="small text-body-secondary">Đăng và chỉnh sửa bài viết</div></a>
  <a class="list-group-item list-group-item-action py-3" href="${ctx}/admin/jobs"><div class="fw-semibold">Quản lý tuyển dụng</div><div class="small text-body-secondary">Tin tuyển dụng</div></a>
  <a class="list-group-item list-group-item-action py-3" href="${ctx}/admin/users"><div class="fw-semibold">Quản lý tài khoản</div><div class="small text-body-secondary">Khóa, mở khóa, xóa khách hàng</div></a>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
