package cantin.controller.admin;

import cantin.controller.BaseController;
import cantin.dao.JobDAO;
import cantin.model.Job;
import cantin.util.Flash;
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

/** UC: Quản lý tuyển dụng. */
@WebServlet("/admin/jobs")
public class AdminJobController extends BaseController {
    private final JobDAO dao = new JobDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "new": form(req, resp, new Job()); break;
            case "edit": {
                Job j = load(req, resp);
                if (j != null) form(req, resp, j);
                break;
            }
            case "confirmDelete": {
                Job j = load(req, resp);
                if (j != null) confirm(req, resp, "Bạn có chắc muốn xóa tin tuyển dụng \"" + j.getPosition() + "\"?", "/admin/jobs",
                        Map.of("action", "delete", "id", String.valueOf(j.getId())), "/admin/jobs");
                break;
            }
            default:
                req.setAttribute("jobs", dao.findAll());
                render(req, resp, "admin/job/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "create": save(req, resp, true); break;
            case "update": save(req, resp, false); break;
            case "delete": {
                Integer id = intOrNull(req, "id");
                if (id != null) dao.delete(id);
                Flash.success(req.getSession(), "Đã xóa tin tuyển dụng");
                redirect(req, resp, "/admin/jobs");
                break;
            }
            default: redirect(req, resp, "/admin/jobs");
        }
    }

    private Job load(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        Job j = id == null ? null : dao.findById(id);
        if (j == null) { Flash.error(req.getSession(), "Tin tuyển dụng không tồn tại"); redirect(req, resp, "/admin/jobs"); }
        return j;
    }

    private void form(HttpServletRequest req, HttpServletResponse resp, Job j) throws ServletException, IOException {
        req.setAttribute("j", j);
        render(req, resp, "admin/job/form");
    }

    private void save(HttpServletRequest req, HttpServletResponse resp, boolean create) throws ServletException, IOException {
        Job j = new Job();
        if (!create) {
            Integer id = intOrNull(req, "id");
            if (id == null || dao.findById(id) == null) { Flash.error(req.getSession(), "Tin tuyển dụng không tồn tại"); redirect(req, resp, "/admin/jobs"); return; }
            j.setId(id);
        }
        j.setPosition(p(req, "position"));
        j.setDescription(p(req, "description"));
        j.setRequirements(p(req, "requirements"));
        j.setContact(p(req, "contact"));

        List<String> errs = new ArrayList<>();
        if (j.getPosition().isEmpty()) errs.add("Vị trí tuyển dụng không được để trống");
        if (j.getDescription().isEmpty()) errs.add("Mô tả công việc không được để trống");
        if (j.getRequirements().isEmpty()) errs.add("Yêu cầu ứng viên không được để trống");
        if (j.getContact().isEmpty()) errs.add("Thông tin liên hệ không được để trống");
        Long salary = Validator.toLong(p(req, "salary"));
        if (salary == null || salary < 0) errs.add("Mức lương phải là số không âm (VNĐ/tháng)"); else j.setSalary(salary);
        Integer qty = Validator.toInt(p(req, "quantity"));
        if (qty == null || qty < 1) errs.add("Số lượng cần tuyển phải là số nguyên dương"); else j.setQuantity(qty);
        LocalDate dl = Validator.toDate(p(req, "deadline"));
        if (dl == null) errs.add("Hạn nộp hồ sơ không đúng định dạng ngày"); else j.setDeadline(Date.valueOf(dl));
        if (!errs.isEmpty()) { errors(req, errs); form(req, resp, j); return; }

        if (create) dao.insert(j); else dao.update(j);
        Flash.success(req.getSession(), create ? "Đã thêm tin tuyển dụng" : "Đã cập nhật tin tuyển dụng");
        redirect(req, resp, "/admin/jobs");
    }
}
