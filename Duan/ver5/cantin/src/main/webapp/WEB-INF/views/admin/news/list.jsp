<c:set var="pageTitle" value="Quản lý tin tức"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="toolbar"><h2 style="margin:0;flex:1">Quản lý tin tức</h2><a class="btn" href="${ctx}/admin/news?action=new">Thêm mới</a></div>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Mã tin</th><th>Tiêu đề</th><th>Nội dung</th><th>Hình ảnh</th><th>Ngày đăng</th><th>Người đăng</th><th></th></tr>
  <c:forEach var="n" items="${pg.items}">
    <tr><td>${n.code}</td><td><c:out value="${n.title}"/></td><td><c:out value="${n.shortContent}"/></td>
      <td><c:if test="${not empty n.image}"><img class="sm" src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""></c:if></td>
      <td><fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy HH:mm"/></td><td><c:out value="${n.authorName}"/></td>
      <td><div class="actions" style="margin:0"><a class="btn sm" href="${ctx}/admin/news?action=edit&id=${n.id}">Sửa</a><a class="btn danger sm" href="${ctx}/admin/news?action=confirmDelete&id=${n.id}">Xóa</a></div></td></tr>
  </c:forEach>
</table></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
