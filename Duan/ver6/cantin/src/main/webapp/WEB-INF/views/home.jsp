<c:set var="pageTitle" value="Trang chủ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<%-- 1. Giới thiệu, tìm món và món nổi bật --%>
<section class="bg-body border rounded-3 p-4 p-lg-5 mb-4">
  <div class="row align-items-center g-4">
    <div class="col-lg-7">
      <h1 class="display-6 fw-semibold">Ăn ngon giữa giờ học, đặt món chỉ vài cú nhấp</h1>
      <p class="lead text-body-secondary">Đặt trước rồi nhận tại quầy hoặc giao tận nơi, không phải xếp hàng chờ. Thanh toán bằng tiền mặt, chuyển khoản hoặc ví điện tử.</p>
      <form class="input-group input-group-lg mb-3" method="get" action="${ctx}/menu">
        <input class="form-control" name="keyword" placeholder="Bạn muốn ăn gì hôm nay? Ví dụ: bún chả, trà đào" aria-label="Tìm món ăn">
        <button class="btn btn-success px-4">Tìm món</button>
      </form>
      <p class="small text-body-secondary mb-0">Đang bán ${dishCount} món trong ${fn:length(categories)} nhóm. Mở cửa 6h30 - 19h, nghỉ Chủ nhật.</p>
    </div>
    <c:if test="${not empty featured}">
      <div class="col-lg-5">
        <div class="card">
          <a class="d-block position-relative" href="${ctx}/dish?id=${featured.id}">
            <div class="ratio ratio-16x9 bg-body-secondary rounded-top overflow-hidden">
              <c:choose>
                <c:when test="${not empty featured.image}"><img class="object-fit-cover" src="${fn:startsWith(featured.image, 'http') ? '' : uploads}${featured.image}" referrerpolicy="no-referrer" alt="<c:out value='${featured.name}'/>"></c:when>
                <c:otherwise><div class="d-flex align-items-center justify-content-center display-3">${featured.icon}</div></c:otherwise>
              </c:choose>
            </div>
            <span class="badge text-bg-warning position-absolute top-0 start-0 m-2">Món được yêu thích</span>
          </a>
          <div class="card-body">
            <h2 class="h5"><c:out value="${featured.name}"/></h2>
            <p class="small text-body-secondary"><c:out value="${featured.shortDescription}"/></p>
            <div class="d-flex justify-content-between align-items-center">
              <span class="fw-semibold fs-5"><fmt:formatNumber value="${featured.price}" pattern="#,##0"/>đ</span>
              <a class="btn btn-outline-success btn-sm" href="${ctx}/dish?id=${featured.id}">Xem món</a>
            </div>
          </div>
        </div>
      </div>
    </c:if>
  </div>
</section>

<%-- 2. Chọn nhanh theo nhóm món --%>
<div class="d-flex flex-wrap gap-2 mb-2">
  <a class="btn btn-success btn-sm rounded-pill" href="${ctx}/menu">Tất cả món</a>
  <c:forEach var="c" items="${categories}"><a class="btn btn-outline-secondary btn-sm rounded-pill" href="${ctx}/menu?categoryId=${c.id}"><c:out value="${c.name}"/></a></c:forEach>
</div>

<%-- 3. Món bán chạy --%>
<c:set var="compact" value="${true}"/>
<div class="d-flex justify-content-between align-items-baseline mt-4 mb-3">
  <h2 class="h4 mb-0">Món bán chạy</h2>
  <a class="link-success" href="${ctx}/menu?sort=rating_desc">Xem tất cả</a>
</div>
<div class="row row-cols-2 row-cols-md-3 row-cols-lg-4 g-3">
  <c:forEach var="d" items="${bestDishes}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach>
</div>

<%-- 4. Mỗi nhóm món một mục --%>
<c:forEach var="s" items="${sections}">
  <div class="d-flex justify-content-between align-items-baseline mt-5 mb-3">
    <h2 class="h4 mb-0"><c:out value="${s.key.name}"/></h2>
    <a class="link-success" href="${ctx}/menu?categoryId=${s.key.id}">Xem thêm</a>
  </div>
  <div class="row row-cols-2 row-cols-md-3 row-cols-lg-4 g-3">
    <c:forEach var="d" items="${s.value}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach>
  </div>
</c:forEach>

<%-- 5. Tin tức --%>
<div class="d-flex justify-content-between align-items-baseline mt-5 mb-3">
  <h2 class="h4 mb-0">Tin tức mới</h2>
  <a class="link-success" href="${ctx}/news">Tất cả tin</a>
</div>
<div class="row row-cols-1 row-cols-md-3 g-3">
  <c:forEach var="n" items="${latestNews}">
    <div class="col">
      <a class="card h-100 text-body text-decoration-none" href="${ctx}/news?id=${n.id}">
        <c:if test="${not empty n.image}">
          <div class="ratio ratio-16x9"><img class="card-img-top object-fit-cover" src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""></div>
        </c:if>
        <div class="card-body">
          <div class="small text-body-secondary mb-1"><fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy"/></div>
          <h3 class="h6"><c:out value="${n.title}"/></h3>
          <p class="small text-body-secondary mb-0"><c:out value="${n.excerpt}"/></p>
        </div>
      </a>
    </div>
  </c:forEach>
</div>

<%-- 6. Liên hệ và tuyển dụng --%>
<section class="border-top mt-5 pt-4 d-flex flex-wrap justify-content-between align-items-center gap-3">
  <div>
    <h2 class="h5 mb-1">Bạn cần hỗ trợ hoặc muốn làm việc cùng căn tin?</h2>
    <p class="text-body-secondary mb-0">Gửi liên hệ cho chúng tôi hoặc xem các vị trí đang tuyển dụng.</p>
  </div>
  <div class="d-flex gap-2">
    <a class="btn btn-outline-secondary" href="${ctx}/contact">Liên hệ</a>
    <a class="btn btn-success" href="${ctx}/jobs">Xem tuyển dụng</a>
  </div>
</section>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
