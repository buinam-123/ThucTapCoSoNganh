<c:set var="pageTitle" value="${n.title}"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <article class="col-lg-9 col-xl-8">
    <nav aria-label="breadcrumb">
      <ol class="breadcrumb">
        <li class="breadcrumb-item"><a class="link-success" href="${ctx}/news">Tin tức</a></li>
        <li class="breadcrumb-item active" aria-current="page">Chi tiết</li>
      </ol>
    </nav>
    <h1 class="h2"><c:out value="${n.title}"/></h1>
    <p class="text-body-secondary">Đăng ngày <fmt:formatDate value="${n.postedAt}" pattern="dd/MM/yyyy HH:mm"/></p>
    <c:if test="${not empty n.image}"><img class="img-fluid rounded-3 mb-4" src="${fn:startsWith(n.image, 'http') ? '' : uploads}${n.image}" referrerpolicy="no-referrer" alt=""></c:if>
    <div class="mb-4" style="white-space:pre-line"><c:out value="${n.content}"/></div>
    <a class="btn btn-outline-secondary" href="${ctx}/news">Quay lại</a>
  </article>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
