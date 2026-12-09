<c:set var="pageTitle" value="${d.id == 0 ? 'Thêm món ăn' : 'Sửa món ăn'}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="card wide">
  <h2>${d.id == 0 ? 'Thêm món ăn' : 'Sửa món ăn'}</h2>
  <form method="post" action="${ctx}/admin/dishes" enctype="multipart/form-data">
    <input type="hidden" name="action" value="${d.id == 0 ? 'create' : 'update'}">
    <input type="hidden" name="id" value="${d.id}">
    <label>Tên món<input name="name" value="<c:out value='${d.name}'/>" required></label>
    <div class="row2">
      <label>Loại món
        <select name="categoryId"><option value="">-- Chọn --</option>
          <c:forEach var="c" items="${categories}"><option value="${c.id}" ${c.id == d.categoryId ? 'selected' : ''}><c:out value="${c.name}"/></option></c:forEach>
        </select></label>
      <label>Giá bán (đ)<input name="price" value="<c:out value='${empty param.price ? d.price : param.price}'/>" required></label>
      <label>Số lượng tồn kho<input name="stock" value="<c:out value='${empty param.stock ? d.stock : param.stock}'/>" required></label>
      <label>Trạng thái bán<span class="row" style="font-weight:400;margin-top:8px"><input type="checkbox" name="selling" value="1" ${d.selling ? 'checked' : ''}> Đang bán</span></label>
    </div>
    <label>Mô tả<textarea name="description"><c:out value="${d.description}"/></textarea></label>
    <label>Hình ảnh (jpg, png, gif, webp - tối đa 5MB)
      <c:if test="${not empty d.image}"><br><img class="sm" style="width:90px;height:68px;object-fit:cover;border-radius:4px" src="${fn:startsWith(d.image, 'http') ? '' : uploads}${d.image}" referrerpolicy="no-referrer" alt=""><br><span class="muted">Để trống nếu giữ ảnh hiện tại</span></c:if>
      <input type="file" name="image" accept="image/*"></label>
    <div class="actions"><button class="btn">${d.id == 0 ? 'Tạo' : 'Cập nhật'}</button><a class="btn secondary" href="${ctx}/admin/dishes">Hủy bỏ</a></div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
