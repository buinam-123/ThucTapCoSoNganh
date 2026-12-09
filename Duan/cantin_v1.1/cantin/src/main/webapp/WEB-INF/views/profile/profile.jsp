<c:set var="pageTitle" value="Thông tin cá nhân"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Thông tin cá nhân</h2>
  <form method="post" action="${ctx}/account/profile">
    <label>Họ và tên<input name="fullName" value="<c:out value='${u.fullName}'/>" required></label>
    <label>Số điện thoại<input name="phone" value="<c:out value='${u.phone}'/>" required></label>
    <label>Email<input type="email" name="email" value="<c:out value='${u.email}'/>" required></label>
    <label>Địa chỉ<input name="address" value="<c:out value='${u.address}'/>"></label>
    <div class="actions"><button class="btn">Cập nhật</button><a class="btn secondary" href="${ctx}/account/profile">Hủy bỏ</a></div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
