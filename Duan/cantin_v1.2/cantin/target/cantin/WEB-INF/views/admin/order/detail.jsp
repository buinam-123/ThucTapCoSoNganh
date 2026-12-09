<c:set var="pageTitle" value="Chi tiết đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h2>Đơn hàng ${o.code}</h2>
<div class="card" style="margin-bottom:14px">
  <dl class="kv">
    <dt>Khách hàng</dt><dd><c:out value="${o.customerName}"/> - <c:out value="${o.customerEmail}"/> - <c:out value="${o.customerPhone}"/></dd>
    <dt>Ngày đặt</dt><dd><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/></dd>
    <dt>Hình thức nhận món</dt><dd>${o.receiveType}</dd>
    <dt>Người nhận</dt><dd><c:out value="${o.receiverName}"/> - <c:out value="${o.receiverPhone}"/></dd>
    <c:if test="${o.delivery}"><dt>Địa chỉ</dt><dd><c:out value="${o.address}"/></dd></c:if>
    <dt>Thanh toán</dt><dd>${o.paymentMethod} (${o.paymentStatus})</dd>
    <dt>Trạng thái hiện tại</dt><dd><b>${o.status}</b></dd>
  </dl>
</div>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Món</th><th class="num">Đơn giá</th><th class="num">Số lượng</th><th class="num">Thành tiền</th></tr>
  <c:forEach var="i" items="${o.items}">
    <tr><td><c:out value="${i.dishName}"/></td><td class="num"><fmt:formatNumber value="${i.unitPrice}" pattern="#,##0"/>đ</td>
      <td class="num">${i.quantity}</td><td class="num"><fmt:formatNumber value="${i.subtotal}" pattern="#,##0"/>đ</td></tr>
  </c:forEach>
</table></div>
<div class="card summary" style="margin-bottom:14px">
  <div>Phí vận chuyển: <fmt:formatNumber value="${o.shippingFee}" pattern="#,##0"/>đ</div>
  <div>Tổng tiền: <span class="big"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</span></div>
</div>
<c:if test="${not o.finished}">
<form class="card toolbar" method="post" action="${ctx}/admin/orders">
  <input type="hidden" name="action" value="updateStatus"><input type="hidden" name="id" value="${o.id}">
  <label>Trạng thái mới
    <select name="status"><c:forEach var="s" items="${statuses}"><option value="${s}" ${s == o.nextStatus ? 'selected' : ''}>${s}</option></c:forEach></select></label>
  <button class="btn">Cập nhật</button>
</form>
</c:if>
<div class="actions">
  <a class="btn secondary" href="${ctx}/admin/orders">Quay lại</a>
  <c:if test="${o.status != 'Đã hủy'}"><a class="btn danger" href="${ctx}/admin/orders?action=confirmCancel&id=${o.id}">Hủy đơn</a></c:if>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
