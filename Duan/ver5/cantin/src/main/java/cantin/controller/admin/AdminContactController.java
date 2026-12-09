package cantin.controller.admin;

import cantin.controller.BaseController;
import cantin.dao.ContactDAO;
import cantin.model.Contact;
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

/** UC: Quản lý liên hệ (tìm kiếm/lọc, xem chi tiết, phản hồi qua email, xóa). */
@WebServlet("/admin/contacts")
public class AdminContactController extends BaseController {
    private final ContactDAO dao = new ContactDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "detail": {
                Contact c = load(req, resp);
                if (c == null) break;
                if (Contact.UNREAD.equals(c.getStatus())) { dao.markRead(c.getId()); c.setStatus(Contact.READ); }
                req.setAttribute("c", c);
                render(req, resp, "admin/contact/detail");
                break;
            }
            case "confirmDelete": {
                Contact c = load(req, resp);
                if (c != null) confirm(req, resp, "Bạn có chắc muốn xóa liên hệ " + c.getCode() + " của " + c.getFullName() + "?",
                        "/admin/contacts", Map.of("action", "delete", "id", String.valueOf(c.getId())), "/admin/contacts");
                break;
            }
            default: list(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "reply": reply(req, resp); break;
            case "delete": {
                Integer id = intOrNull(req, "id");
                if (id != null) dao.delete(id);
                Flash.success(req.getSession(), "Đã xóa liên hệ");
                redirect(req, resp, "/admin/contacts");
                break;
            }
            default: redirect(req, resp, "/admin/contacts");
        }
    }

    private void list(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String kw = p(req, "keyword"), status = p(req, "status"), fromS = p(req, "from"), toS = p(req, "to");
        LocalDate from = fromS.isEmpty() ? null : Validator.toDate(fromS);
        LocalDate to = toS.isEmpty() ? null : Validator.toDate(toS);
        List<String> errs = new ArrayList<>();
        if (!fromS.isEmpty() && from == null) errs.add("Ngày bắt đầu không hợp lệ");
        if (!toS.isEmpty() && to == null) errs.add("Ngày kết thúc không hợp lệ");
        if (from != null && to != null && from.isAfter(to)) { errs.add("Ngày bắt đầu phải trước ngày kết thúc"); from = null; to = null; }
        if (!errs.isEmpty()) errors(req, errs);
        if (!Contact.ALL_STATUSES.contains(status)) status = "";

        StringBuilder qs = new StringBuilder();
        if (!kw.isEmpty()) qs.append("keyword=").append(enc(kw)).append('&');
        if (!status.isEmpty()) qs.append("status=").append(enc(status)).append('&');
        if (from != null) qs.append("from=").append(from).append('&');
        if (to != null) qs.append("to=").append(to).append('&');
        req.setAttribute("pg", dao.search(kw, status, from == null ? null : Date.valueOf(from), to == null ? null : Date.valueOf(to),
                intParam(req, "page", 1), 10));
        req.setAttribute("pageBase", req.getContextPath() + "/admin/contacts?" + qs);
        req.setAttribute("statuses", Contact.ALL_STATUSES);
        render(req, resp, "admin/contact/list");
    }

    private Contact load(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        Contact c = id == null ? null : dao.findById(id);
        if (c == null) { Flash.error(req.getSession(), "Liên hệ không tồn tại"); redirect(req, resp, "/admin/contacts"); }
        return c;
    }

    private void reply(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Contact c = load(req, resp);
        if (c == null) return;
        String text = p(req, "reply");
        req.setAttribute("c", c);
        if (text.isEmpty()) {                                         // rẽ nhánh 2
            error(req, "Nội dung phản hồi không được để trống");
            render(req, resp, "admin/contact/detail");
            return;
        }
        // Gửi mail trước: nếu lỗi thì giữ nguyên trạng thái để quản trị thử gửi lại (rẽ nhánh 3)
        boolean sent = MailUtil.send(c.getEmail(), "Phản hồi liên hệ: " + c.getSubject(),
                "Xin chào " + c.getFullName() + ",\n\n" + text + "\n\nTrân trọng,\nCăn tin");
        if (!sent) {
            error(req, "Không gửi được email phản hồi tới " + c.getEmail() + ". Trạng thái liên hệ được giữ nguyên, vui lòng thử gửi lại.");
            req.setAttribute("draft", text);
            render(req, resp, "admin/contact/detail");
            return;
        }
        dao.saveReply(c.getId(), text, user(req).getId());
        Flash.success(req.getSession(), "Đã gửi phản hồi tới " + c.getEmail());
        redirect(req, resp, "/admin/contacts");
    }
}
