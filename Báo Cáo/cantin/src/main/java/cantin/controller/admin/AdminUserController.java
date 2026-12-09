package cantin.controller.admin;

import cantin.controller.BaseController;
import cantin.dao.UserDAO;
import cantin.model.User;
import cantin.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Map;

/** UC: Quản lý tài khoản khách hàng (tìm kiếm, xem, khóa/mở khóa, xóa). */
@WebServlet("/admin/users")
public class AdminUserController extends BaseController {
    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "detail": {
                User u = load(req, resp);
                if (u != null) { req.setAttribute("u", u); render(req, resp, "admin/user/detail"); }
                break;
            }
            case "confirmLock": {
                User u = load(req, resp);
                if (u != null) {
                    String verb = u.isLocked() ? "mở khóa" : "khóa";
                    confirm(req, resp, "Bạn có chắc muốn " + verb + " tài khoản " + u.getFullName() + " (" + u.getEmail() + ")?",
                            "/admin/users", Map.of("action", "toggleLock", "id", String.valueOf(u.getId())), "/admin/users");
                }
                break;
            }
            case "confirmDelete": {
                User u = load(req, resp);
                if (u == null) break;
                if (u.getOrderCount() > 0) {                          // rẽ nhánh 3: đề xuất khóa thay vì xóa
                    if (u.isLocked()) {
                        Flash.error(req.getSession(), "Tài khoản đã có đơn hàng nên không thể xóa (tài khoản này đang bị khóa)");
                        redirect(req, resp, "/admin/users");
                    } else {
                        confirm(req, resp, "Cảnh báo: tài khoản này đã có " + u.getOrderCount() + " đơn hàng liên quan nên không thể xóa "
                                + "(để bảo toàn lịch sử đơn hàng). Bạn có muốn KHÓA tài khoản thay thế không?",
                                "/admin/users", Map.of("action", "toggleLock", "id", String.valueOf(u.getId())), "/admin/users");
                    }
                } else {
                    confirm(req, resp, "Bạn có chắc muốn xóa tài khoản " + u.getFullName() + " (" + u.getEmail() + ")?",
                            "/admin/users", Map.of("action", "delete", "id", String.valueOf(u.getId())), "/admin/users");
                }
                break;
            }
            default: {
                String kw = p(req, "keyword");
                req.setAttribute("pg", dao.searchCustomers(kw, intParam(req, "page", 1), 10));
                req.setAttribute("pageBase", req.getContextPath() + "/admin/users?" + (kw.isEmpty() ? "" : "keyword=" + enc(kw) + "&"));
                render(req, resp, "admin/user/list");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer id = intOrNull(req, "id");
        User u = id == null ? null : dao.findById(id);
        if (u == null || u.isAdmin()) {
            Flash.error(req.getSession(), "Tài khoản không tồn tại");
        } else if ("toggleLock".equals(p(req, "action"))) {
            dao.setStatus(u.getId(), u.isLocked() ? User.ACTIVE : User.LOCKED);
            Flash.success(req.getSession(), (u.isLocked() ? "Đã mở khóa" : "Đã khóa") + " tài khoản " + u.getEmail());
        } else if ("delete".equals(p(req, "action"))) {
            if (u.getOrderCount() > 0) {
                Flash.error(req.getSession(), "Tài khoản đã có đơn hàng liên quan, hãy khóa thay vì xóa");
            } else {
                dao.delete(u.getId());
                Flash.success(req.getSession(), "Đã xóa tài khoản " + u.getEmail());
            }
        }
        redirect(req, resp, "/admin/users");
    }

    private User load(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        User u = id == null ? null : dao.findById(id);
        if (u == null || u.isAdmin()) {
            Flash.error(req.getSession(), "Tài khoản không tồn tại");
            redirect(req, resp, "/admin/users");
            return null;
        }
        return u;
    }
}
