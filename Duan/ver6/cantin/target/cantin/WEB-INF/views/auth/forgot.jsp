<c:set var="pageTitle" value="Quên mật khẩu"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-md-8 col-lg-5 col-xl-4">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h4 mb-3">Quên mật khẩu</h1>
        <c:if test="${notFound}"><div class="alert alert-warning small">Bạn chưa có tài khoản? <a class="alert-link" href="${ctx}/register">Đăng ký ngay</a>.</div></c:if>
        <p class="text-body-secondary small">Nhập email hoặc số điện thoại đã đăng ký, chúng tôi sẽ gửi mã xác nhận (OTP) để đặt lại mật khẩu.</p>
        <form method="post" action="${ctx}/forgot-password">
          <div class="mb-4">
            <label class="form-label" for="identity">Email hoặc số điện thoại</label>
            <input class="form-control" id="identity" name="identity" value="<c:out value='${param.identity}'/>" required autofocus>
          </div>
          <div class="d-flex flex-wrap gap-2">
            <button class="btn btn-success">Gửi mã xác nhận</button>
            <a class="btn btn-outline-secondary" href="${ctx}/login">Quay lại đăng nhập</a>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
