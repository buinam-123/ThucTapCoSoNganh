<c:set var="pageTitle" value="${d.name}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="detail">
  <div class="pic">
    <c:choose>
      <c:when test="${not empty d.image}"><img src="${fn:startsWith(d.image, 'http') ? '' : uploads}${d.image}" referrerpolicy="no-referrer" alt="<c:out value='${d.name}'/>"></c:when>
      <c:otherwise><span class="noimg">🍽</span></c:otherwise>
    </c:choose>
  </div>
  <div>
    <h1><c:out value="${d.name}"/></h1>
    <dl class="kv">
      <dt>Mã món</dt><dd>${d.code}</dd>
      <dt>Loại món</dt><dd><c:out value="${d.categoryName}"/></dd>
      <dt>Giá bán</dt><dd class="price"><fmt:formatNumber value="${d.price}" pattern="#,##0"/>đ</dd>
      <dt>Đánh giá</dt><dd><span class="stars">★</span> <fmt:formatNumber value="${d.rating}" pattern="0.0"/> / 5</dd>
      <dt>Tình trạng</dt><dd><span class="badge ${d.available ? 'ok' : 'off'}">${d.availability}</span></dd>
      <dt>Mô tả</dt><dd class="pre"><c:out value="${d.description}"/></dd>
    </dl>
    <c:if test="${d.available}">
      <form class="inline" method="post" action="${ctx}/account/cart">
        <input type="hidden" name="action" value="add"><input type="hidden" name="dishId" value="${d.id}">
        <input type="hidden" name="back" value="<c:out value='${backUrl}'/>">
        <input type="number" name="qty" value="1" min="1" max="${d.stock}" aria-label="Số lượng">
        <button class="btn">Thêm vào giỏ</button>
      </form>
    </c:if>
    <div class="actions"><a class="btn secondary" href="${ctx}/menu">Quay lại</a></div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
