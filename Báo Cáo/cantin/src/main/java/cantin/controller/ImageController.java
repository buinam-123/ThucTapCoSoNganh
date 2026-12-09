package cantin.controller;

import cantin.util.ImageUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

/** Phục vụ ảnh upload từ thư mục ngoài webapp: /uploads/<tên-file>. */
@WebServlet("/uploads/*")
public class ImageController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getPathInfo();
        if (name == null || name.length() < 2) { resp.sendError(404); return; }
        name = name.substring(1);
        if (name.contains("/") || name.contains("\\") || name.contains("..")) { resp.sendError(404); return; }
        Path f = ImageUtil.dir().resolve(name).normalize();
        if (!Files.isRegularFile(f)) { resp.sendError(404); return; }
        String type = getServletContext().getMimeType(name);
        resp.setContentType(type != null ? type : "application/octet-stream");
        resp.setContentLengthLong(Files.size(f));
        resp.setHeader("Cache-Control", "public, max-age=86400");
        Files.copy(f, resp.getOutputStream());
    }
}
