<c:set var="pageTitle" value="Tuyển dụng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h2>Tuyển dụng</h2>
<c:choose>
  <c:when test="${empty jobs}"><div class="card">Hiện chưa có tin tuyển dụng.</div></c:when>
  <c:otherwise>
    <div class="tbl-wrap"><table class="tbl">
      <tr><th>Vị trí tuyển dụng</th><th class="num">Mức lương</th><th>Hạn nộp hồ sơ</th></tr>
      <c:forEach var="j" items="${jobs}">
        <tr><td><a href="${ctx}/jobs?id=${j.id}"><c:out value="${j.position}"/></a></td>
          <td class="num"><fmt:formatNumber value="${j.salary}" pattern="#,##0"/>đ/tháng</td>
          <td><fmt:formatDate value="${j.deadline}" pattern="dd/MM/yyyy"/> <c:if test="${j.expired}"><span class="badge off">Hết hạn</span></c:if></td></tr>
      </c:forEach>
    </table></div>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
