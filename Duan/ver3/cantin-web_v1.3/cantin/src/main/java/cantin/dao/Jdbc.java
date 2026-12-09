package cantin.dao;

import cantin.model.Page;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/** Hàm trợ giúp JDBC thuần: PreparedStatement + try-with-resources. */
public final class Jdbc {
    private Jdbc() {}

    @FunctionalInterface
    public interface RowMapper<T> { T map(ResultSet rs) throws SQLException; }

    private static void bind(PreparedStatement ps, Object[] p) throws SQLException {
        for (int i = 0; i < p.length; i++) ps.setObject(i + 1, p[i]);
    }

    // ---------- Dùng chung một Connection (cho transaction) ----------
    public static <T> List<T> queryOn(Connection c, String sql, RowMapper<T> m, Object... p) throws SQLException {
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            bind(ps, p);
            try (ResultSet rs = ps.executeQuery()) {
                List<T> list = new ArrayList<>();
                while (rs.next()) list.add(m.map(rs));
                return list;
            }
        }
    }

    public static int updateOn(Connection c, String sql, Object... p) throws SQLException {
        try (PreparedStatement ps = c.prepareStatement(sql)) {
            bind(ps, p);
            return ps.executeUpdate();
        }
    }

    public static long insertOn(Connection c, String sql, Object... p) throws SQLException {
        try (PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            bind(ps, p);
            ps.executeUpdate();
            try (ResultSet k = ps.getGeneratedKeys()) {
                return k.next() ? k.getLong(1) : 0;
            }
        }
    }

    // ---------- Tự mở/đóng Connection ----------
    public static <T> List<T> query(String sql, RowMapper<T> m, Object... p) {
        try (Connection c = DBConnection.getConnection()) {
            return queryOn(c, sql, m, p);
        } catch (SQLException e) {
            throw new DataAccessException(e);
        }
    }

    public static <T> T queryOne(String sql, RowMapper<T> m, Object... p) {
        List<T> l = query(sql, m, p);
        return l.isEmpty() ? null : l.get(0);
    }

    public static long count(String sql, Object... p) {
        Long v = queryOne(sql, rs -> rs.getLong(1), p);
        return v == null ? 0 : v;
    }

    public static int update(String sql, Object... p) {
        try (Connection c = DBConnection.getConnection()) {
            return updateOn(c, sql, p);
        } catch (SQLException e) {
            throw new DataAccessException(e);
        }
    }

    public static long insert(String sql, Object... p) {
        try (Connection c = DBConnection.getConnection()) {
            return insertOn(c, sql, p);
        } catch (SQLException e) {
            throw new DataAccessException(e);
        }
    }

    /**
     * Truy vấn phân trang.
     * @param selectSql câu SELECT đầy đủ (có WHERE, ORDER BY) nhưng chưa có LIMIT
     * @param countSql  câu SELECT COUNT(*) với cùng điều kiện WHERE
     * @param args      tham số cho WHERE (dùng chung cho cả hai câu)
     */
    public static <T> Page<T> paged(String selectSql, String countSql, RowMapper<T> m, List<Object> args, int page, int size) {
        long total = count(countSql, args.toArray());
        int maxPage = (int) Math.max(1, Math.ceil((double) total / size));
        page = Math.min(Math.max(1, page), maxPage);
        List<Object> a = new ArrayList<>(args);
        a.add(size);
        a.add((page - 1) * size);
        return new Page<>(query(selectSql + " LIMIT ? OFFSET ?", m, a.toArray()), page, size, total);
    }

    /** Chuỗi LIKE an toàn (escape % và _). */
    public static String like(String kw) {
        return "%" + kw.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_") + "%";
    }
}
