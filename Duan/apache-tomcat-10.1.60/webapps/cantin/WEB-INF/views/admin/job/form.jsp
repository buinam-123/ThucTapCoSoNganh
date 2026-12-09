<c:set var="pageTitle" value="${j.id == 0 ? 'Thêm tin tuyển dụng' : 'Sửa tin tuyển dụng'}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="row justify-content-center">
  <div class="col-lg-9 col-xl-8">
    <div class="card"><div class="card-body p-4">
      <h1 class="h4 mb-4">${j.id == 0 ? 'Thêm tin tuyển dụng' : 'Sửa tin tuyển dụng'}</h1>
      <form method="post" action="${ctx}/admin/jobs" class="row g-3">
        <input type="hidden" name="action" value="${j.id == 0 ? 'create' : 'update'}"><input type="hidden" name="id" value="${j.id}">
        <div class="col-12">
          <label class="form-label" for="position">Vị trí tuyển dụng</label>
          <input class="form-control" id="position" name="position" value="<c:out value='${j.position}'/>" required>
        </div>
        <div class="col-12">
          <label class="form-label" for="description">Mô tả công việc</label>
          <textarea class="form-control" id="description" name="description" rows="4"><c:out value="${j.description}"/></textarea>
        </div>
        <div class="col-12">
          <label class="form-label" for="requirements">Yêu cầu ứng viên</label>
          <textarea class="form-control" id="requirements" name="requirements" rows="4"><c:out value="${j.requirements}"/></textarea>
        </div>
        <div class="col-md-4">
          <label class="form-label" for="salary">Mức lương (đ/tháng)</label>
          <input class="form-control" id="salary" name="salary" value="<c:out value='${empty param.salary ? (j.id == 0 ? "" : j.salary) : param.salary}'/>" required>
        </div>
        <div class="col-md-4">
          <label class="form-label" for="quantity">Số lượng cần tuyển</label>
          <input class="form-control" id="quantity" name="quantity" value="<c:out value='${empty param.quantity ? (j.id == 0 ? "" : j.quantity) : param.quantity}'/>" required>
        </div>
        <div class="col-md-4">
          <label class="form-label" for="deadline">Hạn nộp hồ sơ</label>
          <input class="form-control" id="deadline" type="date" name="deadline" value="<c:out value='${empty param.deadline ? j.deadline : param.deadline}'/>" required>
        </div>
        <div class="col-12">
          <label class="form-label" for="contact">Thông tin liên hệ</label>
          <textarea class="form-control" id="contact" name="contact" rows="3"><c:out value="${j.contact}"/></textarea>
        </div>
        <div class="col-12 d-flex gap-2">
          <button class="btn btn-success">${j.id == 0 ? 'Tạo' : 'Cập nhật'}</button>
          <a class="btn btn-outline-secondary" href="${ctx}/admin/jobs">Hủy bỏ</a>
        </div>
      </form>
    </div></div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
