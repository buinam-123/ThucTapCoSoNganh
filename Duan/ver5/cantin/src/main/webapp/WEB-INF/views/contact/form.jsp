<c:set var="pageTitle" value="Liên hệ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card wide">
  <h2>Liên hệ với căn tin</h2>
  <form method="post" action="${ctx}/contact">
    <div class="row2">
      <label>Họ và tên<input name="fullName" value="<c:out value='${empty param.fullName ? sessionScope.user.fullName : param.fullName}'/>" required></label>
      <label>Email<input name="email" value="<c:out value='${empty param.email ? sessionScope.user.email : param.email}'/>" required></label>
      <label>Số điện thoại (không bắt buộc)<input name="phone" value="<c:out value='${empty param.phone ? sessionScope.user.phone : param.phone}'/>"></label>
      <label>Chủ đề<input name="subject" value="<c:out value='${param.subject}'/>" required></label>
    </div>
    <label>Nội dung (tối đa 1000 ký tự)<textarea name="message" maxlength="1000" required><c:out value="${param.message}"/></textarea></label>
    <div class="actions"><button class="btn">Gửi liên hệ</button><a class="btn secondary" href="${ctx}/home" onclick="if(history.length>1){history.back();return false;}">Hủy bỏ</a></div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
