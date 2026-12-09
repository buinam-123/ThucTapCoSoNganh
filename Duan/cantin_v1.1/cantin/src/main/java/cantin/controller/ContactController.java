package cantin.controller;

import cantin.dao.ContactDAO;
import cantin.model.Contact;
import cantin.model.User;
import cantin.util.Flash;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** UC: Liên hệ (khách vãng lai hoặc khách hàng). */
@WebServlet("/contact")
public class ContactController extends BaseController {
    private final ContactDAO dao = new ContactDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        render(req, resp, "contact/form");           // đã đăng nhập: JSP tự điền sẵn từ session
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Contact c = new Contact();
        c.setFullName(p(req, "fullName"));
        c.setEmail(p(req, "email"));
        c.setPhone(p(req, "phone"));
        c.setSubject(p(req, "subject"));
        c.setMessage(p(req, "message"));

        List<String> errs = new ArrayList<>();
        if (c.getFullName().isEmpty()) errs.add("Họ và tên: không được để trống");
        if (c.getEmail().isEmpty()) errs.add("Email: không được để trống");
        else if (!Validator.email(c.getEmail())) errs.add("Email: không đúng định dạng");
        if (!c.getPhone().isEmpty() && !Validator.phone(c.getPhone())) errs.add("Số điện thoại: không đúng định dạng");
        if (c.getSubject().isEmpty()) errs.add("Chủ đề: không được để trống");
        if (c.getMessage().isEmpty()) errs.add("Nội dung: không được để trống");
        else if (c.getMessage().length() > 1000) errs.add("Nội dung: tối đa 1000 ký tự");
        if (!errs.isEmpty()) { errors(req, errs); render(req, resp, "contact/form"); return; }

        User u = user(req);
        c.setUserId(u == null ? null : u.getId());
        if (c.getPhone().isEmpty()) c.setPhone(null);
        dao.insert(c);
        Flash.success(req.getSession(), "Gửi liên hệ thành công, chúng tôi sẽ phản hồi trong thời gian sớm nhất");
        redirect(req, resp, "/contact");              // quay lại form đã làm trống
    }
}
