<c:set var="pageTitle" value="Tuyển dụng"/>
<%@ include file="/WEB-INF/views/common/header.jspf" %>
<h1 class="h3 mb-3">Tuyển dụng</h1>
<c:choose>
  <c:when test="${empty jobs}"><div class="alert alert-light border">Hiện chưa có tin tuyển dụng.</div></c:when>
  <c:otherwise>
    <div class="card"><div class="table-responsive">
      <table class="table table-hover align-middle mb-0">
        <thead class="table-light"><tr><th>Vị trí tuyển dụng</th><th class="text-end">Mức lương</th><th>Hạn nộp hồ sơ</th></tr></thead>
        <tbody>
          <c:forEach var="j" items="${jobs}">
            <tr>
              <td><a class="link-success fw-medium" href="${ctx}/jobs?id=${j.id}"><c:out value="${j.position}"/></a></td>
              <td class="text-end text-nowrap"><fmt:formatNumber value="${j.salary}" pattern="#,##0"/>đ/tháng</td>
              <td class="text-nowrap"><fmt:formatDate value="${j.deadline}" pattern="dd/MM/yyyy"/> <c:if test="${j.expired}"><span class="badge text-bg-secondary">Hết hạn</span></c:if></td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div></div>
  </c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/common/footer.jspf" %>
