package cantin.controller;

import cantin.dao.NewsDAO;
import cantin.model.News;
import cantin.util.Flash;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

/** UC: Xem tin tức (danh sách phân trang + chi tiết). */
@WebServlet("/news")
public class NewsController extends BaseController {
    private final NewsDAO dao = new NewsDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (req.getParameter("id") == null) {
            req.setAttribute("pg", dao.page(intParam(req, "page", 1), 6));
            req.setAttribute("pageBase", req.getContextPath() + "/news?");
            render(req, resp, "news/list");
            return;
        }
        Integer id = intOrNull(req, "id");
        News n = id == null ? null : dao.findById(id);
        if (n == null) {
            Flash.error(req.getSession(), "Bài viết không tồn tại");
            redirect(req, resp, "/news");
            return;
        }
        req.setAttribute("n", n);
        render(req, resp, "news/detail");
    }
}
