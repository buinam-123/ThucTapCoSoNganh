<c:set var="pageTitle" value="Thực đơn"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h2>Thực đơn</h2>
<form class="toolbar" method="get" action="${ctx}/menu">
  <label style="flex:1;min-width:220px">Tìm món theo tên<input name="keyword" value="<c:out value='${param.keyword}'/>" placeholder="Ví dụ: phở, trà..."></label>
  <button class="btn">Tìm kiếm</button>
</form>
<details class="card" style="margin-bottom:16px" <c:if test="${not empty param.categoryId or not empty param.minPrice or not empty param.maxPrice or not empty param.minRating or not empty param.sort}">open</c:if>>
  <summary><b>Lọc kết quả</b></summary>
  <form method="get" action="${ctx}/menu" style="margin-top:12px">
    <input type="hidden" name="keyword" value="<c:out value='${param.keyword}'/>">
    <div class="toolbar">
      <label>Loại món
        <select name="categoryId"><option value="">Tất cả</option>
          <c:forEach var="c" items="${categories}"><option value="${c.id}" ${param.categoryId == c.id ? 'selected' : ''}><c:out value="${c.name}"/></option></c:forEach>
        </select></label>
      <label>Giá từ (đ)<input type="number" name="minPrice" min="0" value="<c:out value='${param.minPrice}'/>"></label>
      <label>Giá đến (đ)<input type="number" name="maxPrice" min="0" value="<c:out value='${param.maxPrice}'/>"></label>
      <label>Điểm từ (0-5)<input type="number" name="minRating" min="0" max="5" step="0.1" value="<c:out value='${param.minRating}'/>"></label>
      <label>Sắp xếp
        <select name="sort">
          <option value="">Mới nhất</option>
          <option value="price_asc" ${param.sort == 'price_asc' ? 'selected' : ''}>Giá tăng dần</option>
          <option value="price_desc" ${param.sort == 'price_desc' ? 'selected' : ''}>Giá giảm dần</option>
          <option value="rating_desc" ${param.sort == 'rating_desc' ? 'selected' : ''}>Đánh giá cao</option>
          <option value="name" ${param.sort == 'name' ? 'selected' : ''}>Tên A-Z</option>
        </select></label>
      <button class="btn">Áp dụng</button>
      <c:url var="clearUrl" value="/menu"><c:param name="keyword" value="${param.keyword}"/></c:url><a class="btn secondary" href="<c:out value='${clearUrl}'/>">Xóa lọc</a>
    </div>
  </form>
</details>
<c:choose>
  <c:when test="${pg.total == 0}">
    <div class="alert info">Không tìm thấy món ăn phù hợp. Bạn có thể thử các món bán chạy dưới đây.</div>
    <div class="grid"><c:forEach var="d" items="${suggest}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach></div>
  </c:when>
  <c:otherwise>
    <p class="muted">${pg.total} món</p>
    <div class="grid"><c:forEach var="d" items="${pg.items}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach></div>
    <%@ include file="/WEB-INF/views/common/pagination.jspf" %>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
