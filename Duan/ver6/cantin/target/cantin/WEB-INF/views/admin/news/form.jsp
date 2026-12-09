<c:set var="pageTitle" value="${n.id == 0 ? 'Đăng tin tức' : 'Sửa tin tức'}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="row justify-content-center">
  <div class="col-lg-9 col-xl-8">
    <div class="card"><div class="card-body p-4">
      <h1 class="h4 mb-4">${n.id == 0 ? 'Đăng tin tức' : 'Sửa tin tức'}</h1>
      <form method="post" action="${ctx}/admin/news" enctype="multipart/form-data" class="row g-3">
        <input type="hidden" name="action" value="${n.id == 0 ? 'create' : 'update'}"><input type="hidden" name="id" value="${n.id}">
        <div class="col-12">
          <label class="form-label" for="title">Tiêu đề</label>
          <input class="form-control" id="title" name="title" value="<c:out value='${n.title}'/>" required>
        </div>
        <div class="col-12">
          <label class="form-label" for="content">Nội dung</label>
          <textarea class="form-control" id="content" name="content" rows="10"><c:out value="${n.content}"/></textarea>
        </div>
        <div class="col-12">
          <label class="form-label" for="image">Hình ảnh <span class="text-body-secondary">(jpg, png, gif, webp - tối đa 5MB)</span></label>
          <c:if test="${not empty n.image}">
            <div class="d-flex align-items-center gap-3 mb-2">
              <img class="rounded object-fit-cover" width="90" height="68" src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt="">
              <span class="small text-body-secondary">Để trống nếu giữ ảnh hiện tại</span>
            </div>
          </c:if>
          <input class="form-control" id="image" type="file" name="image" accept="image/*">
        </div>
        <div class="col-12 d-flex gap-2">
          <button class="btn btn-success">${n.id == 0 ? 'Đăng' : 'Cập nhật'}</button>
          <a class="btn btn-outline-secondary" href="${ctx}/admin/news">Hủy bỏ</a>
        </div>
      </form>
    </div></div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
