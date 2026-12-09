<c:set var="pageTitle" value="Tin tức"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h2>Tin tức</h2>
<c:choose>
  <c:when test="${pg.total == 0}"><div class="card">Hiện chưa có tin tức.</div></c:when>
  <c:otherwise>
    <c:forEach var="n" items="${pg.items}">
      <div class="card news-item">
        <c:if test="${not empty n.image}"><a class="pic" href="${ctx}/news?id=${n.id}"><img src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""></a></c:if>
        <div>
          <h3><a href="${ctx}/news?id=${n.id}"><c:out value="${n.title}"/></a></h3>
          <div class="muted"><fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy"/></div>
          <p><c:out value="${n.excerpt}"/></p>
        </div>
      </div>
    </c:forEach>
    <%@ include file="/WEB-INF/views/common/pagination.jspf" %>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
