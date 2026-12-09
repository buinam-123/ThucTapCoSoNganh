<%@ page isErrorPage="true" %>
<c:set var="pageTitle" value="Có lỗi xảy ra"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="text-center py-5">
  <h1 class="h3">Có lỗi xảy ra</h1>
  <p class="text-body-secondary mb-4">
    <c:choose>
      <c:when test="${pageContext.errorData.statusCode == 404}">Trang bạn tìm không tồn tại.</c:when>
      <c:when test="${pageContext.errorData.statusCode == 403}">Bạn không có quyền truy cập chức năng này.</c:when>
      <c:otherwise>Hệ thống gặp sự cố, không thể truy xuất hoặc lưu dữ liệu. Vui lòng thử lại sau.</c:otherwise>
    </c:choose>
  </p>
  <a class="btn btn-success" href="${ctx}/home">Về trang chủ</a>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
