package cantin.dao;

import cantin.model.CartItem;
import java.util.List;

public class CartDAO {
    public List<CartItem> list(int userId) {
        return Jdbc.query("SELECT ci.quantity, " + DishDAO.COLS
                + " FROM cart_items ci JOIN dishes d ON d.id=ci.dish_id JOIN categories c ON c.id=d.category_id"
                + " WHERE ci.user_id=? ORDER BY ci.added_at, d.id", rs -> {
            CartItem i = new CartItem();
            i.setDish(DishDAO.map(rs));
            i.setQuantity(rs.getInt("quantity"));
            return i;
        }, userId);
    }

    public int getQuantity(int userId, int dishId) {
        Integer q = Jdbc.queryOne("SELECT quantity FROM cart_items WHERE user_id=? AND dish_id=?", rs -> rs.getInt(1), userId, dishId);
        return q == null ? 0 : q;
    }

    /** Thêm món; nếu đã có thì cộng dồn số lượng. */
    public void add(int userId, int dishId, int qty) {
        Jdbc.update("INSERT INTO cart_items(user_id,dish_id,quantity) VALUES (?,?,?) ON DUPLICATE KEY UPDATE quantity=quantity+?",
                userId, dishId, qty, qty);
    }

    public void setQuantity(int userId, int dishId, int qty) {
        Jdbc.update("UPDATE cart_items SET quantity=? WHERE user_id=? AND dish_id=?", qty, userId, dishId);
    }

    public void remove(int userId, int dishId) { Jdbc.update("DELETE FROM cart_items WHERE user_id=? AND dish_id=?", userId, dishId); }

    public void clear(int userId) { Jdbc.update("DELETE FROM cart_items WHERE user_id=?", userId); }

    /** Tổng số lượng món trong giỏ (hiển thị trên biểu tượng giỏ hàng). */
    public int countQuantity(int userId) {
        return (int) Jdbc.count("SELECT COALESCE(SUM(quantity),0) FROM cart_items WHERE user_id=?", userId);
    }
}
