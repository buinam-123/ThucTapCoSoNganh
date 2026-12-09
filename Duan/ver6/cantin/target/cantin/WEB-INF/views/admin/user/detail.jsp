<c:set var="pageTitle" value="Chi tiết tài khoản"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="row justify-content-center">
  <div class="col-lg-8">
    <div class="card"><div class="card-body p-4">
      <h1 class="h4 mb-4">Tài khoản ${u.code}</h1>
      <dl class="row">
        <dt class="col-sm-4 fw-normal text-body-secondary">Họ và tên</dt><dd class="col-sm-8"><c:out value="${u.fullName}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Email</dt><dd class="col-sm-8"><c:out value="${u.email}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Số điện thoại</dt><dd class="col-sm-8"><c:out value="${u.phone}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Địa chỉ</dt><dd class="col-sm-8"><c:out value="${u.address}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Trạng thái</dt><dd class="col-sm-8"><span class="badge text-bg-${u.locked ? 'danger' : 'success'}">${u.locked ? 'Đã khóa' : 'Hoạt động'}</span></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Ngày đăng ký</dt><dd class="col-sm-8"><fmt:formatDate value="${u.createdAt}" pattern="dd/MM/yyyy HH:mm"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Số đơn hàng đã đặt</dt><dd class="col-sm-8 mb-0">${u.orderCount}</dd>
      </dl>
      <div class="d-flex flex-wrap gap-2 mt-4">
        <a class="btn btn-outline-secondary" href="${ctx}/admin/users">Quay lại</a>
        <a class="btn btn-outline-primary" href="${ctx}/admin/users?action=confirmLock&id=${u.id}">${u.locked ? 'Mở khóa' : 'Khóa'}</a>
        <a class="btn btn-outline-danger" href="${ctx}/admin/users?action=confirmDelete&id=${u.id}">Xóa</a>
      </div>
    </div></div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
