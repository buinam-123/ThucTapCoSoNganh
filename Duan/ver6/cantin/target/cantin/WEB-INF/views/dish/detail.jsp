<c:set var="pageTitle" value="${d.name}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<nav aria-label="breadcrumb">
  <ol class="breadcrumb">
    <li class="breadcrumb-item"><a class="link-success" href="${ctx}/menu">Thực đơn</a></li>
    <li class="breadcrumb-item active" aria-current="page"><c:out value="${d.name}"/></li>
  </ol>
</nav>
<div class="row g-4">
  <div class="col-md-6">
    <div class="ratio ratio-4x3 bg-body-secondary rounded-3 overflow-hidden">
      <c:choose>
        <c:when test="${not empty d.image}"><img class="object-fit-cover" src="${fn:startsWith(d.image, 'http') ? '' : uploads}${d.image}" referrerpolicy="no-referrer" alt="<c:out value='${d.name}'/>"></c:when>
        <c:otherwise><div class="d-flex align-items-center justify-content-center display-1">${d.icon}</div></c:otherwise>
      </c:choose>
    </div>
  </div>
  <div class="col-md-6">
    <h1 class="h2"><c:out value="${d.name}"/></h1>
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
      <span class="badge text-bg-light border"><c:out value="${d.categoryName}"/></span>
      <span class="badge text-bg-${d.available ? 'success' : 'secondary'}">${d.availability}</span>
      <span class="text-body-secondary small">Mã món ${d.code}</span>
    </div>
    <p class="fs-3 fw-semibold mb-1"><fmt:formatNumber value="${d.price}" pattern="#,##0"/>đ</p>
    <p class="text-body-secondary"><span class="text-warning">★</span> <fmt:formatNumber value="${d.rating}" pattern="0.0"/> / 5</p>
    <p style="white-space:pre-line"><c:out value="${d.description}"/></p>
    <c:if test="${d.available}">
      <form class="row g-2 mb-3" method="post" action="${ctx}/account/cart">
        <input type="hidden" name="action" value="add"><input type="hidden" name="dishId" value="${d.id}">
        <input type="hidden" name="back" value="<c:out value='${backUrl}'/>">
        <div class="col-4 col-sm-3">
          <input class="form-control" type="number" name="qty" value="1" min="1" max="${d.stock}" aria-label="Số lượng">
        </div>
        <div class="col-auto"><button class="btn btn-success">Thêm vào giỏ</button></div>
      </form>
    </c:if>
    <a class="btn btn-outline-secondary" href="${ctx}/menu">Quay lại</a>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
