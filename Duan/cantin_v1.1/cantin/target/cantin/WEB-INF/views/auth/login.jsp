<c:set var="pageTitle" value="Đăng nhập"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Đăng nhập</h2>
  <form method="post" action="${ctx}/login">
    <input type="hidden" name="next" value="<c:out value='${param.next}'/>">
    <label>Email hoặc số điện thoại<input name="identity" value="<c:out value='${param.identity}'/>" required autofocus></label>
    <label>Mật khẩu<input type="password" name="password" required></label>
    <button class="btn">Đăng nhập</button>
  </form>
  <p class="muted"><a href="${ctx}/forgot-password">Quên mật khẩu?</a> &middot; <a href="${ctx}/register">Đăng ký tài khoản mới</a></p>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
