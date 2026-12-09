package cantin.controller;

import cantin.dao.OrderDAO;
import cantin.model.Order;
import cantin.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/**
 * Cổng thanh toán GIẢ LẬP cho chuyển khoản / ví điện tử (đồ án không tích hợp cổng thật).
 * Thất bại: đơn giữ "Chưa thanh toán" và cho thử lại (rẽ nhánh 2 của UC Đặt hàng).
 */
@WebServlet("/account/payment")
public class PaymentController extends BaseController {
    private final OrderDAO orderDao = new OrderDAO();

    private Order load(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        Order o = id == null ? null : orderDao.findByIdForUser(id, user(req).getId());
        if (o == null) {
            Flash.error(req.getSession(), "Đơn hàng không tồn tại");
            redirect(req, resp, "/account/orders");
            return null;
        }
        if (!o.isPayable()) {
            Flash.info(req.getSession(), "Đơn hàng này không cần thanh toán thêm");
            redirect(req, resp, "/account/orders?id=" + o.getId());
            return null;
        }
        return o;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Order o = load(req, resp);
        if (o == null) return;
        req.setAttribute("o", o);
        render(req, resp, "order/payment");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Order o = load(req, resp);
        if (o == null) return;
        if ("success".equals(p(req, "result"))) {
            orderDao.markPaid(o.getId());
            Flash.success(req.getSession(), "Thanh toán thành công. Đặt hàng thành công! Mã đơn hàng: " + o.getCode());
            redirect(req, resp, "/account/orders?id=" + o.getId());
        } else {
            Flash.error(req.getSession(), "Thanh toán thất bại. Đơn hàng được giữ ở trạng thái \"Chưa thanh toán\", bạn có thể thử lại.");
            redirect(req, resp, "/account/payment?id=" + o.getId());
        }
    }
}
