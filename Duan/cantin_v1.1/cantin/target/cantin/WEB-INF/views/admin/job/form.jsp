<c:set var="pageTitle" value="${j.id == 0 ? 'Thêm tin tuyển dụng' : 'Sửa tin tuyển dụng'}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="card wide">
  <h2>${j.id == 0 ? 'Thêm tin tuyển dụng' : 'Sửa tin tuyển dụng'}</h2>
  <form method="post" action="${ctx}/admin/jobs">
    <input type="hidden" name="action" value="${j.id == 0 ? 'create' : 'update'}"><input type="hidden" name="id" value="${j.id}">
    <label>Vị trí tuyển dụng<input name="position" value="<c:out value='${j.position}'/>" required></label>
    <label>Mô tả công việc<textarea name="description"><c:out value="${j.description}"/></textarea></label>
    <label>Yêu cầu ứng viên<textarea name="requirements"><c:out value="${j.requirements}"/></textarea></label>
    <div class="row2">
      <label>Mức lương (đ/tháng)<input name="salary" value="<c:out value='${empty param.salary ? (j.id == 0 ? "" : j.salary) : param.salary}'/>" required></label>
      <label>Số lượng cần tuyển<input name="quantity" value="<c:out value='${empty param.quantity ? (j.id == 0 ? "" : j.quantity) : param.quantity}'/>" required></label>
      <label>Hạn nộp hồ sơ<input type="date" name="deadline" value="<c:out value='${empty param.deadline ? j.deadline : param.deadline}'/>" required></label>
    </div>
    <label>Thông tin liên hệ<textarea name="contact" style="min-height:70px"><c:out value="${j.contact}"/></textarea></label>
    <div class="actions"><button class="btn">${j.id == 0 ? 'Tạo' : 'Cập nhật'}</button><a class="btn secondary" href="${ctx}/admin/jobs">Hủy bỏ</a></div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
