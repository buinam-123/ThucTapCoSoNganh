<c:set var="pageTitle" value="Quản lý tuyển dụng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="d-flex justify-content-between align-items-center mb-3">
  <h1 class="h3 mb-0">Quản lý tuyển dụng</h1>
  <a class="btn btn-success" href="${ctx}/admin/jobs?action=new">Thêm mới</a>
</div>
<div class="card"><div class="table-responsive">
  <table class="table table-hover align-middle mb-0">
    <thead class="table-light"><tr><th>Mã tin</th><th>Vị trí</th><th>Mô tả công việc</th><th>Yêu cầu</th><th class="text-end">Mức lương</th><th class="text-end">Số lượng</th><th>Hạn nộp</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="j" items="${jobs}">
      <tr>
        <td class="text-nowrap">${j.code}</td>
        <td class="fw-medium"><c:out value="${j.position}"/></td>
        <td class="small text-body-secondary"><c:out value="${j.shortDescription}"/></td>
        <td class="small text-body-secondary"><c:out value="${j.shortRequirements}"/></td>
        <td class="text-end text-nowrap"><fmt:formatNumber value="${j.salary}" pattern="#,##0"/>đ</td>
        <td class="text-end">${j.quantity}</td>
        <td class="text-nowrap"><fmt:formatDate value="${j.deadline}" pattern="dd/MM/yyyy"/></td>
        <td class="text-end text-nowrap">
          <a class="btn btn-outline-primary btn-sm" href="${ctx}/admin/jobs?action=edit&id=${j.id}">Sửa</a>
          <a class="btn btn-outline-danger btn-sm" href="${ctx}/admin/jobs?action=confirmDelete&id=${j.id}">Xóa</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div></div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
