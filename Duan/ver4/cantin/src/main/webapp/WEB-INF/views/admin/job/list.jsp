<c:set var="pageTitle" value="Quản lý tuyển dụng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="toolbar"><h2 style="margin:0;flex:1">Quản lý tuyển dụng</h2><a class="btn" href="${ctx}/admin/jobs?action=new">Thêm mới</a></div>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Mã tin</th><th>Vị trí</th><th>Mô tả công việc</th><th>Yêu cầu</th><th class="num">Mức lương</th><th class="num">Số lượng</th><th>Hạn nộp</th><th></th></tr>
  <c:forEach var="j" items="${jobs}">
    <tr><td>${j.code}</td><td><c:out value="${j.position}"/></td><td><c:out value="${j.shortDescription}"/></td><td><c:out value="${j.shortRequirements}"/></td>
      <td class="num"><fmt:formatNumber value="${j.salary}" pattern="#,##0"/>đ</td><td class="num">${j.quantity}</td>
      <td><fmt:formatDate value="${j.deadline}" pattern="dd/MM/yyyy"/></td>
      <td><div class="actions" style="margin:0"><a class="btn sm" href="${ctx}/admin/jobs?action=edit&id=${j.id}">Sửa</a><a class="btn danger sm" href="${ctx}/admin/jobs?action=confirmDelete&id=${j.id}">Xóa</a></div></td></tr>
  </c:forEach>
</table></div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
