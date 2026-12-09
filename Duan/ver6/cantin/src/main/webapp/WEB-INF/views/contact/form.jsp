<c:set var="pageTitle" value="Liên hệ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-lg-8">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h3">Liên hệ với căn tin</h1>
        <p class="text-body-secondary mb-4">Góp ý, thắc mắc về đơn hàng hay đề xuất món mới, hãy để lại lời nhắn cho chúng tôi.</p>
        <form method="post" action="${ctx}/contact" class="row g-3">
          <div class="col-md-6">
            <label class="form-label" for="c-name">Họ và tên</label>
            <input class="form-control" id="c-name" name="fullName" value="<c:out value='${empty param.fullName ? sessionScope.user.fullName : param.fullName}'/>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label" for="c-mail">Email</label>
            <input class="form-control" id="c-mail" name="email" value="<c:out value='${empty param.email ? sessionScope.user.email : param.email}'/>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label" for="c-phone">Số điện thoại <span class="text-body-secondary">(không bắt buộc)</span></label>
            <input class="form-control" id="c-phone" name="phone" value="<c:out value='${empty param.phone ? sessionScope.user.phone : param.phone}'/>">
          </div>
          <div class="col-md-6">
            <label class="form-label" for="c-subject">Chủ đề</label>
            <input class="form-control" id="c-subject" name="subject" value="<c:out value='${param.subject}'/>" required>
          </div>
          <div class="col-12">
            <label class="form-label" for="c-msg">Nội dung <span class="text-body-secondary">(tối đa 1000 ký tự)</span></label>
            <textarea class="form-control" id="c-msg" name="message" rows="6" maxlength="1000" required><c:out value="${param.message}"/></textarea>
          </div>
          <div class="col-12 d-flex gap-2">
            <button class="btn btn-success">Gửi liên hệ</button>
            <a class="btn btn-outline-secondary" href="${ctx}/home" onclick="if(history.length>1){history.back();return false;}">Hủy bỏ</a>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
