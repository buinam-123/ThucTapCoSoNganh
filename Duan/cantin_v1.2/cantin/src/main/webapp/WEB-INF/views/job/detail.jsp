<c:set var="pageTitle" value="${j.position}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card wide">
  <h1><c:out value="${j.position}"/></h1>
  <dl class="kv">
    <dt>Mức lương</dt><dd><fmt:formatNumber value="${j.salary}" pattern="#,##0"/>đ/tháng</dd>
    <dt>Số lượng cần tuyển</dt><dd>${j.quantity}</dd>
    <dt>Hạn nộp hồ sơ</dt><dd><fmt:formatDate value="${j.deadline}" pattern="dd/MM/yyyy"/> <c:if test="${j.expired}"><span class="badge off">Hết hạn</span></c:if></dd>
    <dt>Mô tả công việc</dt><dd class="pre"><c:out value="${j.description}"/></dd>
    <dt>Yêu cầu ứng viên</dt><dd class="pre"><c:out value="${j.requirements}"/></dd>
    <dt>Thông tin liên hệ</dt><dd class="pre"><c:out value="${j.contact}"/></dd>
  </dl>
  <div class="actions"><a class="btn secondary" href="${ctx}/jobs">Quay lại</a></div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
