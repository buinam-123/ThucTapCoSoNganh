<c:set var="pageTitle" value="Quên mật khẩu"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Quên mật khẩu</h2>
  <c:if test="${notFound}"><p class="muted">Bạn chưa có tài khoản? <a href="${ctx}/register">Đăng ký ngay</a>.</p></c:if>
  <p class="muted">Nhập email hoặc số điện thoại đã đăng ký, chúng tôi sẽ gửi mã xác nhận (OTP) để đặt lại mật khẩu.</p>
  <form method="post" action="${ctx}/forgot-password">
    <label>Email hoặc số điện thoại<input name="identity" value="<c:out value='${param.identity}'/>" required autofocus></label>
    <div class="actions"><button class="btn">Gửi mã xác nhận</button><a class="btn secondary" href="${ctx}/login">Quay lại đăng nhập</a></div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
