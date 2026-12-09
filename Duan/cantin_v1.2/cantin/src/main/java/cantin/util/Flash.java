package cantin.util;

import jakarta.servlet.http.HttpSession;

/** Thông báo "flash": lưu vào session, header.jspf hiển thị một lần rồi xóa. */
public final class Flash {
    private Flash() {}
    public static void success(HttpSession s, String msg) { s.setAttribute("flashSuccess", msg); }
    public static void error(HttpSession s, String msg)   { s.setAttribute("flashError", msg); }
    public static void info(HttpSession s, String msg)    { s.setAttribute("flashInfo", msg); }
}
