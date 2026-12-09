package cantin.dao;

import cantin.model.Dish;
import cantin.model.DishFilter;
import cantin.model.Page;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DishDAO {
    static final String COLS = "d.id,d.name,d.category_id,c.name AS category_name,d.image,d.price,d.description,d.selling,d.stock,d.rating";
    static final String FROM = " FROM dishes d JOIN categories c ON c.id=d.category_id";

    static Dish map(ResultSet rs) throws SQLException {
        Dish d = new Dish();
        d.setId(rs.getInt("id"));
        d.setName(rs.getString("name"));
        d.setCategoryId(rs.getInt("category_id"));
        d.setCategoryName(rs.getString("category_name"));
        d.setImage(rs.getString("image"));
        d.setPrice(rs.getLong("price"));
        d.setDescription(rs.getString("description"));
        d.setSelling(rs.getBoolean("selling"));
        d.setStock(rs.getInt("stock"));
        d.setRating(rs.getDouble("rating"));
        return d;
    }

    public Dish findById(int id) {
        return Jdbc.queryOne("SELECT " + COLS + FROM + " WHERE d.id=?", DishDAO::map, id);
    }

    /** Danh sách món đang bán cho khách: tìm theo tên + lọc + sắp xếp + phân trang. */
    public Page<Dish> search(DishFilter f, int page, int size) {
        StringBuilder where = new StringBuilder(" WHERE d.selling=1");
        List<Object> args = new ArrayList<>();
        if (f.getKeyword() != null && !f.getKeyword().isEmpty()) { where.append(" AND d.name LIKE ?"); args.add(Jdbc.like(f.getKeyword())); }
        if (f.getCategoryId() != null) { where.append(" AND d.category_id=?"); args.add(f.getCategoryId()); }
        if (f.getMinPrice() != null) { where.append(" AND d.price>=?"); args.add(f.getMinPrice()); }
        if (f.getMaxPrice() != null) { where.append(" AND d.price<=?"); args.add(f.getMaxPrice()); }
        if (f.getMinRating() != null) { where.append(" AND d.rating>=?"); args.add(f.getMinRating()); }
        String order;
        String sort = f.getSort() == null ? "" : f.getSort();
        switch (sort) {
            case "price_asc": order = "d.price ASC"; break;
            case "price_desc": order = "d.price DESC"; break;
            case "rating_desc": order = "d.rating DESC, d.id DESC"; break;
            case "name": order = "d.name ASC"; break;
            default: order = "d.id DESC";
        }
        return Jdbc.paged("SELECT " + COLS + FROM + where + " ORDER BY " + order,
                "SELECT COUNT(*)" + FROM + where, DishDAO::map, args, page, size);
    }

    /** Món bán chạy (theo tổng số lượng đã đặt), dùng cho trang chủ và gợi ý khi không tìm thấy. */
    public List<Dish> bestSellers(int limit) {
        return Jdbc.query("SELECT " + COLS + FROM
                + " LEFT JOIN (SELECT dish_id, SUM(quantity) q FROM order_items WHERE dish_id IS NOT NULL GROUP BY dish_id) s ON s.dish_id=d.id"
                + " WHERE d.selling=1 ORDER BY COALESCE(s.q,0) DESC, d.rating DESC LIMIT ?", DishDAO::map, limit);
    }

    /** Món đang bán của một nhóm, mới nhất trước (dùng cho các mục ở trang chủ). */
    public List<Dish> byCategory(int categoryId, int limit) {
        return Jdbc.query("SELECT " + COLS + FROM + " WHERE d.selling=1 AND d.category_id=? ORDER BY d.id DESC LIMIT ?",
                DishDAO::map, categoryId, limit);
    }

    public long countSelling() { return Jdbc.count("SELECT COUNT(*) FROM dishes WHERE selling=1"); }

    public List<Dish> adminList() {
        return Jdbc.query("SELECT " + COLS + FROM + " ORDER BY d.id DESC", DishDAO::map);
    }

    public int insert(Dish d) {
        return (int) Jdbc.insert("INSERT INTO dishes(name,category_id,image,price,description,selling,stock) VALUES (?,?,?,?,?,?,?)",
                d.getName(), d.getCategoryId(), d.getImage(), d.getPrice(), d.getDescription(), d.isSelling(), d.getStock());
    }

    public void update(Dish d) {
        Jdbc.update("UPDATE dishes SET name=?,category_id=?,image=?,price=?,description=?,selling=?,stock=? WHERE id=?",
                d.getName(), d.getCategoryId(), d.getImage(), d.getPrice(), d.getDescription(), d.isSelling(), d.getStock(), d.getId());
    }

    public void delete(int id) { Jdbc.update("DELETE FROM dishes WHERE id=?", id); }
}
