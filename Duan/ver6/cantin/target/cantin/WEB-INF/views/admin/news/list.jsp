<c:set var="pageTitle" value="Quản lý tin tức"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="d-flex justify-content-between align-items-center mb-3">
  <h1 class="h3 mb-0">Quản lý tin tức</h1>
  <a class="btn btn-success" href="${ctx}/admin/news?action=new">Thêm mới</a>
</div>
<div class="card"><div class="table-responsive">
  <table class="table table-hover align-middle mb-0">
    <thead class="table-light"><tr><th>Mã tin</th><th>Tiêu đề</th><th>Nội dung</th><th>Hình ảnh</th><th>Ngày đăng</th><th>Người đăng</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="n" items="${pg.items}">
      <tr>
        <td class="text-nowrap">${n.code}</td>
        <td class="fw-medium"><c:out value="${n.title}"/></td>
        <td class="small text-body-secondary"><c:out value="${n.shortContent}"/></td>
        <td><c:if test="${not empty n.image}"><img class="rounded object-fit-cover" width="56" height="42" src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""></c:if></td>
        <td class="text-nowrap"><fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy HH:mm"/></td>
        <td><c:out value="${n.authorName}"/></td>
        <td class="text-end text-nowrap">
          <a class="btn btn-outline-primary btn-sm" href="${ctx}/admin/news?action=edit&id=${n.id}">Sửa</a>
          <a class="btn btn-outline-danger btn-sm" href="${ctx}/admin/news?action=confirmDelete&id=${n.id}">Xóa</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
