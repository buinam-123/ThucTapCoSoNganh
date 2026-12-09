<c:set var="pageTitle" value="Đăng ký"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-md-8 col-lg-6 col-xl-5">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h4 mb-3">Đăng ký tài khoản</h1>
        <c:if test="${duplicate}"><div class="alert alert-warning small">Bạn đã có tài khoản? <a class="alert-link" href="${ctx}/login">Đăng nhập</a> hoặc <a class="alert-link" href="${ctx}/forgot-password">quên mật khẩu</a>.</div></c:if>
        <form method="post" action="${ctx}/register">
          <div class="mb-3">
            <label class="form-label" for="fullName">Họ và tên</label>
            <input class="form-control" id="fullName" name="fullName" value="<c:out value='${param.fullName}'/>" required>
          </div>
          <div class="mb-3">
            <label class="form-label" for="email">Email</label>
            <input class="form-control" id="email" type="email" name="email" value="<c:out value='${param.email}'/>" required>
          </div>
          <div class="mb-3">
            <label class="form-label" for="phone">Số điện thoại</label>
            <input class="form-control" id="phone" name="phone" value="<c:out value='${param.phone}'/>" required>
          </div>
          <div class="mb-3">
            <label class="form-label" for="password">Mật khẩu</label>
            <input class="form-control" id="password" type="password" name="password" aria-describedby="pwHelp" required>
            <div class="form-text" id="pwHelp">Ít nhất 6 ký tự.</div>
          </div>
          <div class="mb-4">
            <label class="form-label" for="confirm">Nhập lại mật khẩu</label>
            <input class="form-control" id="confirm" type="password" name="confirm" required>
          </div>
          <div class="d-flex gap-2">
            <button class="btn btn-success">Đăng ký</button>
            <a class="btn btn-outline-secondary" href="${ctx}/home">Hủy bỏ</a>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
