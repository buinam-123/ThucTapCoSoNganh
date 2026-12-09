<c:set var="pageTitle" value="Thanh toán"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-md-8 col-lg-5">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h4 mb-3">Thanh toán đơn ${o.code}</h1>
        <dl class="row mb-3">
          <dt class="col-5 fw-normal text-body-secondary">Phương thức</dt><dd class="col-7">${o.paymentMethod}</dd>
          <dt class="col-5 fw-normal text-body-secondary">Số tiền</dt><dd class="col-7 fw-semibold mb-0"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</dd>
        </dl>
        <div class="alert alert-info small">Đây là cổng thanh toán giả lập dùng cho demo. Chọn kết quả giao dịch để kiểm thử.</div>
        <form method="post" action="${ctx}/account/payment" class="d-flex flex-wrap gap-2">
          <input type="hidden" name="id" value="${o.id}">
          <button class="btn btn-success" name="result" value="success">Thanh toán thành công</button>
          <button class="btn btn-outline-danger" name="result" value="fail">Giao dịch thất bại</button>
        </form>
        <p class="mt-3 mb-0"><a class="link-secondary" href="${ctx}/account/orders?id=${o.id}">Để sau, xem đơn hàng</a></p>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
