<%@ page isErrorPage="true" %>
<c:set var="pageTitle" value="Có lỗi xảy ra"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<div class="card narrow">
  <h2>Có lỗi xảy ra</h2>
  <c:choose>
    <c:when test="${pageContext.errorData.statusCode == 404}"><p>Trang bạn tìm không tồn tại.</p></c:when>
    <c:when test="${pageContext.errorData.statusCode == 403}"><p>Bạn không có quyền truy cập chức năng này.</p></c:when>
    <c:otherwise><p>Hệ thống gặp sự cố, không thể truy xuất hoặc lưu dữ liệu. Vui lòng thử lại sau.</p></c:otherwise>
  </c:choose>
  <a class="btn" href="${ctx}/home">Về trang chủ</a>
</div>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
