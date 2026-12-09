<c:set var="pageTitle" value="Xác nhận"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Xác nhận</h2>
  <p><c:out value="${confirmMessage}"/></p>
  <form method="post" action="<c:out value='${confirmAction}'/>">
    <c:forEach var="f" items="${confirmFields}"><input type="hidden" name="<c:out value='${f.key}'/>" value="<c:out value='${f.value}'/>"></c:forEach>
    <div class="actions">
      <button class="btn danger">Đồng ý</button>
      <a class="btn secondary" href="<c:out value='${cancelUrl}'/>">Không đồng ý</a>
    </div>
  </form>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
