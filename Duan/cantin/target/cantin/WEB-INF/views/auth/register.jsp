<c:set var="pageTitle" value="Đăng ký"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Đăng ký tài khoản</h2>
  <c:if test="${duplicate}"><p class="muted">Bạn đã có tài khoản? <a href="${ctx}/login">Đăng nhập</a> hoặc <a href="${ctx}/forgot-password">Quên mật khẩu</a>.</p></c:if>
  <form method="post" action="${ctx}/register">
    <label>Họ và tên<input name="fullName" value="<c:out value='${param.fullName}'/>" required></label>
    <label>Email<input type="email" name="email" value="<c:out value='${param.email}'/>" required></label>
    <label>Số điện thoại<input name="phone" value="<c:out value='${param.phone}'/>" required></label>
    <label>Mật khẩu (ít nhất 6 ký tự)<input type="password" name="password" required></label>
    <label>Nhập lại mật khẩu<input type="password" name="confirm" required></label>
    <div class="actions"><button class="btn">Đăng ký</button><a class="btn secondary" href="${ctx}/home">Hủy bỏ</a></div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
