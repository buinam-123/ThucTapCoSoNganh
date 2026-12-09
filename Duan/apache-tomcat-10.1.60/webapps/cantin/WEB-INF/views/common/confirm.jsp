<c:set var="pageTitle" value="Xác nhận"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="row justify-content-center">
  <div class="col-md-8 col-lg-5">
    <div class="card">
      <div class="card-body p-4">
        <h1 class="h4">Xác nhận</h1>
        <p class="mb-4"><c:out value="${confirmMessage}"/></p>
        <form method="post" action="<c:out value='${confirmAction}'/>" class="d-flex flex-wrap gap-2">
          <c:forEach var="f" items="${confirmFields}"><input type="hidden" name="<c:out value='${f.key}'/>" value="<c:out value='${f.value}'/>"></c:forEach>
          <button class="btn btn-danger">Đồng ý</button>
          <a class="btn btn-outline-secondary" href="<c:out value='${cancelUrl}'/>">Không đồng ý</a>
        </form>
      </div>
    </div>
  </div>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
