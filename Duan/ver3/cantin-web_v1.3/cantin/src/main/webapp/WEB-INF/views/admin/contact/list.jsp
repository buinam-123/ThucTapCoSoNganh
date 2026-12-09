<c:set var="pageTitle" value="Quản lý liên hệ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h2>Quản lý liên hệ</h2>
<form class="toolbar" method="get" action="${ctx}/admin/contacts">
  <label>Từ khóa (tên / email / chủ đề)<input name="keyword" value="<c:out value='${param.keyword}'/>"></label>
  <label>Trạng thái
    <select name="status"><option value="">Tất cả</option>
      <c:forEach var="s" items="${statuses}"><option value="${s}" ${param.status == s ? 'selected' : ''}>${s}</option></c:forEach>
    </select></label>
  <label>Từ ngày<input type="date" name="from" value="<c:out value='${param.from}'/>"></label>
  <label>Đến ngày<input type="date" name="to" value="<c:out value='${param.to}'/>"></label>
  <button class="btn">Tìm kiếm</button>
  <a class="btn secondary" href="${ctx}/admin/contacts">Bỏ lọc</a>
</form>
<c:choose>
<c:when test="${pg.total == 0}"><div class="card">Không có dữ liệu phù hợp.</div></c:when>
<c:otherwise>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Mã LH</th><th>Người gửi</th><th>Chủ đề</th><th>Thời điểm gửi</th><th>Trạng thái</th><th></th></tr>
  <c:forEach var="c" items="${pg.items}">
    <tr><td>${c.code}</td><td><c:out value="${c.fullName}"/></td>
      <td><a href="${ctx}/admin/contacts?action=detail&id=${c.id}"><c:out value="${c.subject}"/></a></td>
      <td><fmt:formatDate value="${c.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
      <td><span class="badge ${c.status == 'Chưa đọc' ? 'warn' : (c.status == 'Đã phản hồi' ? 'ok' : 'off')}">${c.status}</span></td>
      <td><a class="btn danger sm" href="${ctx}/admin/contacts?action=confirmDelete&id=${c.id}">Xóa</a></td></tr>
  </c:forEach>
</table></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
