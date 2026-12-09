package cantin.filter;

import cantin.util.Flash;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

/** Chặn /account/* nếu chưa đăng nhập (giỏ hàng, đặt hàng, đơn hàng, thông tin cá nhân). */
public class AuthFilter implements Filter {
    @Override
    public void doFilter(ServletRequest rq, ServletResponse rs, FilterChain chain) throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) rq;
        HttpServletResponse resp = (HttpServletResponse) rs;
        HttpSession s = req.getSession(false);
        if (s != null && s.getAttribute("user") != null) {
            chain.doFilter(rq, rs);
            return;
        }
        Flash.info(req.getSession(), "Vui lòng đăng nhập để tiếp tục");
        String next = "";
        if ("GET".equals(req.getMethod())) {
            String q = req.getQueryString();
            next = "?next=" + URLEncoder.encode(req.getRequestURI() + (q == null ? "" : "?" + q), StandardCharsets.UTF_8);
        }
        resp.sendRedirect(req.getContextPath() + "/login" + next);
    }
}
