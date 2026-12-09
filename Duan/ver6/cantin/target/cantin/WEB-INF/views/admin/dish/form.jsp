<c:set var="pageTitle" value="${d.id == 0 ? 'Thêm món ăn' : 'Sửa món ăn'}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="row justify-content-center">
  <div class="col-lg-9 col-xl-8">
    <div class="card"><div class="card-body p-4">
      <h1 class="h4 mb-4">${d.id == 0 ? 'Thêm món ăn' : 'Sửa món ăn'}</h1>
      <form method="post" action="${ctx}/admin/dishes" enctype="multipart/form-data" class="row g-3">
        <input type="hidden" name="action" value="${d.id == 0 ? 'create' : 'update'}">
        <input type="hidden" name="id" value="${d.id}">
        <div class="col-12">
          <label class="form-label" for="name">Tên món</label>
          <input class="form-control" id="name" name="name" value="<c:out value='${d.name}'/>" required>
        </div>
        <div class="col-md-6">
          <label class="form-label" for="categoryId">Loại món</label>
          <select class="form-select" id="categoryId" name="categoryId"><option value="">-- Chọn --</option>
            <c:forEach var="c" items="${categories}"><option value="${c.id}" ${c.id == d.categoryId ? 'selected' : ''}><c:out value="${c.name}"/></option></c:forEach>
          </select>
        </div>
        <div class="col-md-6">
          <label class="form-label" for="price">Giá bán (đ)</label>
          <input class="form-control" id="price" name="price" value="<c:out value='${empty param.price ? d.price : param.price}'/>" required>
        </div>
        <div class="col-md-6">
          <label class="form-label" for="stock">Số lượng tồn kho</label>
          <input class="form-control" id="stock" name="stock" value="<c:out value='${empty param.stock ? d.stock : param.stock}'/>" required>
        </div>
        <div class="col-md-6 d-flex align-items-end">
          <div class="form-check form-switch mb-2">
            <input class="form-check-input" type="checkbox" role="switch" id="selling" name="selling" value="1" ${d.selling ? 'checked' : ''}>
            <label class="form-check-label" for="selling">Đang bán</label>
          </div>
        </div>
        <div class="col-12">
          <label class="form-label" for="description">Mô tả</label>
          <textarea class="form-control" id="description" name="description" rows="4"><c:out value="${d.description}"/></textarea>
        </div>
        <div class="col-12">
          <label class="form-label" for="image">Hình ảnh <span class="text-body-secondary">(jpg, png, gif, webp - tối đa 5MB)</span></label>
          <c:if test="${not empty d.image}">
            <div class="d-flex align-items-center gap-3 mb-2">
              <img class="rounded object-fit-cover" width="90" height="68" src="${fn:startsWith(d.image, 'http') ? '' : uploads}${d.image}" referrerpolicy="no-referrer" alt="">
              <span class="small text-body-secondary">Để trống nếu giữ ảnh hiện tại</span>
            </div>
          </c:if>
          <input class="form-control" id="image" type="file" name="image" accept="image/*">
        </div>
        <div class="col-12 d-flex gap-2">
          <button class="btn btn-success">${d.id == 0 ? 'Tạo' : 'Cập nhật'}</button>
          <a class="btn btn-outline-secondary" href="${ctx}/admin/dishes">Hủy bỏ</a>
        </div>
      </form>
    </div></div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
