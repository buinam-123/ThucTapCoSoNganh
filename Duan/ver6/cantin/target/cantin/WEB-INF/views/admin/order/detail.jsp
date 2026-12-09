<c:set var="pageTitle" value="Chi tiết đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<div class="d-flex flex-wrap align-items-center gap-2 mb-3">
  <h1 class="h3 mb-0">Đơn hàng ${o.code}</h1>
  <c:set var="st" value="${o.status}"/><%@ include file="/WEB-INF/views/common/statusbadge.jspf" %>
</div>
<div class="row g-4">
  <div class="col-lg-7">
    <div class="card mb-4"><div class="card-body">
      <dl class="row mb-0">
        <dt class="col-sm-4 fw-normal text-body-secondary">Khách hàng</dt>
        <dd class="col-sm-8"><c:out value="${o.customerName}"/> - <c:out value="${o.customerEmail}"/> - <c:out value="${o.customerPhone}"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Ngày đặt</dt>
        <dd class="col-sm-8"><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/></dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Hình thức nhận món</dt>
        <dd class="col-sm-8">${o.receiveType}</dd>
        <dt class="col-sm-4 fw-normal text-body-secondary">Người nhận</dt>
        <dd class="col-sm-8"><c:out value="${o.receiverName}"/> - <c:out value="${o.receiverPhone}"/></dd>
        <c:if test="${o.delivery}">
          <dt class="col-sm-4 fw-normal text-body-secondary">Địa chỉ</dt>
          <dd class="col-sm-8"><c:out value="${o.address}"/></dd>
        </c:if>
        <dt class="col-sm-4 fw-normal text-body-secondary">Thanh toán</dt>
        <dd class="col-sm-8 mb-0">${o.paymentMethod} (${o.paymentStatus})</dd>
      </dl>
    </div></div>
    <c:if test="${not o.finished}">
      <form class="card mb-4" method="post" action="${ctx}/admin/orders">
        <div class="card-body row g-3 align-items-end">
          <input type="hidden" name="action" value="updateStatus"><input type="hidden" name="id" value="${o.id}">
          <div class="col-sm-8">
            <label class="form-label" for="newStatus">Trạng thái mới</label>
            <select class="form-select" id="newStatus" name="status"><c:forEach var="s" items="${statuses}"><option value="${s}" ${s == o.nextStatus ? 'selected' : ''}>${s}</option></c:forEach></select>
          </div>
          <div class="col-sm-4 d-grid"><button class="btn btn-success">Cập nhật</button></div>
        </div>
      </form>
    </c:if>
    <div class="d-flex gap-2">
      <a class="btn btn-outline-secondary" href="${ctx}/admin/orders">Quay lại</a>
      <c:if test="${o.status != 'Đã hủy'}"><a class="btn btn-outline-danger" href="${ctx}/admin/orders?action=confirmCancel&id=${o.id}">Hủy đơn</a></c:if>
    </div>
  </div>
  <div class="col-lg-5">
    <div class="card"><div class="card-body">
      <h2 class="h5 mb-3">Các món đã đặt</h2>
      <ul class="list-group list-group-flush mb-3">
        <c:forEach var="i" items="${o.items}">
          <li class="list-group-item px-0 d-flex justify-content-between gap-3">
            <span><c:out value="${i.dishName}"/> <span class="text-body-secondary">x ${i.quantity}</span><br><small class="text-body-secondary"><fmt:formatNumber value="${i.unitPrice}" pattern="#,##0"/>đ / phần</small></span>
            <span class="text-nowrap"><fmt:formatNumber value="${i.subtotal}" pattern="#,##0"/>đ</span>
          </li>
        </c:forEach>
      </ul>
      <div class="d-flex justify-content-between text-body-secondary mb-3"><span>Phí vận chuyển</span><span><fmt:formatNumber value="${o.shippingFee}" pattern="#,##0"/>đ</span></div>
      <div class="d-flex justify-content-between align-items-baseline border-top pt-3"><span>Tổng tiền</span><span class="fs-4 fw-semibold"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</span></div>
    </div></div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
