<c:set var="pageTitle" value="Tin tức"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1 class="h3 mb-3">Tin tức</h1>
<c:choose>
  <c:when test="${pg.total == 0}"><div class="alert alert-light border">Hiện chưa có tin tức.</div></c:when>
  <c:otherwise>
    <div class="row g-3">
      <c:forEach var="n" items="${pg.items}">
        <div class="col-12">
          <div class="card">
            <div class="row g-0">
              <c:if test="${not empty n.image}">
                <div class="col-md-4 col-lg-3">
                  <a class="d-block ratio ratio-16x9 h-100" href="${ctx}/news?id=${n.id}"><img class="object-fit-cover rounded-start" src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""></a>
                </div>
              </c:if>
              <div class="col">
                <div class="card-body">
                  <div class="small text-body-secondary mb-1"><fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy"/></div>
                  <h2 class="h5"><a class="link-body-emphasis link-underline-opacity-0 link-underline-opacity-100-hover" href="${ctx}/news?id=${n.id}"><c:out value="${n.title}"/></a></h2>
                  <p class="text-body-secondary mb-0"><c:out value="${n.excerpt}"/></p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </c:forEach>
    </div>
    <%@ include file="/WEB-INF/views/common/pagination.jspf" %>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
