<c:set var="pageTitle" value="Quản lý đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h2>Quản lý đơn hàng</h2>
<form class="toolbar" method="get" action="${ctx}/admin/orders">
  <label>Trạng thái
    <select name="status"><option value="">Tất cả</option>
      <c:forEach var="s" items="${statuses}"><option value="${s}" ${param.status == s ? 'selected' : ''}>${s}</option></c:forEach>
    </select></label>
  <label>Từ ngày<input type="date" name="from" value="<c:out value='${param.from}'/>"></label>
  <label>Đến ngày<input type="date" name="to" value="<c:out value='${param.to}'/>"></label>
  <button class="btn">Lọc</button>
  <a class="btn secondary" href="${ctx}/admin/orders">Bỏ lọc</a>
</form>
<c:choose>
<c:when test="${pg.total == 0}"><div class="card">Không có đơn hàng phù hợp.</div></c:when>
<c:otherwise>
<div class="tbl-wrap"><table class="tbl">
  <tr><th>Mã đơn</th><th>Khách hàng</th><th>Các món (số lượng)</th><th class="num">Tổng tiền</th><th>Ngày đặt</th><th>Trạng thái</th><th></th></tr>
  <c:forEach var="o" items="${pg.items}">
    <tr><td><a href="${ctx}/admin/orders?action=detail&id=${o.id}">${o.code}</a></td>
      <td><c:out value="${o.customerName}"/></td><td><c:out value="${o.itemsSummary}"/></td>
      <td class="num"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</td>
      <td><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
      <td>${o.status}</td>
      <td><div class="actions" style="margin:0"><a class="btn sm" href="${ctx}/admin/orders?action=detail&id=${o.id}">Chi tiết</a>
        <c:if test="${o.status != 'Đã hủy'}"><a class="btn danger sm" href="${ctx}/admin/orders?action=confirmCancel&id=${o.id}">Hủy đơn</a></c:if></div></td></tr>
  </c:forEach>
</table></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
