<c:set var="pageTitle" value="Thanh toán"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Thanh toán đơn ${o.code}</h2>
  <p>Phương thức: <b>${o.paymentMethod}</b><br>Số tiền: <span class="price"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</span></p>
  <p class="muted">Đây là cổng thanh toán giả lập dùng cho demo. Chọn kết quả giao dịch để kiểm thử.</p>
  <form method="post" action="${ctx}/account/payment" class="actions">
    <input type="hidden" name="id" value="${o.id}">
    <button class="btn" name="result" value="success">Thanh toán thành công</button>
    <button class="btn danger" name="result" value="fail">Giao dịch thất bại</button>
  </form>
  <p><a href="${ctx}/account/orders?id=${o.id}">Để sau, xem đơn hàng</a></p>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
