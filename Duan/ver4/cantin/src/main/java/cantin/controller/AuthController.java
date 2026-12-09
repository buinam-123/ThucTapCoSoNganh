package cantin.controller;

import cantin.dao.CartDAO;
import cantin.dao.UserDAO;
import cantin.model.User;
import cantin.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/** Đăng nhập / đăng xuất (không có use case riêng nhưng là tiền điều kiện của nhiều use case). */
@WebServlet({"/login", "/logout"})
public class AuthController extends BaseController {
    private final UserDAO userDao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if ("/logout".equals(req.getServletPath())) {
            HttpSession s = req.getSession(false);
            if (s != null) s.invalidate();
            redirect(req, resp, "/home");
            return;
        }
        if (user(req) != null) { redirect(req, resp, "/home"); return; }
        render(req, resp, "auth/login");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String identity = p(req, "identity");
        String pw = req.getParameter("password") == null ? "" : req.getParameter("password");
        User u = identity.isEmpty() ? null : userDao.findByLogin(identity);
        if (u == null || !PasswordUtil.verify(pw, u.getPasswordHash())) {
            error(req, "Email/số điện thoại hoặc mật khẩu không đúng");
            render(req, resp, "auth/login");
            return;
        }
        if (u.isLocked()) {
            error(req, "Tài khoản của bạn đã bị khóa. Vui lòng liên hệ căn tin để được hỗ trợ.");
            render(req, resp, "auth/login");
            return;
        }
        u.setPasswordHash(null);
        HttpSession old = req.getSession(false);
        if (old != null) old.invalidate();                 // chống session fixation
        HttpSession s = req.getSession(true);
        s.setAttribute("user", u);
        s.setAttribute("cartCount", new CartDAO().countQuantity(u.getId()));
        resp.sendRedirect(safeUrl(req, "next", u.isAdmin() ? "/admin" : "/home"));
    }
}
