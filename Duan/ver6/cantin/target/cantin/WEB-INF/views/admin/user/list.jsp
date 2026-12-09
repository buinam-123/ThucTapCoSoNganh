<c:set var="pageTitle" value="Quản lý tài khoản khách hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h1 class="h3 mb-3">Quản lý tài khoản khách hàng</h1>
<form class="row g-2 mb-3" method="get" action="${ctx}/admin/users">
  <div class="col-sm"><input class="form-control" name="keyword" value="<c:out value='${param.keyword}'/>" placeholder="Tìm theo tên, email hoặc số điện thoại" aria-label="Từ khóa"></div>
  <div class="col-sm-auto"><button class="btn btn-success">Tìm kiếm</button></div>
</form>
<c:choose>
<c:when test="${pg.total == 0}"><div class="alert alert-light border">Không có dữ liệu phù hợp.</div></c:when>
<c:otherwise>
<div class="card"><div class="table-responsive">
  <table class="table table-hover align-middle mb-0">
    <thead class="table-light"><tr><th>Mã KH</th><th>Họ và tên</th><th>Email</th><th>Số điện thoại</th><th>Trạng thái</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="u" items="${pg.items}">
      <tr>
        <td class="text-nowrap">${u.code}</td>
        <td><a class="link-success fw-medium" href="${ctx}/admin/users?action=detail&id=${u.id}"><c:out value="${u.fullName}"/></a></td>
        <td><c:out value="${u.email}"/></td>
        <td><c:out value="${u.phone}"/></td>
        <td><span class="badge text-bg-${u.locked ? 'danger' : 'success'}">${u.locked ? 'Đã khóa' : 'Hoạt động'}</span></td>
        <td class="text-end text-nowrap">
          <a class="btn btn-outline-primary btn-sm" href="${ctx}/admin/users?action=confirmLock&id=${u.id}">${u.locked ? 'Mở khóa' : 'Khóa'}</a>
          <a class="btn btn-outline-danger btn-sm" href="${ctx}/admin/users?action=confirmDelete&id=${u.id}">Xóa</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
