<c:set var="pageTitle" value="Giỏ hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1 class="h3 mb-3">Giỏ hàng của bạn</h1>
<c:choose>
<c:when test="${empty items}">
  <div class="card">
    <div class="card-body text-center py-5">
      <p class="mb-3">Giỏ hàng của bạn đang trống.</p>
      <div class="d-flex justify-content-center gap-2">
        <a class="btn btn-success" href="${ctx}/menu">Chọn món từ thực đơn</a>
        <button class="btn btn-outline-secondary" disabled>Đặt hàng</button>
      </div>
    </div>
  </div>
</c:when>
<c:otherwise>
  <div class="row g-4">
    <div class="col-lg-8">
      <div class="card"><div class="table-responsive">
        <table class="table align-middle mb-0">
          <thead class="table-light"><tr><th>Món</th><th class="text-end">Đơn giá</th><th>Số lượng</th><th class="text-end">Thành tiền</th><th></th></tr></thead>
          <tbody>
          <c:forEach var="i" items="${items}">
            <tr>
              <td>
                <div class="d-flex align-items-center gap-3">
                  <c:if test="${not empty i.dish.image}"><img class="rounded object-fit-cover flex-shrink-0" width="56" height="42" src="${fn:startsWith(i.dish.image, 'http') ? '' : uploads}${i.dish.image}" referrerpolicy="no-referrer" alt=""></c:if>
                  <div>
                    <a class="link-body-emphasis fw-medium" href="${ctx}/dish?id=${i.dish.id}"><c:out value="${i.dish.name}"/></a>
                    <c:if test="${!i.dish.available}"><div class="small"><span class="badge text-bg-danger">${i.dish.selling ? 'Hết hàng' : 'Ngừng bán'}</span> <span class="text-body-secondary">không tính vào tổng tiền</span></div></c:if>
                    <c:if test="${i.overStock}"><div class="small"><span class="badge text-bg-warning">Chỉ còn ${i.dish.stock}</span> <span class="text-body-secondary">vui lòng giảm số lượng</span></div></c:if>
                  </div>
                </div>
              </td>
              <td class="text-end text-nowrap"><fmt:formatNumber value="${i.dish.price}" pattern="#,##0"/>đ</td>
              <td>
                <div class="d-inline-flex align-items-center gap-1">
                  <form method="post" action="${ctx}/account/cart"><input type="hidden" name="action" value="update"><input type="hidden" name="dishId" value="${i.dish.id}"><input type="hidden" name="delta" value="-1"><button class="btn btn-outline-secondary btn-sm" aria-label="Giảm">−</button></form>
                  <form method="post" action="${ctx}/account/cart"><input type="hidden" name="action" value="update"><input type="hidden" name="dishId" value="${i.dish.id}"><input class="form-control form-control-sm text-center" style="width:4.5rem" type="number" name="qty" value="${i.quantity}" min="0" onchange="this.form.submit()" aria-label="Số lượng"></form>
                  <form method="post" action="${ctx}/account/cart"><input type="hidden" name="action" value="update"><input type="hidden" name="dishId" value="${i.dish.id}"><input type="hidden" name="delta" value="1"><button class="btn btn-outline-secondary btn-sm" aria-label="Tăng">+</button></form>
                </div>
              </td>
              <td class="text-end text-nowrap fw-medium"><c:choose><c:when test="${i.dish.available}"><fmt:formatNumber value="${i.subtotal}" pattern="#,##0"/>đ</c:when><c:otherwise>-</c:otherwise></c:choose></td>
              <td class="text-end"><a class="btn btn-outline-danger btn-sm" href="${ctx}/account/cart?action=confirmRemove&dishId=${i.dish.id}">Xóa</a></td>
            </tr>
          </c:forEach>
          </tbody>
        </table>
      </div></div>
    </div>
    <div class="col-lg-4">
      <div class="card">
        <div class="card-body">
          <h2 class="h5 mb-3">Tóm tắt</h2>
          <div class="d-flex justify-content-between text-body-secondary mb-2"><span>Tổng số món</span><span>${totalQty}</span></div>
          <div class="d-flex justify-content-between align-items-baseline mb-3"><span>Tổng tiền</span><span class="fs-4 fw-semibold"><fmt:formatNumber value="${total}" pattern="#,##0"/>đ</span></div>
          <c:if test="${!canCheckout}"><div class="alert alert-warning small">Hãy xóa món hết hàng/ngừng bán hoặc điều chỉnh số lượng trước khi đặt hàng.</div></c:if>
          <div class="d-grid gap-2">
            <a class="btn btn-success ${canCheckout ? '' : 'disabled'}" href="${ctx}/account/checkout" <c:if test="${!canCheckout}">aria-disabled="true" tabindex="-1"</c:if>>Đặt hàng</a>
            <a class="btn btn-outline-secondary" href="${ctx}/menu">Chọn thêm món</a>
            <a class="btn btn-outline-danger" href="${ctx}/account/cart?action=confirmClear">Xóa tất cả</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
