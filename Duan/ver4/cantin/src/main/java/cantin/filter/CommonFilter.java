package cantin.filter;

import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import java.io.IOException;

/** Đặt UTF-8 và lưu URL hiện tại (backUrl) để form "Thêm vào giỏ" quay lại đúng trang. */
public class CommonFilter implements Filter {
    @Override
    public void doFilter(ServletRequest req, ServletResponse resp, FilterChain chain) throws IOException, ServletException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        if (req instanceof HttpServletRequest h && "GET".equals(h.getMethod())) {
            String q = h.getQueryString();
            h.setAttribute("backUrl", h.getRequestURI() + (q == null ? "" : "?" + q));
        }
        chain.doFilter(req, resp);
    }
}
