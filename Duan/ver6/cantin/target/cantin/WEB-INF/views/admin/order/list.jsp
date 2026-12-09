<c:set var="pageTitle" value="Quản lý đơn hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %><%@ include file="/WEB-INF/views/common/adminnav.jspf" %>
<h1 class="h3 mb-3">Quản lý đơn hàng</h1>
<div class="card mb-3"><div class="card-body">
  <form class="row g-3 align-items-end" method="get" action="${ctx}/admin/orders">
    <div class="col-sm-6 col-lg-3">
      <label class="form-label" for="status">Trạng thái</label>
      <select class="form-select" id="status" name="status"><option value="">Tất cả</option>
        <c:forEach var="s" items="${statuses}"><option value="${s}" ${param.status == s ? 'selected' : ''}>${s}</option></c:forEach>
      </select>
    </div>
    <div class="col-sm-6 col-lg-3">
      <label class="form-label" for="from">Từ ngày</label>
      <input class="form-control" id="from" type="date" name="from" value="<c:out value='${param.from}'/>">
    </div>
    <div class="col-sm-6 col-lg-3">
      <label class="form-label" for="to">Đến ngày</label>
      <input class="form-control" id="to" type="date" name="to" value="<c:out value='${param.to}'/>">
    </div>
    <div class="col-sm-6 col-lg-3 d-flex gap-2">
      <button class="btn btn-success">Lọc</button>
      <a class="btn btn-outline-secondary" href="${ctx}/admin/orders">Bỏ lọc</a>
    </div>
  </form>
</div></div>
<c:choose>
<c:when test="${pg.total == 0}"><div class="alert alert-light border">Không có đơn hàng phù hợp.</div></c:when>
<c:otherwise>
<div class="card"><div class="table-responsive">
  <table class="table table-hover align-middle mb-0">
    <thead class="table-light"><tr><th>Mã đơn</th><th>Khách hàng</th><th>Các món (số lượng)</th><th class="text-end">Tổng tiền</th><th>Ngày đặt</th><th>Trạng thái</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="o" items="${pg.items}">
      <tr>
        <td><a class="link-success fw-medium" href="${ctx}/admin/orders?action=detail&id=${o.id}">${o.code}</a></td>
        <td><c:out value="${o.customerName}"/></td>
        <td class="small text-body-secondary"><c:out value="${o.itemsSummary}"/></td>
        <td class="text-end text-nowrap"><fmt:formatNumber value="${o.total}" pattern="#,##0"/>đ</td>
        <td class="text-nowrap"><fmt:formatDate value="${o.createdAt}" pattern="dd/MM/yyyy HH:mm"/></td>
        <td><c:set var="st" value="${o.status}"/><%@ include file="/WEB-INF/views/common/statusbadge.jspf" %></td>
        <td class="text-end text-nowrap">
          <a class="btn btn-outline-primary btn-sm" href="${ctx}/admin/orders?action=detail&id=${o.id}">Chi tiết</a>
          <c:if test="${o.status != 'Đã hủy'}"><a class="btn btn-outline-danger btn-sm" href="${ctx}/admin/orders?action=confirmCancel&id=${o.id}">Hủy đơn</a></c:if>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div></div>
<%@ include file="/WEB-INF/views/common/pagination.jspf" %>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
