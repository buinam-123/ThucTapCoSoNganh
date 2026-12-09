<c:set var="pageTitle" value="${j.position}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-lg-9 col-xl-8">
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a class="link-success" href="${ctx}/jobs">Tuyển dụng</a></li>
        <li class="breadcrumb-item active" aria-current="page">Chi tiết</li>
      </ol>
    </nav>
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h3 mb-4"><c:out value="${j.position}"/></h1>
        <dl class="row mb-0">
          <dt class="col-sm-4 fw-normal text-body-secondary">Mức lương</dt>
          <dd class="col-sm-8"><fmt:formatNumber value="${j.salary}" pattern="#,##0"/>đ/tháng</dd>
          <dt class="col-sm-4 fw-normal text-body-secondary">Số lượng cần tuyển</dt>
          <dd class="col-sm-8">${j.quantity}</dd>
          <dt class="col-sm-4 fw-normal text-body-secondary">Hạn nộp hồ sơ</dt>
          <dd class="col-sm-8"><fmt:formatDate value="${j.deadline}" pattern="dd/MM/yyyy"/> <c:if test="${j.expired}"><span class="badge text-bg-secondary">Hết hạn</span></c:if></dd>
          <dt class="col-sm-4 fw-normal text-body-secondary">Mô tả công việc</dt>
          <dd class="col-sm-8" style="white-space:pre-line"><c:out value="${j.description}"/></dd>
          <dt class="col-sm-4 fw-normal text-body-secondary">Yêu cầu ứng viên</dt>
          <dd class="col-sm-8" style="white-space:pre-line"><c:out value="${j.requirements}"/></dd>
          <dt class="col-sm-4 fw-normal text-body-secondary">Thông tin liên hệ</dt>
          <dd class="col-sm-8 mb-0" style="white-space:pre-line"><c:out value="${j.contact}"/></dd>
        </dl>
      </div>
    </div>
    <a class="btn btn-outline-secondary mt-3" href="${ctx}/jobs">Quay lại</a>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
