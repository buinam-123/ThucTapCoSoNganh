<c:set var="pageTitle" value="Quản lý món ăn"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="d-flex justify-content-between align-items-center mb-3">
  <h1 class="h3 mb-0">Quản lý món ăn</h1>
  <a class="btn btn-success" href="${ctx}/admin/dishes?action=new">Thêm mới</a>
</div>
<div class="card"><div class="table-responsive">
  <table class="table table-hover align-middle mb-0">
    <thead class="table-light"><tr><th>Mã món</th><th>Hình ảnh</th><th>Tên món</th><th>Loại</th><th class="text-end">Giá bán</th><th>Mô tả</th><th>Trạng thái bán</th><th class="text-end">Tồn kho</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="d" items="${dishes}">
      <tr>
        <td class="text-nowrap">${d.code}</td>
        <td><c:if test="${not empty d.image}"><img class="rounded object-fit-cover" width="56" height="42" src="${fn:startsWith(d.image, 'http') ? '' : uploads}${d.image}" referrerpolicy="no-referrer" alt=""></c:if></td>
        <td class="fw-medium"><c:out value="${d.name}"/></td>
        <td><c:out value="${d.categoryName}"/></td>
        <td class="text-end text-nowrap"><fmt:formatNumber value="${d.price}" pattern="#,##0"/>đ</td>
        <td class="small text-body-secondary"><c:out value="${d.shortDescription}"/></td>
        <td><span class="badge text-bg-${d.selling ? 'success' : 'secondary'}">${d.selling ? 'Đang bán' : 'Ngừng bán'}</span></td>
        <td class="text-end">${d.stock}</td>
        <td class="text-end text-nowrap">
          <a class="btn btn-outline-primary btn-sm" href="${ctx}/admin/dishes?action=edit&id=${d.id}">Sửa</a>
          <a class="btn btn-outline-danger btn-sm" href="${ctx}/admin/dishes?action=confirmDelete&id=${d.id}">Xóa</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div></div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
