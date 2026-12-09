<c:set var="pageTitle" value="Chi tiết tài khoản"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="card wide">
  <h2>Tài khoản ${u.code}</h2>
  <dl class="kv">
    <dt>Họ và tên</dt><dd><c:out value="${u.fullName}"/></dd>
    <dt>Email</dt><dd><c:out value="${u.email}"/></dd>
    <dt>Số điện thoại</dt><dd><c:out value="${u.phone}"/></dd>
    <dt>Địa chỉ</dt><dd><c:out value="${u.address}"/></dd>
    <dt>Trạng thái</dt><dd><span class="badge ${u.locked ? 'bad' : 'ok'}">${u.locked ? 'Đã khóa' : 'Hoạt động'}</span></dd>
    <dt>Ngày đăng ký</dt><dd><fmt:formatDate value="${u.createdAt}" pattern="dd/MM/yyyy HH:mm"/></dd>
    <dt>Số đơn hàng đã đặt</dt><dd>${u.orderCount}</dd>
  </dl>
  <div class="actions">
    <a class="btn secondary" href="${ctx}/admin/users">Quay lại</a>
    <a class="btn" href="${ctx}/admin/users?action=confirmLock&id=${u.id}">${u.locked ? 'Mở khóa' : 'Khóa'}</a>
    <a class="btn danger" href="${ctx}/admin/users?action=confirmDelete&id=${u.id}">Xóa</a>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
