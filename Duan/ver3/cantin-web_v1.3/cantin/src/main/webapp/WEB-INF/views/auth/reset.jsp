<c:set var="pageTitle" value="Đặt lại mật khẩu"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Đặt lại mật khẩu</h2>
  <p class="muted">Mã OTP có hiệu lực 5 phút và chỉ dùng được một lần.</p>
  <form method="post" action="${ctx}/reset-password">
    <label>Mã OTP<input name="otp" inputmode="numeric" maxlength="6" required autofocus></label>
    <label>Mật khẩu mới (ít nhất 6 ký tự)<input type="password" name="password" required></label>
    <label>Nhập lại mật khẩu mới<input type="password" name="confirm" required></label>
    <button class="btn">Xác nhận</button>
  </form>
  <form method="post" action="${ctx}/reset-password" style="margin-top:12px">
    <input type="hidden" name="action" value="resend">
    <button class="btn secondary" <c:if test="${resendLeft <= 0}">disabled</c:if>>Gửi lại mã (còn ${resendLeft} lần)</button>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
