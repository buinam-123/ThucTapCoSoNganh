package cantin.controller;

import cantin.dao.BusinessException;
import cantin.dao.CartDAO;
import cantin.dao.OrderDAO;
import cantin.model.CartItem;
import cantin.model.Order;
import cantin.model.OrderItem;
import cantin.model.User;
import cantin.util.Flash;
import cantin.util.MailUtil;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** UC: Đặt hàng. */
@WebServlet("/account/checkout")
public class CheckoutController extends BaseController {
    public static final long DELIVERY_FEE = 15000;
    private final CartDAO cartDao = new CartDAO();
    private final OrderDAO orderDao = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<CartItem> items = loadCart(req, resp);
        if (items != null) show(req, resp, items);
    }

    /** Tiền điều kiện: giỏ có món và mọi món đều đặt được. Nếu không, quay về giỏ hàng. */
    private List<CartItem> loadCart(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        List<CartItem> items = cartDao.list(user(req).getId());
        if (items.isEmpty()) {
            Flash.error(req.getSession(), "Giỏ hàng của bạn đang trống");
            redirect(req, resp, "/account/cart");
            return null;
        }
        for (CartItem i : items) {
            if (!i.isOrderable()) {
                Flash.error(req.getSession(), "Giỏ hàng có món đã hết hàng/ngừng bán hoặc vượt số lượng còn lại. Vui lòng cập nhật giỏ hàng.");
                redirect(req, resp, "/account/cart");
                return null;
            }
        }
        return items;
    }

    private void show(HttpServletRequest req, HttpServletResponse resp, List<CartItem> items) throws ServletException, IOException {
        long subtotal = 0;
        for (CartItem i : items) subtotal += i.getSubtotal();
        req.setAttribute("items", items);
        req.setAttribute("subtotal", subtotal);
        req.setAttribute("deliveryFee", DELIVERY_FEE);
        render(req, resp, "cart/checkout");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<CartItem> items = loadCart(req, resp);
        if (items == null) return;
        User u = user(req);

        String type = p(req, "receiveType"), method = p(req, "paymentMethod");
        String name = p(req, "receiverName"), phone = p(req, "receiverPhone"), addr = p(req, "address");
        boolean delivery = Order.DELIVERY.equals(type);

        List<String> errs = new ArrayList<>();
        if (!delivery && !Order.PICKUP.equals(type)) errs.add("Vui lòng chọn hình thức nhận món");
        if (delivery) {
            if (name.isEmpty()) errs.add("Vui lòng nhập tên người nhận");
            if (!Validator.phone(phone)) errs.add("Số điện thoại người nhận không hợp lệ");
            if (addr.isEmpty()) errs.add("Vui lòng nhập địa chỉ giao hàng");
        }
        if (!List.of(Order.CASH, Order.TRANSFER, Order.EWALLET).contains(method)) errs.add("Vui lòng chọn phương thức thanh toán");
        if (!errs.isEmpty()) { errors(req, errs); show(req, resp, items); return; }

        if (!delivery) { name = u.getFullName(); phone = u.getPhone(); addr = ""; }
        try {
            Order o = orderDao.place(u.getId(), type, name, phone, addr, delivery ? DELIVERY_FEE : 0, method);
            req.getSession().setAttribute("cartCount", cartDao.countQuantity(u.getId()));
            MailUtil.send(u.getEmail(), "Xác nhận đơn hàng " + o.getCode(), mailBody(o));
            if (o.isOnlinePayment()) {
                Flash.info(req.getSession(), "Đơn hàng " + o.getCode() + " đã được tạo. Vui lòng hoàn tất thanh toán.");
                redirect(req, resp, "/account/payment?id=" + o.getId());
            } else {
                Flash.success(req.getSession(), "Đặt hàng thành công! Mã đơn hàng của bạn: " + o.getCode());
                redirect(req, resp, "/account/orders?id=" + o.getId());
            }
        } catch (BusinessException e) {                         // rẽ nhánh 1: món hết hàng
            Flash.error(req.getSession(), e.getMessage());
            redirect(req, resp, "/account/cart");
        }
    }

    private String mailBody(Order o) {
        StringBuilder sb = new StringBuilder("Cảm ơn bạn đã đặt hàng tại Căn tin.\nMã đơn hàng: " + o.getCode() + "\n\n");
        for (OrderItem i : o.getItems()) sb.append("- ").append(i.getDishName()).append(" x").append(i.getQuantity()).append("\n");
        return sb.append("\nPhí vận chuyển: ").append(o.getShippingFee()).append("đ\nTổng tiền: ").append(o.getTotal()).append("đ").toString();
    }
}
