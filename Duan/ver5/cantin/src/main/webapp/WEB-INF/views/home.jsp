<c:set var="pageTitle" value="Trang chủ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>

<%-- 1. Khối chào + tìm kiếm + món nổi bật --%>
<section class="home-hero">
  <div>
    <h1>Ăn ngon giữa giờ học, đặt món chỉ vài cú nhấp</h1>
    <p class="lead">Thực đơn đa dạng, đặt trước rồi nhận tại quầy hoặc giao tận nơi, không phải xếp hàng chờ.</p>
    <form class="hero-search" method="get" action="${ctx}/menu">
      <input name="keyword" placeholder="Bạn muốn ăn gì hôm nay? Ví dụ: bún chả, trà đào..." aria-label="Tìm món ăn">
      <button class="btn">Tìm món</button>
    </form>
    <div class="hero-stats">
      <div><b>${dishCount}</b><span>món đang bán</span></div>
      <div><b>${fn:length(categories)}</b><span>nhóm món</span></div>
      <div><b>6h30 - 19h</b><span>giờ mở cửa</span></div>
    </div>
  </div>
  <c:if test="${not empty featured}">
    <div class="hero-feature">
      <span class="pill">Món được yêu thích</span>
      <a class="thumb tone${featured.categoryId % 4}" href="${ctx}/dish?id=${featured.id}">
        <c:choose>
          <c:when test="${not empty featured.image}"><img src="${fn:startsWith(featured.image, 'http') ? '' : uploads}${featured.image}" referrerpolicy="no-referrer" alt="<c:out value='${featured.name}'/>"></c:when>
          <c:otherwise><span class="noimg">${featured.icon}</span></c:otherwise>
        </c:choose>
      </a>
      <h3><c:out value="${featured.name}"/></h3>
      <p class="desc"><c:out value="${featured.shortDescription}"/></p>
      <div class="price-row">
        <span class="price"><fmt:formatNumber value="${featured.price}" pattern="#,##0"/>đ</span>
        <a class="btn sm" href="${ctx}/dish?id=${featured.id}">Xem món</a>
      </div>
    </div>
  </c:if>
</section>

<%-- 2. Chọn nhanh theo nhóm món --%>
<div class="chips">
  <a class="chip" href="${ctx}/menu">Tất cả món</a>
  <c:forEach var="c" items="${categories}"><a class="chip" href="${ctx}/menu?categoryId=${c.id}">${c.icon} <c:out value="${c.name}"/></a></c:forEach>
</div>

<%-- 3. Điểm nổi bật của dịch vụ --%>
<div class="features">
  <div class="feature"><span class="ic">⚡</span><div><b>Đặt món nhanh</b><span>Chọn món, thêm giỏ, đặt trong vài bước</span></div></div>
  <div class="feature"><span class="ic">🛍</span><div><b>Nhận tại quầy hoặc giao tận nơi</b><span>Tự chọn cách nhận phù hợp với bạn</span></div></div>
  <div class="feature"><span class="ic">💳</span><div><b>Thanh toán linh hoạt</b><span>Tiền mặt, chuyển khoản hoặc ví điện tử</span></div></div>
  <div class="feature"><span class="ic">📋</span><div><b>Theo dõi đơn hàng</b><span>Xem trạng thái đơn ngay trên tài khoản</span></div></div>
</div>

<%-- 4. Món bán chạy (thẻ gọn: bấm + Thêm là vào giỏ) --%>
<c:set var="compact" value="${true}"/>
<div class="section-head"><h2>Món bán chạy</h2><a href="${ctx}/menu?sort=rating_desc">Xem tất cả →</a></div>
<div class="grid">
  <c:forEach var="d" items="${bestDishes}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach>
</div>

<%-- 5. Mỗi nhóm món một mục --%>
<c:forEach var="s" items="${sections}">
  <div class="section-head"><h2>${s.key.icon} <c:out value="${s.key.name}"/></h2><a href="${ctx}/menu?categoryId=${s.key.id}">Xem thêm →</a></div>
  <div class="grid">
    <c:forEach var="d" items="${s.value}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach>
  </div>
</c:forEach>

<%-- 6. Tin tức --%>
<div class="section-head"><h2>Tin tức mới</h2><a href="${ctx}/news">Tất cả tin →</a></div>
<div class="news-grid">
  <c:forEach var="n" items="${latestNews}">
    <a class="card news-card" href="${ctx}/news?id=${n.id}">
      <c:if test="${not empty n.image}"><img src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""></c:if>
      <span class="date"><fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy"/></span>
      <h3><c:out value="${n.title}"/></h3>
      <p><c:out value="${n.excerpt}"/></p>
      <span class="more">Đọc tiếp →</span>
    </a>
  </c:forEach>
</div>

<%-- 7. Kêu gọi hành động --%>
<div class="cta">
  <div><h2>Bạn cần hỗ trợ hoặc muốn làm việc cùng căn tin?</h2><p>Gửi liên hệ cho chúng tôi hoặc xem các vị trí đang tuyển dụng.</p></div>
  <div class="actions" style="margin:0"><a class="btn secondary" href="${ctx}/contact">Liên hệ</a><a class="btn" style="background:#2f9a67" href="${ctx}/jobs">Xem tuyển dụng</a></div>
</div>

<%@ include file="/WEB-INF/views/common/footer.jspf" %>
