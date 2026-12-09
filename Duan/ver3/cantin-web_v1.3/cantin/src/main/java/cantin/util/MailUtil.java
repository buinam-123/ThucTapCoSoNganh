package cantin.util;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;

/**
 * Gửi email bằng SMTP qua SSL (cổng 465) viết thuần JDK, không cần thư viện Jakarta Mail.
 * Khi mail.enabled=false (mặc định) chỉ ghi nội dung ra log để chạy demo.
 */
public final class MailUtil {
    private static final Logger LOG = Logger.getLogger(MailUtil.class.getName());
    private static final java.nio.charset.Charset UTF8 = StandardCharsets.UTF_8;

    private MailUtil() {}

    public static boolean isEnabled() { return AppConfig.getBool("mail.enabled", false); }

    /** @return true nếu gửi (hoặc giả lập gửi) thành công. */
    public static boolean send(String to, String subject, String body) {
        if (!isEnabled()) {
            LOG.info("[MAIL-DEMO] Tới: " + to + " | Tiêu đề: " + subject + "\n" + body);
            return true;
        }
        try {
            smtp(to, subject, body);
            return true;
        } catch (Exception e) {
            LOG.log(Level.WARNING, "Gửi mail thất bại tới " + to, e);
            return false;
        }
    }

    private static void smtp(String to, String subject, String body) throws IOException {
        String user = AppConfig.get("mail.user", "");
        String from = AppConfig.get("mail.from", user);
        SSLSocketFactory f = (SSLSocketFactory) SSLSocketFactory.getDefault();
        try (SSLSocket s = (SSLSocket) f.createSocket(AppConfig.get("mail.host", ""), AppConfig.getInt("mail.port", 465))) {
            s.setSoTimeout(15000);
            BufferedReader in = new BufferedReader(new InputStreamReader(s.getInputStream(), UTF8));
            BufferedWriter out = new BufferedWriter(new OutputStreamWriter(s.getOutputStream(), UTF8));
            expect(in, "220");
            cmd(out, in, "EHLO cantin", "250");
            cmd(out, in, "AUTH LOGIN", "334");
            cmd(out, in, b64(user), "334");
            cmd(out, in, b64(AppConfig.get("mail.password", "")), "235");
            cmd(out, in, "MAIL FROM:<" + from + ">", "250");
            cmd(out, in, "RCPT TO:<" + to + ">", "250");
            cmd(out, in, "DATA", "354");
            String msg = "From: " + from + "\r\nTo: " + to + "\r\nSubject: =?UTF-8?B?" + b64(subject) + "?=\r\n"
                    + "MIME-Version: 1.0\r\nContent-Type: text/plain; charset=UTF-8\r\nContent-Transfer-Encoding: base64\r\n\r\n"
                    + Base64.getMimeEncoder(76, new byte[]{'\r', '\n'}).encodeToString(body.getBytes(UTF8)) + "\r\n.";
            cmd(out, in, msg, "250");
            out.write("QUIT\r\n");
            out.flush();
        }
    }

    private static void cmd(BufferedWriter out, BufferedReader in, String line, String okCode) throws IOException {
        out.write(line + "\r\n");
        out.flush();
        expect(in, okCode);
    }

    /** Đọc phản hồi SMTP (có thể nhiều dòng "250-...") và kiểm tra mã. */
    private static void expect(BufferedReader in, String code) throws IOException {
        String l;
        do {
            l = in.readLine();
            if (l == null) throw new IOException("SMTP đóng kết nối");
        } while (l.length() > 3 && l.charAt(3) == '-');
        if (!l.startsWith(code)) throw new IOException("SMTP lỗi: " + l);
    }

    private static String b64(String s) { return Base64.getEncoder().encodeToString(s.getBytes(UTF8)); }
}
