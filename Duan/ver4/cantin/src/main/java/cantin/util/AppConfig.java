package cantin.util;

import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.Properties;

/** Đọc cấu hình từ app.properties (classpath). */
public final class AppConfig {
    private static final Properties P = new Properties();

    static {
        try (InputStream in = AppConfig.class.getClassLoader().getResourceAsStream("app.properties")) {
            if (in != null) P.load(new InputStreamReader(in, StandardCharsets.UTF_8));
        } catch (IOException e) {
            throw new ExceptionInInitializerError(e);
        }
    }

    private AppConfig() {}

    public static String get(String key, String def) {
        String v = P.getProperty(key);
        return v == null ? def : v.replace("${user.home}", System.getProperty("user.home"));
    }
    public static int getInt(String key, int def) {
        try { return Integer.parseInt(get(key, "").trim()); } catch (NumberFormatException e) { return def; }
    }
    public static boolean getBool(String key, boolean def) {
        String v = get(key, null);
        return v == null ? def : Boolean.parseBoolean(v.trim());
    }
}
