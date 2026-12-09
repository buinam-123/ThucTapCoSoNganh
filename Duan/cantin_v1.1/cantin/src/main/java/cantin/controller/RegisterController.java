package cantin.controller;

import cantin.dao.UserDAO;
import cantin.model.User;
import cantin.util.Flash;
import cantin.util.PasswordUtil;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** UC: Đăng ký. */
@WebServlet("/register")
public class RegisterController extends BaseController {
    private final UserDAO userDao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, "auth/register");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = p(req, "fullName"), email = p(req, "email").toLowerCase(), phone = p(req, "phone");
        String pw = req.getParameter("password") == null ? "" : req.getParameter("password");
        String pw2 = req.getParameter("confirm") == null ? "" : req.getParameter("confirm");

        List<String> errs = new ArrayList<>();
        if (name.isEmpty()) errs.add("Họ và tên không được để trống");
        if (!Validator.email(email)) errs.add("Email không đúng định dạng");
        if (!Validator.phone(phone)) errs.add("Số điện thoại không đúng định dạng (10-11 số, bắt đầu bằng 0)");
        if (pw.length() < 6) errs.add("Mật khẩu phải có ít nhất 6 ký tự");
        else if (!pw.equals(pw2)) errs.add("Mật khẩu nhập lại không khớp");
        if (!errs.isEmpty()) { errors(req, errs); render(req, resp, "auth/register"); return; }

        if (userDao.emailExists(email, 0) || userDao.phoneExists(phone, 0)) {
            error(req, "Tài khoản đã tồn tại");
            req.setAttribute("duplicate", true);       // JSP gợi ý Đăng nhập / Quên mật khẩu
            render(req, resp, "auth/register");
            return;
        }
        User u = new User();
        u.setFullName(name);
        u.setEmail(email);
        u.setPhone(phone);
        u.setPasswordHash(PasswordUtil.hash(pw));
        u.setRole(User.CUSTOMER);
        u.setStatus(User.ACTIVE);
        userDao.insert(u);
        Flash.success(req.getSession(), "Đăng ký thành công. Vui lòng đăng nhập.");
        redirect(req, resp, "/login");
    }
}
