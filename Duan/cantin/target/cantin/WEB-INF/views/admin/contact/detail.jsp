<c:set var="pageTitle" value="Chi tiết liên hệ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="card wide">
  <h2>Liên hệ ${c.code}</h2>
  <dl class="kv">
    <dt>Họ và tên</dt><dd><c:out value="${c.fullName}"/></dd>
    <dt>Email</dt><dd><c:out value="${c.email}"/></dd>
    <dt>Số điện thoại</dt><dd><c:out value="${c.phone}"/></dd>
    <dt>Chủ đề</dt><dd><c:out value="${c.subject}"/></dd>
    <dt>Nội dung</dt><dd class="pre"><c:out value="${c.message}"/></dd>
    <dt>Thời điểm gửi</dt><dd><fmt:formatDate value="${c.createdAt}" pattern="dd/MM/yyyy HH:mm"/></dd>
    <dt>Trạng thái</dt><dd>${c.status}</dd>
    <c:if test="${not empty c.reply}">
      <dt>Phản hồi trước đó</dt><dd class="pre"><c:out value="${c.reply}"/><br><span class="muted">bởi <c:out value="${c.repliedByName}"/> lúc <fmt:formatDate value="${c.repliedAt}" pattern="dd/MM/yyyy HH:mm"/></span></dd>
    </c:if>
  </dl>
  <form method="post" action="${ctx}/admin/contacts">
    <input type="hidden" name="action" value="reply"><input type="hidden" name="id" value="${c.id}">
    <label>Nội dung phản hồi (gửi tới email người gửi)<textarea name="reply"><c:out value="${not empty draft ? draft : param.reply}"/></textarea></label>
    <div class="actions"><button class="btn">Gửi phản hồi</button><a class="btn secondary" href="${ctx}/admin/contacts">Hủy bỏ</a>
      <a class="btn danger" href="${ctx}/admin/contacts?action=confirmDelete&id=${c.id}">Xóa</a></div>
  </form>
  <p><a href="${ctx}/admin/contacts">&larr; Quay lại danh sách</a></p>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
