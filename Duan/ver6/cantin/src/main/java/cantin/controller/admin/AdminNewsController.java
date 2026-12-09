package cantin.controller.admin;

import cantin.controller.BaseController;
import cantin.dao.NewsDAO;
import cantin.model.News;
import cantin.util.Flash;
import cantin.util.ImageUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** UC: Quản lý tin tức. Ngày đăng và người đăng được hệ thống tự ghi nhận. */
@WebServlet("/admin/news")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 6 * 1024 * 1024)
public class AdminNewsController extends BaseController {
    private final NewsDAO dao = new NewsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "new": form(req, resp, new News()); break;
            case "edit": {
                News n = load(req, resp);
                if (n != null) form(req, resp, n);
                break;
            }
            case "confirmDelete": {
                News n = load(req, resp);
                if (n != null) confirm(req, resp, "Bạn có chắc muốn xóa bài \"" + n.getTitle() + "\"?", "/admin/news",
                        Map.of("action", "delete", "id", String.valueOf(n.getId())), "/admin/news");
                break;
            }
            default:
                req.setAttribute("pg", dao.page(intParam(req, "page", 1), 10));
                req.setAttribute("pageBase", req.getContextPath() + "/admin/news?");
                render(req, resp, "admin/news/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "create": save(req, resp, true); break;
            case "update": save(req, resp, false); break;
            case "delete": {
                Integer id = intOrNull(req, "id");
                News n = id == null ? null : dao.findById(id);
                if (n != null) { dao.delete(n.getId()); ImageUtil.delete(n.getImage()); }
                Flash.success(req.getSession(), "Đã xóa bài tin tức");
                redirect(req, resp, "/admin/news");
                break;
            }
            default: redirect(req, resp, "/admin/news");
        }
    }

    private News load(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        News n = id == null ? null : dao.findById(id);
        if (n == null) { Flash.error(req.getSession(), "Bài tin tức không tồn tại"); redirect(req, resp, "/admin/news"); }
        return n;
    }

    private void form(HttpServletRequest req, HttpServletResponse resp, News n) throws ServletException, IOException {
        req.setAttribute("n", n);
        render(req, resp, "admin/news/form");
    }

    private void save(HttpServletRequest req, HttpServletResponse resp, boolean create) throws ServletException, IOException {
        Part img = null;
        String imgErr = null;
        try { img = req.getPart("image"); } catch (IllegalStateException e) { imgErr = "Hình ảnh vượt quá dung lượng cho phép (5MB)"; }
        if (imgErr == null) imgErr = ImageUtil.check(img);

        News n = new News(), old = null;
        if (!create) {
            Integer id = intOrNull(req, "id");
            old = id == null ? null : dao.findById(id);
            if (old == null) { Flash.error(req.getSession(), "Bài tin tức không tồn tại"); redirect(req, resp, "/admin/news"); return; }
            n.setId(old.getId());
            n.setImage(old.getImage());
        }
        n.setTitle(p(req, "title"));
        n.setContent(p(req, "content"));

        List<String> errs = new ArrayList<>();
        if (n.getTitle().isEmpty()) errs.add("Tiêu đề không được để trống");
        else if (n.getTitle().length() > 200) errs.add("Tiêu đề tối đa 200 ký tự");
        if (n.getContent().isEmpty()) errs.add("Nội dung không được để trống");
        if (imgErr != null) errs.add(imgErr);
        if (!errs.isEmpty()) { errors(req, errs); form(req, resp, n); return; }

        String saved = ImageUtil.save(img);
        if (saved != null) n.setImage(saved);
        if (create) { n.setAuthorId(user(req).getId()); dao.insert(n); }
        else { dao.update(n); if (saved != null) ImageUtil.delete(old.getImage()); }
        Flash.success(req.getSession(), create ? "Đã đăng bài tin tức" : "Đã cập nhật bài tin tức");
        redirect(req, resp, "/admin/news");
    }
}
