package cantin.dao;

import cantin.model.Category;
import java.util.List;

public class CategoryDAO {
    public List<Category> findAll() {
        return Jdbc.query("SELECT id,name FROM categories ORDER BY id", rs -> {
            Category c = new Category();
            c.setId(rs.getInt("id"));
            c.setName(rs.getString("name"));
            return c;
        });
    }

    public boolean exists(int id) { return Jdbc.count("SELECT COUNT(*) FROM categories WHERE id=?", id) > 0; }
}
