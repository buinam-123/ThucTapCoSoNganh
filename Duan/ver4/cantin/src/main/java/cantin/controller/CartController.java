package cantin.controller;

import cantin.dao.CartDAO;
import cantin.dao.DishDAO;
import cantin.model.CartItem;
import cantin.model.Dish;
import cantin.util.Flash;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.Map;

/** UC: Quản lý giỏ hàng (giỏ lưu trong DB nên đăng xuất/đăng nhập lại vẫn còn). */
@WebServlet("/account/cart")
public class CartController extends BaseController {
    private final CartDAO cartDao = new CartDAO();
    private final DishDAO dishDao = new DishDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "confirmRemove": {
                Integer dishId = intOrNull(req, "dishId");
                if (dishId == null) { redirect(req, resp, "/account/cart"); return; }
                confirm(req, resp, "Bạn có chắc muốn xóa món này khỏi giỏ hàng?", "/account/cart",
                        Map.of("action", "remove", "dishId", String.valueOf(dishId)), "/account/cart");
                break;
            }
            case "confirmClear":
                confirm(req, resp, "Bạn có chắc muốn xóa tất cả món trong giỏ hàng?", "/account/cart",
                        Map.of("action", "clear"), "/account/cart");
                break;
            default:
                view(req, resp);
        }
    }

    private void view(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int uid = user(req).getId();
        List<CartItem> items = cartDao.list(uid);
        long total = 0;
        int qty = 0;
        boolean canCheckout = !items.isEmpty();
        for (CartItem i : items) {
            if (i.getDish().isAvailable()) { total += i.getSubtotal(); qty += i.getQuantity(); }   // món hết hàng không tính tiền
            if (!i.isOrderable()) canCheckout = false;
        }
        req.setAttribute("items", items);
        req.setAttribute("total", total);
        req.setAttribute("totalQty", qty);
        req.setAttribute("canCheckout", canCheckout);
        refreshCount(req, uid);
        render(req, resp, "cart/cart");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "add": add(req, resp); break;
            case "update": update(req, resp); break;
            case "remove": {
                Integer dishId = intOrNull(req, "dishId");
                if (dishId != null) cartDao.remove(user(req).getId(), dishId);
                Flash.success(req.getSession(), "Đã xóa món khỏi giỏ hàng");
                refreshCount(req, user(req).getId());
                redirect(req, resp, "/account/cart");
                break;
            }
            case "clear":
                cartDao.clear(user(req).getId());
                Flash.success(req.getSession(), "Giỏ hàng của bạn đang trống");
                refreshCount(req, user(req).getId());
                redirect(req, resp, "/account/cart");
                break;
            default:
                redirect(req, resp, "/account/cart");
        }
    }

    private void add(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int uid = user(req).getId();
        HttpSession s = req.getSession();
        String back = safeUrl(req, "back", "/menu");
        String q = p(req, "qty");
        Integer qty = q.isEmpty() ? Integer.valueOf(1) : Validator.toInt(q);
        if (qty == null || qty < 1) { Flash.error(s, "Số lượng không hợp lệ"); resp.sendRedirect(back); return; }

        Integer dishId = intOrNull(req, "dishId");
        Dish d = dishId == null ? null : dishDao.findById(dishId);
        if (d == null || !d.isAvailable()) {                       // rẽ nhánh 3
            Flash.error(s, "Món ăn hiện không thể đặt");
            resp.sendRedirect(back);
            return;
        }
        int have = cartDao.getQuantity(uid, d.getId());
        if (have + qty > d.getStock()) {                           // rẽ nhánh 4
            Flash.error(s, "Số lượng tối đa có thể đặt cho \"" + d.getName() + "\" là " + d.getStock()
                    + " (trong giỏ đã có " + have + ")");
            resp.sendRedirect(back);
            return;
        }
        cartDao.add(uid, d.getId(), qty);
        Flash.success(s, "Đã thêm vào giỏ hàng");
        refreshCount(req, uid);
        resp.sendRedirect(back);
    }

    private void update(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        int uid = user(req).getId();
        HttpSession s = req.getSession();
        Integer dishId = intOrNull(req, "dishId");
        if (dishId == null) { redirect(req, resp, "/account/cart"); return; }
        int current = cartDao.getQuantity(uid, dishId);

        Integer newQty;
        Integer delta = intOrNull(req, "delta");
        if (delta != null) newQty = current + delta;               // nút tăng / giảm
        else newQty = Validator.toInt(req.getParameter("qty"));    // nhập số lượng mới
        if (newQty == null || newQty < 0) {                        // rẽ nhánh 5
            Flash.error(s, "Số lượng không hợp lệ, giữ nguyên số lượng trước đó");
            redirect(req, resp, "/account/cart");
            return;
        }
        if (newQty == 0) {                                         // giảm về 0 = yêu cầu xóa món
            redirect(req, resp, "/account/cart?action=confirmRemove&dishId=" + dishId);
            return;
        }
        if (newQty > current) {                                    // chỉ kiểm tra tồn kho khi tăng
            Dish d = dishDao.findById(dishId);
            if (d == null || !d.isAvailable()) {
                Flash.error(s, "Món ăn hiện không thể đặt");
                redirect(req, resp, "/account/cart");
                return;
            }
            if (newQty > d.getStock()) {
                Flash.error(s, "Số lượng tối đa có thể đặt là " + d.getStock() + ", giữ nguyên số lượng trước đó");
                redirect(req, resp, "/account/cart");
                return;
            }
        }
        cartDao.setQuantity(uid, dishId, newQty);
        refreshCount(req, uid);
        redirect(req, resp, "/account/cart");                      // giỏ hàng tính lại tổng tiền ngay
    }

    private void refreshCount(HttpServletRequest req, int uid) {
        req.getSession().setAttribute("cartCount", cartDao.countQuantity(uid));
    }
}
