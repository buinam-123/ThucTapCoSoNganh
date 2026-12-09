<c:set var="pageTitle" value="Đơn hàng của tôi"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1 class="h3 mb-3">Đơn hàng của tôi</h1>
<c:choose>
  <c:when test="${empty orders}">
    <div class="card"><div class="card-body text-center py-5">
      <p class="mb-3">Bạn chưa có đơn hàng nào.</p>
      <a class="btn btn-success" href="${ctx}/menu">Đặt món ngay</a>
    </div></div>
  </c:when>
  <c:otherwise>
    <div class="card"><div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead class="table-light"><tr><th>Mã đơn</th><th>Ngày đặt</th><th class="text-end">Tổng tiền</th><th>Trạng thái</th></tr></thead>
        <tbody>
        <c:forEach var="o" items="${orders}">
          <tr>
            <td><a class="link-success fw-medium" href="${ctx}/account/orders?id=${o.id}">${o.code}</a></td>
            <td class="text-nowrap"><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
            <td class="text-end text-nowrap"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</td>
            <td><c:set var="st" value="${o.status}"/><%@ include file="/WEB-INF/views/common/statusbadge.jspf" %></td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </div></div>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
