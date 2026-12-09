<c:set var="pageTitle" value="Xác nhận đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h2>Xác nhận đơn hàng</h2>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Món</th><th class="num">Đơn giá</th><th class="num">Số lượng</th><th class="num">Thành tiền</th></tr>
  <c:forEach var="i" items="${items}">
    <tr><td><c:out value="${i.dish.name}"/></td>
      <td class="num"><fmt:formatNumber value="${i.dish.price}" pattern="#,##0"/>đ</td>
      <td class="num">${i.quantity}</td>
      <td class="num"><fmt:formatNumber value="${i.subtotal}" pattern="#,##0"/>đ</td></tr>
  </c:forEach>
</table></div>
<form method="post" action="${ctx}/account/checkout" class="card wide">
  <h3>Hình thức nhận món</h3>
  <label class="row"><input type="radio" name="receiveType" value="Tại quầy" ${param.receiveType != 'Giao tận nơi' ? 'checked' : ''}> Nhận tại quầy (miễn phí)</label>
  <label class="row"><input type="radio" name="receiveType" value="Giao tận nơi" ${param.receiveType == 'Giao tận nơi' ? 'checked' : ''}> Giao tận nơi (phí vận chuyển <fmt:formatNumber value="${deliveryFee}" pattern="#,##0"/>đ)</label>
  <div id="deliveryBox" style="margin-top:10px">
    <div class="row2">
      <label>Tên người nhận<input name="receiverName" value="<c:out value='${empty param.receiverName ? sessionScope.user.fullName : param.receiverName}'/>"></label>
      <label>Số điện thoại<input name="receiverPhone" value="<c:out value='${empty param.receiverPhone ? sessionScope.user.phone : param.receiverPhone}'/>"></label>
    </div>
    <label>Địa chỉ giao hàng<input name="address" value="<c:out value='${empty param.address ? sessionScope.user.address : param.address}'/>"></label>
  </div>
  <h3>Phương thức thanh toán</h3>
  <label class="row"><input type="radio" name="paymentMethod" value="Tiền mặt" ${empty param.paymentMethod || param.paymentMethod == 'Tiền mặt' ? 'checked' : ''}> Tiền mặt</label>
  <label class="row"><input type="radio" name="paymentMethod" value="Chuyển khoản" ${param.paymentMethod == 'Chuyển khoản' ? 'checked' : ''}> Chuyển khoản</label>
  <label class="row"><input type="radio" name="paymentMethod" value="Ví điện tử" ${param.paymentMethod == 'Ví điện tử' ? 'checked' : ''}> Ví điện tử</label>
  <hr style="border:0;border-top:1px solid var(--line);margin:14px 0">
  <div>Tạm tính: <fmt:formatNumber value="${subtotal}" pattern="#,##0"/>đ</div>
  <div>Phí vận chuyển: <span id="feeText">0</span>đ</div>
  <div>Tổng thanh toán: <span class="price" id="totalText"><fmt:formatNumber value="${subtotal}" pattern="#,##0"/></span><span class="price">đ</span></div>
  <div class="actions"><button class="btn">Xác nhận đặt hàng</button><a class="btn secondary" href="${ctx}/account/cart">Hủy</a></div>
</form>
<script>
(function () {
  var sub = ${subtotal}, fee = ${deliveryFee};
  function fmt(n) { return n.toString().replace(/\B(?=(\d{3})+(?!\d))/g, "."); }
  function sync() {
    var del = document.querySelector('input[name=receiveType]:checked');
    del = del && del.value === 'Giao tận nơi';
    document.getElementById('deliveryBox').style.display = del ? '' : 'none';
    document.getElementById('feeText').textContent = fmt(del ? fee : 0);
    document.getElementById('totalText').textContent = fmt(sub + (del ? fee : 0));
  }
  document.querySelectorAll('input[name=receiveType]').forEach(function (r) { r.addEventListener('change', sync); });
  sync();
})();
</script>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
