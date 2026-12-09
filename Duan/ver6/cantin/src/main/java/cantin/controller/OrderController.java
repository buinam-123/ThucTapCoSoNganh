package cantin.controller;

import cantin.dao.OrderDAO;
import cantin.model.Order;
import cantin.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/** UC: Xem đơn hàng (của chính khách hàng đang đăng nhập). */
@WebServlet("/account/orders")
public class OrderController extends BaseController {
    private final OrderDAO dao = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int uid = user(req).getId();
        if (req.getParameter("id") == null) {
            req.setAttribute("orders", dao.findByUser(uid));
            render(req, resp, "order/list");
            return;
        }
        Integer id = intOrNull(req, "id");
        Order o = id == null ? null : dao.findByIdForUser(id, uid);    // không xem được đơn của người khác
        if (o == null) {
            Flash.error(req.getSession(), "Đơn hàng không tồn tại hoặc không thể hiển thị");
            redirect(req, resp, "/account/orders");
            return;
        }
        req.setAttribute("o", o);
        render(req, resp, "order/detail");
    }
}
