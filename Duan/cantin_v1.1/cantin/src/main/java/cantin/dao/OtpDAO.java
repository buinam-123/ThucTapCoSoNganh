package cantin.dao;

public class OtpDAO {
    /** Vô hiệu các mã cũ rồi tạo mã mới, hạn 5 phút (tính bằng giờ của MySQL để tránh lệch múi giờ). */
    public void create(int userId, String code) {
        invalidate(userId);
        Jdbc.update("INSERT INTO password_otps(user_id,code,expires_at) VALUES (?,?,DATE_ADD(NOW(), INTERVAL 5 MINUTE))", userId, code);
    }

    /** Mã đúng, còn hạn và chưa sử dụng -> trả về id, ngược lại null. */
    public Integer findValid(int userId, String code) {
        return Jdbc.queryOne("SELECT id FROM password_otps WHERE user_id=? AND code=? AND used=0 AND expires_at>NOW() ORDER BY id DESC LIMIT 1",
                rs -> rs.getInt(1), userId, code);
    }

    public void markUsed(int id) { Jdbc.update("UPDATE password_otps SET used=1 WHERE id=?", id); }

    public void invalidate(int userId) { Jdbc.update("UPDATE password_otps SET used=1 WHERE user_id=? AND used=0", userId); }
}
