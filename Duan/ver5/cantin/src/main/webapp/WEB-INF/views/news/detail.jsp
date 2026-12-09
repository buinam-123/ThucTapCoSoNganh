<c:set var="pageTitle" value="${n.title}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<article class="card wide">
  <h1><c:out value="${n.title}"/></h1>
  <div class="muted">Đăng ngày <fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy HH:mm"/></div>
  <c:if test="${not empty n.image}"><p><img src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt="" style="max-width:100%;border-radius:8px"></p></c:if>
  <div class="pre"><c:out value="${n.content}"/></div>
  <div class="actions"><a class="btn secondary" href="${ctx}/news">Quay lại</a></div>
</article>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
