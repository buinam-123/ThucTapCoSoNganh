<c:set var="pageTitle" value="Trang chủ"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<section class="hero">
  <h1>Ăn ngon giữa giờ học, đặt món chỉ vài cú nhấp</h1>
  <p>Xem thực đơn, đặt món trực tuyến rồi nhận tại quầy hoặc cho căn tin giao tận nơi.</p>
  <a class="btn secondary" href="${ctx}/menu">Xem thực đơn</a>
</section>
<h2>Món bán chạy</h2>
<div class="grid">
  <c:forEach var="d" items="${bestDishes}"><%@ include file="/WEB-INF/views/dish/_card.jspf" %></c:forEach>
</div>
<h2>Tin tức mới</h2>
<c:forEach var="n" items="${latestNews}">
  <div class="card" style="margin-bottom:10px">
    <h3><a href="${ctx}/news?id=${n.id}"><c:out value="${n.title}"/></a></h3>
    <div class="muted"><fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy"/></div>
    <p style="margin:6px 0 0"><c:out value="${n.excerpt}"/></p>
  </div>
</c:forEach>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
