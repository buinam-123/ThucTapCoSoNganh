<c:set var="pageTitle" value="Giỏ hàng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h2>Giỏ hàng của bạn</h2>
<c:choose>
<c:when test="${empty items}">
  <div class="card">
    <p>Giỏ hàng của bạn đang trống.</p>
    <a class="btn" href="${ctx}/menu">Chọn món từ thực đơn</a>
    <button class="btn" disabled style="margin-left:8px">Đặt hàng</button>
  </div>
</c:when>
<c:otherwise>
  <div class="tbl-wrap"><table class="tbl">
    <tr><th>Món</th><th class="num">Đơn giá</th><th>Số lượng</th><th class="num">Thành tiền</th><th></th></tr>
    <c:forEach var="i" items="${items}">
      <tr>
        <td>
          <div style="display:flex;gap:10px;align-items:center">
            <c:if test="${not empty i.dish.image}"><img class="sm" src="${fn:startsWith(i.dish.image, 'http') ? '' : uploads}${i.dish.image}" referrerpolicy="no-referrer" alt=""></c:if>
            <div>
              <a href="${ctx}/dish?id=${i.dish.id}"><c:out value="${i.dish.name}"/></a>
              <c:if test="${!i.dish.available}"><br><span class="badge bad">${i.dish.selling ? 'Hết hàng' : 'Ngừng bán'}</span> <span class="muted">không tính vào tổng tiền</span></c:if>
              <c:if test="${i.overStock}"><br><span class="badge warn">Chỉ còn ${i.dish.stock}</span> <span class="muted">vui lòng giảm số lượng</span></c:if>
            </div>
          </div>
        </td>
        <td class="num"><fmt:formatNumber value="${i.dish.price}" pattern="#,##0"/>đ</td>
        <td>
          <div class="qty">
            <form method="post" action="${ctx}/account/cart"><input type="hidden" name="action" value="update"><input type="hidden" name="dishId" value="${i.dish.id}"><input type="hidden" name="delta" value="-1"><button class="btn secondary sm" aria-label="Giảm">−</button></form>
            <form method="post" action="${ctx}/account/cart"><input type="hidden" name="action" value="update"><input type="hidden" name="dishId" value="${i.dish.id}"><input type="number" name="qty" value="${i.quantity}" min="0" onchange="this.form.submit()" aria-label="Số lượng"></form>
            <form method="post" action="${ctx}/account/cart"><input type="hidden" name="action" value="update"><input type="hidden" name="dishId" value="${i.dish.id}"><input type="hidden" name="delta" value="1"><button class="btn secondary sm" aria-label="Tăng">+</button></form>
          </div>
        </td>
        <td class="num"><c:choose><c:when test="${i.dish.available}"><fmt:formatNumber value="${i.subtotal}" pattern="#,##0"/>đ</c:when><c:otherwise>-</c:otherwise></c:choose></td>
        <td><a class="btn danger sm" href="${ctx}/account/cart?action=confirmRemove&dishId=${i.dish.id}">Xóa</a></td>
      </tr>
    </c:forEach>
  </table></div>
  <div class="card summary">
    <div class="muted">Tổng số món: <b>${totalQty}</b></div>
    <div>Tổng tiền: <span class="big"><fmt:formatNumber value="${total}" pattern="#,##0"/>đ</span></div>
    <c:if test="${!canCheckout}"><p class="muted">Hãy xóa món hết hàng/ngừng bán hoặc điều chỉnh số lượng trước khi đặt hàng.</p></c:if>
    <div class="actions" style="justify-content:flex-end">
      <a class="btn secondary" href="${ctx}/menu">Chọn thêm món</a>
      <a class="btn danger" href="${ctx}/account/cart?action=confirmClear">Xóa tất cả</a>
      <a class="btn ${canCheckout ? '' : 'disabled'}" href="${ctx}/account/checkout">Đặt hàng</a>
    </div>
  </div>
</c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
