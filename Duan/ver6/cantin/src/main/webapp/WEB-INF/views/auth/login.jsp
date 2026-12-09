<c:set var="pageTitle" value="Đăng nhập"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-md-8 col-lg-5 col-xl-4">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h4 mb-4">Đăng nhập</h1>
        <form method="post" action="${ctx}/login">
          <input type="hidden" name="next" value="<c:out value='${param.next}'/>">
          <div class="mb-3">
            <label class="form-label" for="identity">Email hoặc số điện thoại</label>
            <input class="form-control" id="identity" name="identity" value="<c:out value='${param.identity}'/>" required autofocus>
          </div>
          <div class="mb-4">
            <label class="form-label" for="password">Mật khẩu</label>
            <input class="form-control" id="password" type="password" name="password" required>
          </div>
          <button class="btn btn-success w-100">Đăng nhập</button>
        </form>
        <p class="small text-body-secondary text-center mt-3 mb-0">
          <a class="link-success" href="${ctx}/forgot-password">Quên mật khẩu?</a> hoặc <a class="link-success" href="${ctx}/register">đăng ký tài khoản mới</a>
        </p>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
