package cantin.controller;

import cantin.dao.JobDAO;
import cantin.model.Job;
import cantin.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/** UC: Xem tuyển dụng (danh sách + chi tiết). */
@WebServlet("/jobs")
public class JobController extends BaseController {
    private final JobDAO dao = new JobDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (req.getParameter("id") == null) {
            req.setAttribute("jobs", dao.findAll());
            render(req, resp, "job/list");
            return;
        }
        Integer id = intOrNull(req, "id");
        Job j = id == null ? null : dao.findById(id);
        if (j == null) {
            Flash.error(req.getSession(), "Tin tuyển dụng không tồn tại hoặc đã bị xóa");
            redirect(req, resp, "/jobs");
            return;
        }
        req.setAttribute("j", j);
        render(req, resp, "job/detail");
    }
}
