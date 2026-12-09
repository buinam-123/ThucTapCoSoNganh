<c:set var="pageTitle" value="Xác nhận đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1 class="h3 mb-3">Xác nhận đơn hàng</h1>
<form method="post" action="${ctx}/account/checkout">
  <div class="row g-4">
    <div class="col-lg-7">
      <div class="card mb-4">
        <div class="card-body">
          <h2 class="h5 mb-3">Hình thức nhận món</h2>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="receiveType" id="rt-counter" value="Tại quầy" ${param.receiveType != 'Giao tận nơi' ? 'checked' : ''}>
            <label class="form-check-label" for="rt-counter">Nhận tại quầy (miễn phí)</label>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="receiveType" id="rt-delivery" value="Giao tận nơi" ${param.receiveType == 'Giao tận nơi' ? 'checked' : ''}>
            <label class="form-check-label" for="rt-delivery">Giao tận nơi (phí vận chuyển <fmt:formatNumber value="${deliveryFee}" pattern="#,##0"/>đ)</label>
          </div>
          <div id="deliveryBox" class="row g-3 mt-1">
            <div class="col-md-6">
              <label class="form-label" for="receiverName">Tên người nhận</label>
              <input class="form-control" id="receiverName" name="receiverName" value="<c:out value='${empty param.receiverName ? sessionScope.user.fullName : param.receiverName}'/>">
            </div>
            <div class="col-md-6">
              <label class="form-label" for="receiverPhone">Số điện thoại</label>
              <input class="form-control" id="receiverPhone" name="receiverPhone" value="<c:out value='${empty param.receiverPhone ? sessionScope.user.phone : param.receiverPhone}'/>">
            </div>
            <div class="col-12">
              <label class="form-label" for="address">Địa chỉ giao hàng</label>
              <input class="form-control" id="address" name="address" value="<c:out value='${empty param.address ? sessionScope.user.address : param.address}'/>">
            </div>
          </div>
        </div>
      </div>
      <div class="card">
        <div class="card-body">
          <h2 class="h5 mb-3">Phương thức thanh toán</h2>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="paymentMethod" id="pm-cash" value="Tiền mặt" ${empty param.paymentMethod || param.paymentMethod == 'Tiền mặt' ? 'checked' : ''}>
            <label class="form-check-label" for="pm-cash">Tiền mặt</label>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="paymentMethod" id="pm-bank" value="Chuyển khoản" ${param.paymentMethod == 'Chuyển khoản' ? 'checked' : ''}>
            <label class="form-check-label" for="pm-bank">Chuyển khoản</label>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="paymentMethod" id="pm-wallet" value="Ví điện tử" ${param.paymentMethod == 'Ví điện tử' ? 'checked' : ''}>
            <label class="form-check-label" for="pm-wallet">Ví điện tử</label>
          </div>
        </div>
      </div>
    </div>
    <div class="col-lg-5">
      <div class="card">
        <div class="card-body">
          <h2 class="h5 mb-3">Đơn hàng của bạn</h2>
          <ul class="list-group list-group-flush mb-3">
            <c:forEach var="i" items="${items}">
              <li class="list-group-item px-0 d-flex justify-content-between gap-3">
                <span><c:out value="${i.dish.name}"/> <span class="text-body-secondary">x ${i.quantity}</span></span>
                <span class="text-nowrap"><fmt:formatNumber value="${i.subtotal}" pattern="#,##0"/>đ</span>
              </li>
            </c:forEach>
          </ul>
          <div class="d-flex justify-content-between text-body-secondary mb-1"><span>Tạm tính</span><span><fmt:formatNumber value="${subtotal}" pattern="#,##0"/>đ</span></div>
          <div class="d-flex justify-content-between text-body-secondary mb-3"><span>Phí vận chuyển</span><span><span id="feeText">0</span>đ</span></div>
          <div class="d-flex justify-content-between align-items-baseline border-top pt-3 mb-3">
            <span>Tổng thanh toán</span>
            <span class="fs-4 fw-semibold"><span id="totalText"><fmt:formatNumber value="${subtotal}" pattern="#,##0"/></span>đ</span>
          </div>
          <div class="d-grid gap-2">
            <button class="btn btn-success">Xác nhận đặt hàng</button>
            <a class="btn btn-outline-secondary" href="${ctx}/account/cart">Hủy</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</form>
<script>
(function () {
  var sub = ${subtotal}, fee = ${deliveryFee};
  function fmt(n) { return n.toString().replace(/\B(?=(\d{3})+(?!\d))/g, "."); }
  function sync() {
    var del = document.querySelector('input[name=receiveType]:checked');
    del = del && del.value === 'Giao tận nơi';
    document.getElementById('deliveryBox').classList.toggle('d-none', !del);
    document.getElementById('feeText').textContent = fmt(del ? fee : 0);
    document.getElementById('totalText').textContent = fmt(sub + (del ? fee : 0));
  }
  document.querySelectorAll('input[name=receiveType]').forEach(function (r) { r.addEventListener('change', sync); });
  sync();
})();
</script>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
