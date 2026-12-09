package cantin.controller;

import cantin.model.User;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Map;

/** Lớp cha của mọi Controller: các hàm tiện ích forward/redirect/đọc tham số. */
public abstract class BaseController extends HttpServlet {
    protected static final String VIEWS = "/WEB-INF/views/";

    /** Chuyển tiếp tới view JSP (Controller -> View). */
    protected void render(HttpServletRequest req, HttpServletResponse resp, String view) throws ServletException, IOException {
        req.getRequestDispatcher(VIEWS + view + ".jsp").forward(req, resp);
    }

    protected void redirect(HttpServletRequest req, HttpServletResponse resp, String path) throws IOException {
        resp.sendRedirect(req.getContextPath() + path);
    }

    /** Tham số dạng chuỗi đã trim, không bao giờ null. */
    protected String p(HttpServletRequest req, String name) {
        String v = req.getParameter(name);
        return v == null ? "" : v.trim();
    }

    protected Integer intOrNull(HttpServletRequest req, String name) { return Validator.toInt(req.getParameter(name)); }

    protected int intParam(HttpServletRequest req, String name, int def) {
        Integer v = intOrNull(req, name);
        return v == null ? def : v;
    }

    protected User user(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s == null ? null : (User) s.getAttribute("user");
    }

    protected void errors(HttpServletRequest req, List<String> errs) { req.setAttribute("errors", errs); }

    protected void error(HttpServletRequest req, String msg) { req.setAttribute("errors", List.of(msg)); }

    protected static String enc(String s) { return URLEncoder.encode(s, StandardCharsets.UTF_8); }

    /** URL đích lấy từ tham số (back/next), chỉ chấp nhận đường dẫn nội bộ để tránh open-redirect. */
    protected String safeUrl(HttpServletRequest req, String param, String defaultPath) {
        String b = req.getParameter(param);
        String ctx = req.getContextPath();
        if (b != null && b.startsWith(ctx + "/") && !b.startsWith("//") && !b.contains("\r") && !b.contains("\n")) return b;
        return ctx + defaultPath;
    }

    /** Hiển thị màn hình xác nhận chung (Đồng ý / Không đồng ý). */
    protected void confirm(HttpServletRequest req, HttpServletResponse resp, String message, String actionPath,
                           Map<String, String> fields, String cancelPath) throws ServletException, IOException {
        req.setAttribute("confirmMessage", message);
        req.setAttribute("confirmAction", req.getContextPath() + actionPath);
        req.setAttribute("confirmFields", fields);
        req.setAttribute("cancelUrl", req.getContextPath() + cancelPath);
        render(req, resp, "common/confirm");
    }
}
