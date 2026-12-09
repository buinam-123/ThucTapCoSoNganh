package cantin.util;

import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Set;
import java.util.UUID;

/** Lưu/xóa ảnh upload trong thư mục cấu hình upload.dir. */
public final class ImageUtil {
    private static final Set<String> EXT = Set.of("jpg", "jpeg", "png", "gif", "webp");

    private ImageUtil() {}

    public static Path dir() {
        return Paths.get(AppConfig.get("upload.dir", System.getProperty("user.home") + "/cantin-uploads"));
    }

    private static boolean empty(Part p) {
        return p == null || p.getSize() == 0 || p.getSubmittedFileName() == null || p.getSubmittedFileName().isEmpty();
    }

    /** @return thông báo lỗi nếu file được chọn sai định dạng, null nếu hợp lệ hoặc không chọn file. */
    public static String check(Part p) {
        if (empty(p)) return null;
        String n = p.getSubmittedFileName().toLowerCase();
        String ext = n.contains(".") ? n.substring(n.lastIndexOf('.') + 1) : "";
        String ct = p.getContentType();
        if (!EXT.contains(ext) || ct == null || !ct.startsWith("image/"))
            return "Hình ảnh sai định dạng (chỉ nhận jpg, png, gif, webp)";
        return null;
    }

    /** Lưu file, trả về tên file mới; null nếu không chọn file. Gọi check() trước. */
    public static String save(Part p) throws IOException {
        if (empty(p) || check(p) != null) return null;
        String n = p.getSubmittedFileName().toLowerCase();
        String saved = UUID.randomUUID() + "." + n.substring(n.lastIndexOf('.') + 1);
        Files.createDirectories(dir());
        try (InputStream in = p.getInputStream()) {
            Files.copy(in, dir().resolve(saved));
        }
        return saved;
    }

    public static void delete(String file) {
        if (file == null || file.isEmpty() || file.startsWith("http")) return;   // link ngoài: không có file để xóa
        try { Files.deleteIfExists(dir().resolve(file)); } catch (Exception ignored) { }
    }
}
