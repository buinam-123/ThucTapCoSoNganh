<c:set var="pageTitle" value="Chi tiết liên hệ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="row justify-content-center">
  <div class="col-lg-9 col-xl-8">
    <div class="card"><div class="card-body p-4">
      <h1 class="h4 mb-4">Liên hệ ${c.code}</h1>
      <dl class="row">
        <dt class="col-sm-4 fw-normal text-body-secondary">Họ và tên</dt><dd class="col-sm-8"><c:out value="${c.fullName}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Email</dt><dd class="col-sm-8"><c:out value="${c.email}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Số điện thoại</dt><dd class="col-sm-8"><c:out value="${c.phone}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Chủ đề</dt><dd class="col-sm-8"><c:out value="${c.subject}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Nội dung</dt><dd class="col-sm-8" style="white-space:pre-line"><c:out value="${c.message}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Thời điểm gửi</dt><dd class="col-sm-8"><fmt:formatDate value="${c.createdAt}" pattern="dd/MM/yyyy HH:mm"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Trạng thái</dt><dd class="col-sm-8">${c.status}</dd>
        <c:if test="${not empty c.reply}">
          <dt class="col-sm-4 fw-normal text-body-secondary">Phản hồi trước đó</dt>
          <dd class="col-sm-8"><div style="white-space:pre-line"><c:out value="${c.reply}"/></div><div class="small text-body-secondary mt-1">bởi <c:out value="${c.repliedByName}"/> lúc <fmt:formatDate value="${c.repliedAt}" pattern="dd/MM/yyyy HH:mm"/></div></dd>
        </c:if>
      </dl>
      <hr>
      <form method="post" action="${ctx}/admin/contacts">
        <input type="hidden" name="action" value="reply"><input type="hidden" name="id" value="${c.id}">
        <div class="mb-3">
          <label class="form-label" for="reply">Nội dung phản hồi <span class="text-body-secondary">(gửi tới email người gửi)</span></label>
          <textarea class="form-control" id="reply" name="reply" rows="5"><c:out value="${not empty draft ? draft : param.reply}"/></textarea>
        </div>
        <div class="d-flex flex-wrap gap-2">
          <button class="btn btn-success">Gửi phản hồi</button>
          <a class="btn btn-outline-secondary" href="${ctx}/admin/contacts">Hủy bỏ</a>
          <a class="btn btn-outline-danger ms-auto" href="${ctx}/admin/contacts?action=confirmDelete&id=${c.id}">Xóa</a>
        </div>
      </form>
    </div></div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
