package cantin.util;

import java.time.LocalDate;
import java.util.regex.Pattern;

/** Các hàm kiểm tra dữ liệu nhập dùng chung. Hàm toXxx trả null nếu không hợp lệ. */
public final class Validator {
    private static final Pattern EMAIL = Pattern.compile("^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\\.[A-Za-z0-9-]+)+$");
    private static final Pattern PHONE = Pattern.compile("^0\\d{9,10}$");

    private Validator() {}

    public static boolean blank(String s) { return s == null || s.trim().isEmpty(); }
    public static boolean email(String s) { return s != null && EMAIL.matcher(s).matches(); }
    public static boolean phone(String s) { return s != null && PHONE.matcher(s).matches(); }

    public static Integer toInt(String s) {
        try { return Integer.parseInt(s.trim()); } catch (Exception e) { return null; }
    }
    public static Long toLong(String s) {
        try { return Long.parseLong(s.trim()); } catch (Exception e) { return null; }
    }
    public static Double toDouble(String s) {
        try { return Double.parseDouble(s.trim()); } catch (Exception e) { return null; }
    }
    /** Định dạng yyyy-MM-dd (input type="date"). */
    public static LocalDate toDate(String s) {
        try { return LocalDate.parse(s.trim()); } catch (Exception e) { return null; }
    }
}
