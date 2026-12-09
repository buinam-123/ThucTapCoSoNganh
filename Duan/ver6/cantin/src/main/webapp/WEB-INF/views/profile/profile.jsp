<c:set var="pageTitle" value="Thông tin cá nhân"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-md-8 col-lg-6">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h4 mb-4">Thông tin cá nhân</h1>
        <form method="post" action="${ctx}/account/profile" class="row g-3">
          <div class="col-12">
            <label class="form-label" for="fullName">Họ và tên</label>
            <input class="form-control" id="fullName" name="fullName" value="<c:out value='${u.fullName}'/>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label" for="phone">Số điện thoại</label>
            <input class="form-control" id="phone" name="phone" value="<c:out value='${u.phone}'/>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label" for="email">Email</label>
            <input class="form-control" id="email" type="email" name="email" value="<c:out value='${u.email}'/>" required>
          </div>
          <div class="col-12">
            <label class="form-label" for="address">Địa chỉ</label>
            <input class="form-control" id="address" name="address" value="<c:out value='${u.address}'/>">
          </div>
          <div class="col-12 d-flex gap-2">
            <button class="btn btn-success">Cập nhật</button>
            <a class="btn btn-outline-secondary" href="${ctx}/account/profile">Hủy bỏ</a>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
