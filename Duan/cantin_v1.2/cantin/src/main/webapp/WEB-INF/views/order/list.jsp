<c:set var="pageTitle" value="Đơn hàng của tôi"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h2>Đơn hàng của tôi</h2>
<c:choose>
  <c:when test="${empty orders}">
    <div class="card"><p>Bạn chưa có đơn hàng nào.</p><a class="btn" href="${ctx}/menu">Đặt món ngay</a></div>
  </c:when>
  <c:otherwise>
    <div class="tbl-wrap"><table class="tbl">
      <tr><th>Mã đơn</th><th>Ngày đặt</th><th class="num">Tổng tiền</th><th>Trạng thái</th></tr>
      <c:forEach var="o" items="${orders}">
        <tr><td><a href="${ctx}/account/orders?id=${o.id}">${o.code}</a></td>
          <td><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
          <td class="num"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</td>
          <td>${o.status}</td></tr>
      </c:forEach>
    </table></div>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
