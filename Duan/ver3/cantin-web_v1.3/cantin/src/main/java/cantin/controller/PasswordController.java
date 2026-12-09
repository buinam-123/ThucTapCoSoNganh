package cantin.controller;

import cantin.dao.OtpDAO;
import cantin.dao.UserDAO;
import cantin.model.User;
import cantin.util.Flash;
import cantin.util.MailUtil;
import cantin.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.List;

/** UC: Quên mật khẩu (OTP 6 số, hạn 5 phút, dùng một lần, gửi lại tối đa 5 lần). */
@WebServlet({"/forgot-password", "/reset-password"})
public class PasswordController extends BaseController {
    private static final int MAX_RESEND = 5, MAX_FAILS = 5;
    private static final SecureRandom RNG = new SecureRandom();
    private final UserDAO userDao = new UserDAO();
    private final OtpDAO otpDao = new OtpDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if ("/forgot-password".equals(req.getServletPath())) { render(req, resp, "auth/forgot"); return; }
        if (req.getSession().getAttribute("resetUserId") == null) { redirect(req, resp, "/forgot-password"); return; }
        showReset(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if ("/forgot-password".equals(req.getServletPath())) sendFirst(req, resp);
        else if ("resend".equals(p(req, "action"))) resend(req, resp);
        else reset(req, resp);
    }

    private void sendFirst(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = p(req, "identity");
        User u = id.isEmpty() ? null : userDao.findByLogin(id);
        if (u == null) {
            error(req, "Tài khoản không tồn tại");
            req.setAttribute("notFound", true);        // JSP gợi ý Đăng ký
            render(req, resp, "auth/forgot");
            return;
        }
        if (!issueOtp(req, u)) { render(req, resp, "auth/forgot"); return; }
        HttpSession s = req.getSession();
        s.setAttribute("resetUserId", u.getId());
        s.setAttribute("otpResend", 0);
        s.setAttribute("otpFails", 0);
        redirect(req, resp, "/reset-password");
    }

    private void resend(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession();
        Integer uid = (Integer) s.getAttribute("resetUserId");
        if (uid == null) { redirect(req, resp, "/forgot-password"); return; }
        int resend = (Integer) s.getAttribute("otpResend");
        if (resend >= MAX_RESEND) {
            error(req, "Bạn đã gửi lại mã tối đa " + MAX_RESEND + " lần. Vui lòng thử lại sau.");
            showReset(req, resp);
            return;
        }
        if (!issueOtp(req, userDao.findById(uid))) { showReset(req, resp); return; }
        s.setAttribute("otpResend", resend + 1);
        s.setAttribute("otpFails", 0);
        Flash.success(s, "Đã gửi lại mã xác nhận");
        redirect(req, resp, "/reset-password");
    }

    private void reset(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession();
        Integer uid = (Integer) s.getAttribute("resetUserId");
        if (uid == null) { redirect(req, resp, "/forgot-password"); return; }
        String otp = p(req, "otp");
        String pw = req.getParameter("password") == null ? "" : req.getParameter("password");
        String pw2 = req.getParameter("confirm") == null ? "" : req.getParameter("confirm");

        List<String> errs = new ArrayList<>();
        if (pw.length() < 6) errs.add("Mật khẩu mới phải có ít nhất 6 ký tự");
        else if (!pw.equals(pw2)) errs.add("Mật khẩu nhập lại không khớp");
        Integer otpId = otp.isEmpty() ? null : otpDao.findValid(uid, otp);
        if (otpId == null) {
            int fails = (Integer) s.getAttribute("otpFails") + 1;
            s.setAttribute("otpFails", fails);
            if (fails >= MAX_FAILS) {
                otpDao.invalidate(uid);
                errs.add("Bạn đã nhập sai quá nhiều lần, mã đã bị vô hiệu. Hãy bấm \"Gửi lại mã\".");
            } else {
                errs.add("Mã OTP không đúng hoặc đã hết hạn");
            }
        }
        if (!errs.isEmpty()) { errors(req, errs); showReset(req, resp); return; }

        userDao.updatePassword(uid, PasswordUtil.hash(pw));
        otpDao.markUsed(otpId);
        s.removeAttribute("resetUserId");
        s.removeAttribute("otpResend");
        s.removeAttribute("otpFails");
        Flash.success(s, "Đặt lại mật khẩu thành công");
        redirect(req, resp, "/login");
    }

    private void showReset(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("resendLeft", MAX_RESEND - (Integer) req.getSession().getAttribute("otpResend"));
        render(req, resp, "auth/reset");
    }

    /** Tạo OTP, lưu DB và gửi mail. Ở chế độ demo (chưa cấu hình SMTP) hiển thị luôn mã lên màn hình. */
    private boolean issueOtp(HttpServletRequest req, User u) {
        String code = String.format("%06d", RNG.nextInt(1_000_000));
        otpDao.create(u.getId(), code);
        boolean ok = MailUtil.send(u.getEmail(), "Mã xác nhận đặt lại mật khẩu",
                "Mã OTP của bạn là: " + code + "\nMã có hiệu lực trong 5 phút và chỉ dùng được một lần.");
        if (!ok) { error(req, "Không gửi được mã xác nhận. Vui lòng thử lại sau."); return false; }
        if (!MailUtil.isEnabled())
            Flash.info(req.getSession(), "[CHẾ ĐỘ DEMO - chưa cấu hình SMTP] Mã OTP của bạn: " + code);
        return true;
    }
}
