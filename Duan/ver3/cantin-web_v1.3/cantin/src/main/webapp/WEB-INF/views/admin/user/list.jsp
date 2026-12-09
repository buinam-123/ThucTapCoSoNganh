<c:set var="pageTitle" value="Quản lý tài khoản khách hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h2>Quản lý tài khoản khách hàng</h2>
<form class="toolbar" method="get" action="${ctx}/admin/users">
  <label>Từ khóa (tên / email / số điện thoại)<input name="keyword" value="<c:out value='${param.keyword}'/>"></label>
  <button class="btn">Tìm kiếm</button>
</form>
<c:choose>
<c:when test="${pg.total == 0}"><div class="card">Không có dữ liệu phù hợp.</div></c:when>
<c:otherwise>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Mã KH</th><th>Họ và tên</th><th>Email</th><th>Số điện thoại</th><th>Trạng thái</th><th></th></tr>
  <c:forEach var="u" items="${pg.items}">
    <tr><td>${u.code}</td>
      <td><a href="${ctx}/admin/users?action=detail&id=${u.id}"><c:out value="${u.fullName}"/></a></td>
      <td><c:out value="${u.email}"/></td><td><c:out value="${u.phone}"/></td>
      <td><span class="badge ${u.locked ? 'bad' : 'ok'}">${u.locked ? 'Đã khóa' : 'Hoạt động'}</span></td>
      <td><div class="actions" style="margin:0">
        <a class="btn sm" href="${ctx}/admin/users?action=confirmLock&id=${u.id}">${u.locked ? 'Mở khóa' : 'Khóa'}</a>
        <a class="btn danger sm" href="${ctx}/admin/users?action=confirmDelete&id=${u.id}">Xóa</a></div></td></tr>
  </c:forEach>
</table></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
