package cantin.filter;

import cantin.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

/** Chỉ cho vai trò quản trị / chủ hệ thống vào /admin/*. */
public class AdminFilter implements Filter {
    @Override
    public void doFilter(ServletRequest rq, ServletResponse rs, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) rq;
        HttpServletResponse resp = (HttpServletResponse) rs;
        HttpSession s = req.getSession(false);
        User u = s == null ? null : (User) s.getAttribute("user");
        if (u == null) {
            String q = req.getQueryString();
            String next = "GET".equals(req.getMethod())
                    ? "?next=" + URLEncoder.encode(req.getRequestURI() + (q == null ? "" : "?" + q), StandardCharsets.UTF_8) : "";
            resp.sendRedirect(req.getContextPath() + "/login" + next);
        } else if (!u.isAdmin()) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
        } else {
            chain.doFilter(rq, rs);
        }
    }
}
