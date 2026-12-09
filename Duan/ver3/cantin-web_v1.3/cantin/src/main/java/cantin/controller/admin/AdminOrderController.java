package cantin.controller.admin;

import cantin.controller.BaseController;
import cantin.dao.BusinessException;
import cantin.dao.OrderDAO;
import cantin.model.Order;
import cantin.util.Flash;
import cantin.util.MailUtil;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** UC: Quản lý đơn hàng (lọc, xem chi tiết, cập nhật trạng thái theo quy trình, hủy đơn hoàn kho). */
@WebServlet("/admin/orders")
public class AdminOrderController extends BaseController {
    private final OrderDAO dao = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "detail": {
                Order o = load(req, resp);
                if (o != null) showDetail(req, resp, o);
                break;
            }
            case "confirmCancel": {
                Order o = load(req, resp);
                if (o != null) confirm(req, resp, "Bạn có chắc muốn hủy đơn " + o.getCode() + "? Số lượng món sẽ được hoàn lại kho.",
                        "/admin/orders", Map.of("action", "cancel", "id", String.valueOf(o.getId())),
                        "/admin/orders?action=detail&id=" + o.getId());
                break;
            }
            default: list(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "updateStatus": updateStatus(req, resp); break;
            case "cancel": cancel(req, resp); break;
            default: redirect(req, resp, "/admin/orders");
        }
    }

    private void list(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String status = p(req, "status"), fromS = p(req, "from"), toS = p(req, "to");
        LocalDate from = fromS.isEmpty() ? null : Validator.toDate(fromS);
        LocalDate to = toS.isEmpty() ? null : Validator.toDate(toS);
        List<String> errs = new ArrayList<>();
        if (!fromS.isEmpty() && from == null) errs.add("Ngày bắt đầu không hợp lệ");
        if (!toS.isEmpty() && to == null) errs.add("Ngày kết thúc không hợp lệ");
        if (from != null && to != null && from.isAfter(to)) { errs.add("Ngày bắt đầu phải trước ngày kết thúc"); from = null; to = null; }
        if (!errs.isEmpty()) errors(req, errs);
        if (!Order.ALL_STATUSES.contains(status)) status = "";

        StringBuilder qs = new StringBuilder();
        if (!status.isEmpty()) qs.append("status=").append(enc(status)).append('&');
        if (from != null) qs.append("from=").append(from).append('&');
        if (to != null) qs.append("to=").append(to).append('&');
        req.setAttribute("pg", dao.search(status, from == null ? null : Date.valueOf(from), to == null ? null : Date.valueOf(to),
                intParam(req, "page", 1), 10));
        req.setAttribute("pageBase", req.getContextPath() + "/admin/orders?" + qs);
        req.setAttribute("statuses", Order.ALL_STATUSES);
        render(req, resp, "admin/order/list");
    }

    private Order load(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        Order o = id == null ? null : dao.findById(id);
        if (o == null) { Flash.error(req.getSession(), "Đơn hàng không tồn tại"); redirect(req, resp, "/admin/orders"); }
        return o;
    }

    private void showDetail(HttpServletRequest req, HttpServletResponse resp, Order o) throws ServletException, IOException {
        req.setAttribute("o", o);
        req.setAttribute("statuses", Order.FLOW);
        render(req, resp, "admin/order/detail");
    }

    private void updateStatus(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Order o = load(req, resp);
        if (o == null) return;
        String target = p(req, "status");
        if (o.isFinished()) {
            error(req, "Đơn hàng đang ở trạng thái \"" + o.getStatus() + "\", không thể cập nhật thêm");
            showDetail(req, resp, o);
            return;
        }
        if (!target.equals(o.getNextStatus())) {                    // rẽ nhánh 1: sai quy trình
            error(req, "Trạng thái không phù hợp với quy trình xử lý. Từ \"" + o.getStatus() + "\" chỉ được chuyển sang \""
                    + o.getNextStatus() + "\" (hoặc hủy đơn).");
            showDetail(req, resp, o);
            return;
        }
        if (!dao.updateStatus(o.getId(), o.getStatus(), target)) {
            error(req, "Đơn hàng vừa được người khác cập nhật, vui lòng tải lại trang");
            showDetail(req, resp, dao.findById(o.getId()));
            return;
        }
        MailUtil.send(o.getCustomerEmail(), "Đơn hàng " + o.getCode() + " đã chuyển sang: " + target,
                "Xin chào " + o.getCustomerName() + ",\nĐơn hàng " + o.getCode() + " của bạn hiện ở trạng thái: " + target + ".");
        Flash.success(req.getSession(), "Đã cập nhật trạng thái đơn " + o.getCode() + " thành \"" + target + "\"");
        redirect(req, resp, "/admin/orders");
    }

    private void cancel(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        Order o = id == null ? null : dao.findById(id);
        if (o == null) { Flash.error(req.getSession(), "Đơn hàng không tồn tại"); redirect(req, resp, "/admin/orders"); return; }
        try {
            dao.cancel(o.getId());
        } catch (BusinessException e) {                              // rẽ nhánh 3: đơn đã hoàn thành
            Flash.error(req.getSession(), e.getMessage());
            redirect(req, resp, "/admin/orders?action=detail&id=" + o.getId());
            return;
        }
        MailUtil.send(o.getCustomerEmail(), "Đơn hàng " + o.getCode() + " đã bị hủy",
                "Xin chào " + o.getCustomerName() + ",\nĐơn hàng " + o.getCode() + " của bạn đã bị hủy. Vui lòng liên hệ căn tin nếu cần hỗ trợ.");
        Flash.success(req.getSession(), "Đã hủy đơn " + o.getCode() + " và hoàn lại số lượng món vào kho");
        redirect(req, resp, "/admin/orders");
    }
}
