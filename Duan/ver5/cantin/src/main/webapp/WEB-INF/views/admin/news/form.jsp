<c:set var="pageTitle" value="${n.id == 0 ? 'Đăng tin tức' : 'Sửa tin tức'}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="card wide">
  <h2>${n.id == 0 ? 'Đăng tin tức' : 'Sửa tin tức'}</h2>
  <form method="post" action="${ctx}/admin/news" enctype="multipart/form-data">
    <input type="hidden" name="action" value="${n.id == 0 ? 'create' : 'update'}"><input type="hidden" name="id" value="${n.id}">
    <label>Tiêu đề<input name="title" value="<c:out value='${n.title}'/>" required></label>
    <label>Nội dung<textarea name="content" style="min-height:200px"><c:out value="${n.content}"/></textarea></label>
    <label>Hình ảnh (jpg, png, gif, webp - tối đa 5MB)
      <c:if test="${not empty n.image}"><br><img style="width:90px;height:68px;object-fit:cover;border-radius:4px" src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""><br><span class="muted">Để trống nếu giữ ảnh hiện tại</span></c:if>
      <input type="file" name="image" accept="image/*"></label>
    <div class="actions"><button class="btn">${n.id == 0 ? 'Đăng' : 'Cập nhật'}</button><a class="btn secondary" href="${ctx}/admin/news">Hủy bỏ</a></div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
