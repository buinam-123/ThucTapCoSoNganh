package cantin.controller;

import cantin.dao.UserDAO;
import cantin.model.User;
import cantin.util.Flash;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** UC: Quản lý thông tin cá nhân. */
@WebServlet("/account/profile")
public class ProfileController extends BaseController {
    private final UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("u", dao.findById(user(req).getId()));
        render(req, resp, "profile/profile");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User cur = user(req);
        User u = new User();
        u.setId(cur.getId());
        u.setFullName(p(req, "fullName"));
        u.setEmail(p(req, "email").toLowerCase());
        u.setPhone(p(req, "phone"));
        u.setAddress(p(req, "address"));

        List<String> errs = new ArrayList<>();
        if (u.getFullName().isEmpty()) errs.add("Họ và tên không được để trống");
        if (!Validator.email(u.getEmail())) errs.add("Email không đúng định dạng");
        if (!Validator.phone(u.getPhone())) errs.add("Số điện thoại không đúng định dạng");
        if (errs.isEmpty()) {
            if (dao.emailExists(u.getEmail(), u.getId())) errs.add("Email đã được sử dụng bởi tài khoản khác");
            if (dao.phoneExists(u.getPhone(), u.getId())) errs.add("Số điện thoại đã được sử dụng bởi tài khoản khác");
        }
        if (!errs.isEmpty()) { errors(req, errs); req.setAttribute("u", u); render(req, resp, "profile/profile"); return; }

        dao.updateProfile(u);
        User fresh = dao.findById(u.getId());
        fresh.setPasswordHash(null);
        req.getSession().setAttribute("user", fresh);          // cập nhật tên hiển thị trên menu
        Flash.success(req.getSession(), "Cập nhật thành công");
        redirect(req, resp, "/account/profile");
    }
}
