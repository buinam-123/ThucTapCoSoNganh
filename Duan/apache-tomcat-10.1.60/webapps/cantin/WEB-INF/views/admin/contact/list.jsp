<c:set var="pageTitle" value="Quản lý liên hệ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h1 class="h3 mb-3">Quản lý liên hệ</h1>
<div class="card mb-3"><div class="card-body">
  <form class="row g-3 align-items-end" method="get" action="${ctx}/admin/contacts">
    <div class="col-md-6 col-lg-4">
      <label class="form-label" for="keyword">Từ khóa <span class="text-body-secondary">(tên, email, chủ đề)</span></label>
      <input class="form-control" id="keyword" name="keyword" value="<c:out value='${param.keyword}'/>">
    </div>
    <div class="col-md-6 col-lg-2">
      <label class="form-label" for="status">Trạng thái</label>
      <select class="form-select" id="status" name="status"><option value="">Tất cả</option>
        <c:forEach var="s" items="${statuses}"><option value="${s}" ${param.status == s ? 'selected' : ''}>${s}</option></c:forEach>
      </select>
    </div>
    <div class="col-6 col-lg-2">
      <label class="form-label" for="from">Từ ngày</label>
      <input class="form-control" id="from" type="date" name="from" value="<c:out value='${param.from}'/>">
    </div>
    <div class="col-6 col-lg-2">
      <label class="form-label" for="to">Đến ngày</label>
      <input class="form-control" id="to" type="date" name="to" value="<c:out value='${param.to}'/>">
    </div>
    <div class="col-12 col-lg-2 d-flex gap-2">
      <button class="btn btn-success">Tìm kiếm</button>
      <a class="btn btn-outline-secondary" href="${ctx}/admin/contacts">Bỏ lọc</a>
    </div>
  </form>
</div></div>
<c:choose>
<c:when test="${pg.total == 0}"><div class="alert alert-light border">Không có dữ liệu phù hợp.</div></c:when>
<c:otherwise>
<div class="card"><div class="table-responsive">
  <table class="table table-hover align-middle mb-0">
    <thead class="table-light"><tr><th>Mã LH</th><th>Người gửi</th><th>Chủ đề</th><th>Thời điểm gửi</th><th>Trạng thái</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="c" items="${pg.items}">
      <tr>
        <td class="text-nowrap">${c.code}</td>
        <td><c:out value="${c.fullName}"/></td>
        <td><a class="link-success fw-medium" href="${ctx}/admin/contacts?action=detail&id=${c.id}"><c:out value="${c.subject}"/></a></td>
        <td class="text-nowrap"><fmt:formatDate value="${c.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
        <td><span class="badge text-bg-${c.status == 'Chưa đọc' ? 'warning' : (c.status == 'Đã phản hồi' ? 'success' : 'secondary')}">${c.status}</span></td>
        <td class="text-end"><a class="btn btn-outline-danger btn-sm" href="${ctx}/admin/contacts?action=confirmDelete&id=${c.id}">Xóa</a></td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
