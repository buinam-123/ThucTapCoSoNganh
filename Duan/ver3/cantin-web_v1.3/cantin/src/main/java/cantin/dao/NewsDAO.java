package cantin.dao;

import cantin.model.News;
import cantin.model.Page;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class NewsDAO {
    private static final String BASE = "SELECT n.id,n.title,n.content,n.image,n.posted_at,n.author_id,u.full_name AS author_name"
            + " FROM news n LEFT JOIN users u ON u.id=n.author_id";

    private static News map(ResultSet rs) throws SQLException {
        News n = new News();
        n.setId(rs.getInt("id"));
        n.setTitle(rs.getString("title"));
        n.setContent(rs.getString("content"));
        n.setImage(rs.getString("image"));
        n.setPostedAt(rs.getTimestamp("posted_at"));
        int a = rs.getInt("author_id");
        n.setAuthorId(rs.wasNull() ? null : a);
        n.setAuthorName(rs.getString("author_name"));
        return n;
    }

    /** Mới nhất trước. */
    public Page<News> page(int page, int size) {
        return Jdbc.paged(BASE + " ORDER BY n.posted_at DESC, n.id DESC", "SELECT COUNT(*) FROM news",
                NewsDAO::map, new ArrayList<>(), page, size);
    }

    public List<News> latest(int limit) {
        return Jdbc.query(BASE + " ORDER BY n.posted_at DESC, n.id DESC LIMIT ?", NewsDAO::map, limit);
    }

    public News findById(int id) { return Jdbc.queryOne(BASE + " WHERE n.id=?", NewsDAO::map, id); }

    public void insert(News n) {
        Jdbc.insert("INSERT INTO news(title,content,image,author_id) VALUES (?,?,?,?)",
                n.getTitle(), n.getContent(), n.getImage(), n.getAuthorId());
    }

    public void update(News n) {
        Jdbc.update("UPDATE news SET title=?,content=?,image=? WHERE id=?", n.getTitle(), n.getContent(), n.getImage(), n.getId());
    }

    public void delete(int id) { Jdbc.update("DELETE FROM news WHERE id=?", id); }
}
