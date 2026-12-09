package cantin.dao;

import cantin.model.Page;
import cantin.model.User;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    private static final String COLS = "u.id,u.full_name,u.email,u.phone,u.password_hash,u.address,u.role,u.status,u.created_at,"
            + "(SELECT COUNT(*) FROM orders o WHERE o.user_id=u.id) AS order_count";
    private static final String BASE = "SELECT " + COLS + " FROM users u";

    private static User map(ResultSet rs) throws SQLException {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setFullName(rs.getString("full_name"));
        u.setEmail(rs.getString("email"));
        u.setPhone(rs.getString("phone"));
        u.setPasswordHash(rs.getString("password_hash"));
        u.setAddress(rs.getString("address"));
        u.setRole(rs.getString("role"));
        u.setStatus(rs.getString("status"));
        u.setCreatedAt(rs.getTimestamp("created_at"));
        u.setOrderCount(rs.getInt("order_count"));
        return u;
    }

    public User findById(int id) { return Jdbc.queryOne(BASE + " WHERE u.id=?", UserDAO::map, id); }

    /** Đăng nhập bằng email hoặc số điện thoại. */
    public User findByLogin(String emailOrPhone) {
        return Jdbc.queryOne(BASE + " WHERE u.email=? OR u.phone=?", UserDAO::map, emailOrPhone, emailOrPhone);
    }

    public boolean emailExists(String email, int exceptId) {
        return Jdbc.count("SELECT COUNT(*) FROM users WHERE email=? AND id<>?", email, exceptId) > 0;
    }

    public boolean phoneExists(String phone, int exceptId) {
        return Jdbc.count("SELECT COUNT(*) FROM users WHERE phone=? AND id<>?", phone, exceptId) > 0;
    }

    public int insert(User u) {
        return (int) Jdbc.insert("INSERT INTO users(full_name,email,phone,password_hash,address,role,status) VALUES (?,?,?,?,?,?,?)",
                u.getFullName(), u.getEmail(), u.getPhone(), u.getPasswordHash(), u.getAddress() == null ? "" : u.getAddress(),
                u.getRole(), u.getStatus());
    }

    public void updateProfile(User u) {
        Jdbc.update("UPDATE users SET full_name=?, email=?, phone=?, address=? WHERE id=?",
                u.getFullName(), u.getEmail(), u.getPhone(), u.getAddress(), u.getId());
    }

    public void updatePassword(int id, String hash) { Jdbc.update("UPDATE users SET password_hash=? WHERE id=?", hash, id); }

    public void setStatus(int id, String status) { Jdbc.update("UPDATE users SET status=? WHERE id=?", status, id); }

    public void delete(int id) { Jdbc.update("DELETE FROM users WHERE id=? AND role='CUSTOMER'", id); }

    /** Tìm tài khoản khách hàng theo tên / email / số điện thoại. */
    public Page<User> searchCustomers(String keyword, int page, int size) {
        String where = " WHERE u.role='CUSTOMER'";
        List<Object> args = new ArrayList<>();
        if (keyword != null && !keyword.isEmpty()) {
            where += " AND (u.full_name LIKE ? OR u.email LIKE ? OR u.phone LIKE ?)";
            String k = Jdbc.like(keyword);
            args.add(k); args.add(k); args.add(k);
        }
        return Jdbc.paged(BASE + where + " ORDER BY u.id DESC",
                "SELECT COUNT(*) FROM users u" + where, UserDAO::map, args, page, size);
    }
}
