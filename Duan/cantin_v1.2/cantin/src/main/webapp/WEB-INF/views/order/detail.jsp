<c:set var="pageTitle" value="Chi tiết đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h2>Đơn hàng ${o.code}</h2>
<div class="card" style="margin-bottom:14px">
  <dl class="kv">
    <dt>Ngày đặt</dt><dd><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/></dd>
    <dt>Trạng thái</dt><dd><b>${o.status}</b></dd>
    <dt>Hình thức nhận món</dt><dd>${o.receiveType}</dd>
    <dt>Người nhận</dt><dd><c:out value="${o.receiverName}"/> - <c:out value="${o.receiverPhone}"/></dd>
    <c:if test="${o.delivery}"><dt>Địa chỉ</dt><dd><c:out value="${o.address}"/></dd></c:if>
    <dt>Thanh toán</dt><dd>${o.paymentMethod} (${o.paymentStatus})</dd>
  </dl>
  <c:if test="${o.payable}"><a class="btn" href="${ctx}/account/payment?id=${o.id}">Thanh toán ngay</a></c:if>
</div>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Món</th><th class="num">Đơn giá</th><th class="num">Số lượng</th><th class="num">Thành tiền</th></tr>
  <c:forEach var="i" items="${o.items}">
    <tr><td><c:out value="${i.dishName}"/></td><td class="num"><fmt:formatNumber value="${i.unitPrice}" pattern="#,##0"/>đ</td>
      <td class="num">${i.quantity}</td><td class="num"><fmt:formatNumber value="${i.subtotal}" pattern="#,##0"/>đ</td></tr>
  </c:forEach>
</table></div>
<div class="card summary">
  <div>Phí vận chuyển: <fmt:formatNumber value="${o.shippingFee}" pattern="#,##0"/>đ</div>
  <div>Tổng tiền: <span class="big"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</span></div>
</div>
<div class="actions"><a class="btn secondary" href="${ctx}/account/orders">Quay lại</a></div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
