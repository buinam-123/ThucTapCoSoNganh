<c:set var="pageTitle" value="Thực đơn"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<c:set var="filtering" value="${not empty param.categoryId or not empty param.minPrice or not empty param.maxPrice or not empty param.minRating or not empty param.sort}"/>
<h1 class="h3 mb-3">Thực đơn</h1>
<form class="row g-2 mb-3" method="get" action="${ctx}/menu">
  <div class="col">
    <input class="form-control" name="keyword" value="<c:out value='${param.keyword}'/>" placeholder="Tìm món theo tên, ví dụ: phở, trà" aria-label="Tìm món theo tên">
  </div>
  <div class="col-auto d-flex gap-2">
    <button class="btn btn-success">Tìm kiếm</button>
    <button class="btn btn-outline-secondary" type="button" data-bs-toggle="collapse" data-bs-target="#filterBox" aria-expanded="${filtering}" aria-controls="filterBox">Bộ lọc</button>
  </div>
</form>
<div class="collapse ${filtering ? 'show' : ''}" id="filterBox">
  <div class="card card-body mb-4">
    <form method="get" action="${ctx}/menu" class="row g-3 align-items-end">
      <input type="hidden" name="keyword" value="<c:out value='${param.keyword}'/>">
      <div class="col-sm-6 col-lg-3">
        <label class="form-label" for="f-cat">Loại món</label>
        <select class="form-select" id="f-cat" name="categoryId"><option value="">Tất cả</option>
          <c:forEach var="c" items="${categories}"><option value="${c.id}" ${param.categoryId == c.id ? 'selected' : ''}><c:out value="${c.name}"/></option></c:forEach>
        </select>
      </div>
      <div class="col-sm-6 col-lg-3">
        <label class="form-label" for="f-sort">Sắp xếp</label>
        <select class="form-select" id="f-sort" name="sort">
          <option value="">Mới nhất</option>
          <option value="price_asc" ${param.sort == 'price_asc' ? 'selected' : ''}>Giá tăng dần</option>
          <option value="price_desc" ${param.sort == 'price_desc' ? 'selected' : ''}>Giá giảm dần</option>
          <option value="rating_desc" ${param.sort == 'rating_desc' ? 'selected' : ''}>Đánh giá cao</option>
          <option value="name" ${param.sort == 'name' ? 'selected' : ''}>Tên A-Z</option>
        </select>
      </div>
      <div class="col-4 col-lg-2">
        <label class="form-label" for="f-min">Giá từ (đ)</label>
        <input class="form-control" id="f-min" type="number" name="minPrice" min="0" value="<c:out value='${param.minPrice}'/>">
      </div>
      <div class="col-4 col-lg-2">
        <label class="form-label" for="f-max">Giá đến (đ)</label>
        <input class="form-control" id="f-max" type="number" name="maxPrice" min="0" value="<c:out value='${param.maxPrice}'/>">
      </div>
      <div class="col-4 col-lg-2">
        <label class="form-label" for="f-rate">Điểm từ (0-5)</label>
        <input class="form-control" id="f-rate" type="number" name="minRating" min="0" max="5" step="0.1" value="<c:out value='${param.minRating}'/>">
      </div>
      <div class="col-12 d-flex gap-2">
        <button class="btn btn-success">Áp dụng</button>
        <c:url var="clearUrl" value="/menu"><c:param name="keyword" value="${param.keyword}"/></c:url>
        <a class="btn btn-outline-secondary" href="<c:out value='${clearUrl}'/>">Xóa lọc</a>
      </div>
    </form>
  </div>
</div>
<c:choose>
  <c:when test="${pg.total == 0}">
    <div class="alert alert-info" role="alert">Không tìm thấy món ăn phù hợp. Bạn có thể thử các món bán chạy dưới đây.</div>
    <div class="row row-cols-2 row-cols-md-3 row-cols-lg-4 g-3"><c:forEach var="d" items="${suggest}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach></div>
  </c:when>
  <c:otherwise>
    <p class="text-body-secondary">${pg.total} món</p>
    <div class="row row-cols-2 row-cols-md-3 row-cols-lg-4 g-3"><c:forEach var="d" items="${pg.items}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach></div>
    <%@ include file="/WEB-INF/views/common/pagination.jspf" %>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
