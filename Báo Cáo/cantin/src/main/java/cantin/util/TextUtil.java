package cantin.util;

public final class TextUtil {
    private TextUtil() {}

    public static String truncate(String s, int max) {
        if (s == null) return "";
        s = s.trim().replaceAll("\\s+", " ");
        return s.length() <= max ? s : s.substring(0, max).trim() + "…";
    }
}
