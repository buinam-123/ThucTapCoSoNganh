package cantin.dao;

import cantin.model.Contact;
import cantin.model.Page;
import java.sql.Date;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ContactDAO {
    private static final String BASE = "SELECT c.id,c.user_id,c.full_name,c.email,c.phone,c.subject,c.message,c.status,c.created_at,"
            + "c.reply,c.replied_by,r.full_name AS replier_name,c.replied_at FROM contacts c LEFT JOIN users r ON r.id=c.replied_by";

    private static Contact map(ResultSet rs) throws SQLException {
        Contact c = new Contact();
        c.setId(rs.getInt("id"));
        int u = rs.getInt("user_id");
        c.setUserId(rs.wasNull() ? null : u);
        c.setFullName(rs.getString("full_name"));
        c.setEmail(rs.getString("email"));
        c.setPhone(rs.getString("phone"));
        c.setSubject(rs.getString("subject"));
        c.setMessage(rs.getString("message"));
        c.setStatus(rs.getString("status"));
        c.setCreatedAt(rs.getTimestamp("created_at"));
        c.setReply(rs.getString("reply"));
        int r = rs.getInt("replied_by");
        c.setRepliedBy(rs.wasNull() ? null : r);
        c.setRepliedByName(rs.getString("replier_name"));
        c.setRepliedAt(rs.getTimestamp("replied_at"));
        return c;
    }

    public void insert(Contact c) {
        Jdbc.insert("INSERT INTO contacts(user_id,full_name,email,phone,subject,message,status) VALUES (?,?,?,?,?,?,?)",
                c.getUserId(), c.getFullName(), c.getEmail(), c.getPhone(), c.getSubject(), c.getMessage(), Contact.UNREAD);
    }

    /** to là ngày cuối (bao gồm). Mới nhất trước. */
    public Page<Contact> search(String keyword, String status, Date from, Date toInclusive, int page, int size) {
        StringBuilder where = new StringBuilder(" WHERE 1=1");
        List<Object> args = new ArrayList<>();
        if (keyword != null && !keyword.isEmpty()) {
            where.append(" AND (c.full_name LIKE ? OR c.email LIKE ? OR c.subject LIKE ?)");
            String k = Jdbc.like(keyword);
            args.add(k); args.add(k); args.add(k);
        }
        if (status != null && !status.isEmpty()) { where.append(" AND c.status=?"); args.add(status); }
        if (from != null) { where.append(" AND c.created_at>=?"); args.add(from); }
        if (toInclusive != null) { where.append(" AND c.created_at<DATE_ADD(?, INTERVAL 1 DAY)"); args.add(toInclusive); }
        return Jdbc.paged(BASE + where + " ORDER BY c.created_at DESC, c.id DESC",
                "SELECT COUNT(*) FROM contacts c" + where, ContactDAO::map, args, page, size);
    }

    public Contact findById(int id) { return Jdbc.queryOne(BASE + " WHERE c.id=?", ContactDAO::map, id); }

    public void markRead(int id) { Jdbc.update("UPDATE contacts SET status=? WHERE id=? AND status=?", Contact.READ, id, Contact.UNREAD); }

    public void saveReply(int id, String reply, int adminId) {
        Jdbc.update("UPDATE contacts SET reply=?, replied_by=?, replied_at=NOW(), status=? WHERE id=?",
                reply, adminId, Contact.REPLIED, id);
    }

    public void delete(int id) { Jdbc.update("DELETE FROM contacts WHERE id=?", id); }

    public long countByStatus(String status) { return Jdbc.count("SELECT COUNT(*) FROM contacts WHERE status=?", status); }
}
