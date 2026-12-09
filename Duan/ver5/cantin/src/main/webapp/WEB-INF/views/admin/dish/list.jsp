<c:set var="pageTitle" value="Quản lý món ăn"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="toolbar"><h2 style="margin:0;flex:1">Quản lý món ăn</h2><a class="btn" href="${ctx}/admin/dishes?action=new">Thêm mới</a></div>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Mã món</th><th>Hình ảnh</th><th>Tên món</th><th>Loại</th><th class="num">Giá bán</th><th>Mô tả</th><th>Trạng thái bán</th><th class="num">Tồn kho</th><th></th></tr>
  <c:forEach var="d" items="${dishes}">
    <tr>
      <td>${d.code}</td>
      <td><c:if test="${not empty d.image}"><img class="sm" src="${fn:startsWith(d.image, 'http') ? '' : uploads}${d.image}" referrerpolicy="no-referrer" alt=""></c:if></td>
      <td><c:out value="${d.name}"/></td>
      <td><c:out value="${d.categoryName}"/></td>
      <td class="num"><fmt:formatNumber value="${d.price}" pattern="#,##0"/>đ</td>
      <td><c:out value="${d.shortDescription}"/></td>
      <td><span class="badge ${d.selling ? 'ok' : 'off'}">${d.selling ? 'Đang bán' : 'Ngừng bán'}</span></td>
      <td class="num">${d.stock}</td>
      <td><div class="actions" style="margin:0"><a class="btn sm" href="${ctx}/admin/dishes?action=edit&id=${d.id}">Sửa</a><a class="btn danger sm" href="${ctx}/admin/dishes?action=confirmDelete&id=${d.id}">Xóa</a></div></td>
    </tr>
  </c:forEach>
</table></div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
