<c:set var="pageTitle" value="Đặt lại mật khẩu"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-md-8 col-lg-5 col-xl-4">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h4 mb-3">Đặt lại mật khẩu</h1>
        <p class="text-body-secondary small">Mã OTP có hiệu lực 5 phút và chỉ dùng được một lần.</p>
        <form method="post" action="${ctx}/reset-password">
          <div class="mb-3">
            <label class="form-label" for="otp">Mã OTP</label>
            <input class="form-control" id="otp" name="otp" inputmode="numeric" maxlength="6" required autofocus>
          </div>
          <div class="mb-3">
            <label class="form-label" for="password">Mật khẩu mới</label>
            <input class="form-control" id="password" type="password" name="password" aria-describedby="pwHelp" required>
            <div class="form-text" id="pwHelp">Ít nhất 6 ký tự.</div>
          </div>
          <div class="mb-4">
            <label class="form-label" for="confirm">Nhập lại mật khẩu mới</label>
            <input class="form-control" id="confirm" type="password" name="confirm" required>
          </div>
          <button class="btn btn-success w-100">Xác nhận</button>
        </form>
        <form method="post" action="${ctx}/reset-password" class="mt-3">
          <input type="hidden" name="action" value="resend">
          <button class="btn btn-outline-secondary w-100" <c:if test="${resendLeft <= 0}">disabled</c:if>>Gửi lại mã (còn ${resendLeft} lần)</button>
        </form>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
