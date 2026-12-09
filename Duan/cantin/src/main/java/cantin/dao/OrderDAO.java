package cantin.dao;

import cantin.model.*;
import java.sql.Connection;
import java.sql.Date;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {
    private static final String COLS = "o.id,o.user_id,u.full_name AS customer_name,u.email AS customer_email,u.phone AS customer_phone,"
            + "o.receive_type,o.receiver_name,o.receiver_phone,o.address,o.shipping_fee,o.payment_method,o.payment_status,o.status,o.total,o.created_at,"
            + "(SELECT GROUP_CONCAT(CONCAT(oi.dish_name,' x',oi.quantity) ORDER BY oi.id SEPARATOR ', ') FROM order_items oi WHERE oi.order_id=o.id) AS items_summary";
    private static final String FROM = " FROM orders o JOIN users u ON u.id=o.user_id";

    private static Order map(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getInt("id"));
        o.setUserId(rs.getInt("user_id"));
        o.setCustomerName(rs.getString("customer_name"));
        o.setCustomerEmail(rs.getString("customer_email"));
        o.setCustomerPhone(rs.getString("customer_phone"));
        o.setReceiveType(rs.getString("receive_type"));
        o.setReceiverName(rs.getString("receiver_name"));
        o.setReceiverPhone(rs.getString("receiver_phone"));
        o.setAddress(rs.getString("address"));
        o.setShippingFee(rs.getLong("shipping_fee"));
        o.setPaymentMethod(rs.getString("payment_method"));
        o.setPaymentStatus(rs.getString("payment_status"));
        o.setStatus(rs.getString("status"));
        o.setTotal(rs.getLong("total"));
        o.setCreatedAt(rs.getTimestamp("created_at"));
        o.setItemsSummary(rs.getString("items_summary"));
        return o;
    }

    private Order withItems(Order o) {
        if (o != null) {
            o.setItems(Jdbc.query("SELECT id,order_id,dish_id,dish_name,unit_price,quantity FROM order_items WHERE order_id=? ORDER BY id", rs -> {
                OrderItem i = new OrderItem();
                i.setId(rs.getInt("id"));
                i.setOrderId(rs.getInt("order_id"));
                int d = rs.getInt("dish_id");
                i.setDishId(rs.wasNull() ? null : d);
                i.setDishName(rs.getString("dish_name"));
                i.setUnitPrice(rs.getLong("unit_price"));
                i.setQuantity(rs.getInt("quantity"));
                return i;
            }, o.getId()));
        }
        return o;
    }

    public Order findById(int id) {
        return withItems(Jdbc.queryOne("SELECT " + COLS + FROM + " WHERE o.id=?", OrderDAO::map, id));
    }

    /** Chỉ trả về đơn thuộc khách hàng này. */
    public Order findByIdForUser(int id, int userId) {
        return withItems(Jdbc.queryOne("SELECT " + COLS + FROM + " WHERE o.id=? AND o.user_id=?", OrderDAO::map, id, userId));
    }

    public List<Order> findByUser(int userId) {
        return Jdbc.query("SELECT " + COLS + FROM + " WHERE o.user_id=? ORDER BY o.created_at DESC, o.id DESC", OrderDAO::map, userId);
    }

    /** Lọc theo trạng thái và khoảng ngày đặt (to bao gồm). */
    public Page<Order> search(String status, Date from, Date toInclusive, int page, int size) {
        StringBuilder where = new StringBuilder(" WHERE 1=1");
        List<Object> args = new ArrayList<>();
        if (status != null && !status.isEmpty()) { where.append(" AND o.status=?"); args.add(status); }
        if (from != null) { where.append(" AND o.created_at>=?"); args.add(from); }
        if (toInclusive != null) { where.append(" AND o.created_at<DATE_ADD(?, INTERVAL 1 DAY)"); args.add(toInclusive); }
        return Jdbc.paged("SELECT " + COLS + FROM + where + " ORDER BY o.created_at DESC, o.id DESC",
                "SELECT COUNT(*)" + FROM + where, OrderDAO::map, args, page, size);
    }

    public long countByStatus(String status) { return Jdbc.count("SELECT COUNT(*) FROM orders WHERE status=?", status); }

    /**
     * Tạo đơn hàng trong MỘT transaction: khóa dòng món (SELECT ... FOR UPDATE) -> kiểm tra tồn kho
     * -> lưu đơn + chi tiết -> trừ kho -> xóa giỏ. Hai khách đặt cùng lúc không thể làm kho âm.
     */
    public Order place(int userId, String receiveType, String receiverName, String receiverPhone, String address,
                       long shippingFee, String paymentMethod) throws BusinessException {
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                List<CartItem> items = Jdbc.queryOn(c, "SELECT ci.quantity, " + DishDAO.COLS
                        + " FROM cart_items ci JOIN dishes d ON d.id=ci.dish_id JOIN categories c ON c.id=d.category_id"
                        + " WHERE ci.user_id=? ORDER BY d.id FOR UPDATE", rs -> {
                    CartItem i = new CartItem();
                    i.setDish(DishDAO.map(rs));
                    i.setQuantity(rs.getInt("quantity"));
                    return i;
                }, userId);
                if (items.isEmpty()) throw new BusinessException("Giỏ hàng của bạn đang trống");

                StringBuilder bad = new StringBuilder();
                long subtotal = 0;
                for (CartItem it : items) {
                    Dish d = it.getDish();
                    if (!d.isAvailable()) bad.append("«").append(d.getName()).append("» đã hết hàng hoặc ngừng bán. ");
                    else if (it.getQuantity() > d.getStock())
                        bad.append("«").append(d.getName()).append("» chỉ còn ").append(d.getStock()).append(" phần. ");
                    subtotal += it.getSubtotal();
                }
                if (bad.length() > 0)
                    throw new BusinessException("Một số món không còn đáp ứng được: " + bad + "Vui lòng cập nhật lại giỏ hàng.");

                long orderId = Jdbc.insertOn(c, "INSERT INTO orders(user_id,receive_type,receiver_name,receiver_phone,address,shipping_fee,"
                                + "payment_method,payment_status,status,total) VALUES (?,?,?,?,?,?,?,?,?,?)",
                        userId, receiveType, receiverName, receiverPhone, address, shippingFee, paymentMethod,
                        Order.UNPAID, Order.PENDING, subtotal + shippingFee);
                for (CartItem it : items) {
                    Dish d = it.getDish();
                    Jdbc.updateOn(c, "INSERT INTO order_items(order_id,dish_id,dish_name,unit_price,quantity) VALUES (?,?,?,?,?)",
                            orderId, d.getId(), d.getName(), d.getPrice(), it.getQuantity());
                    Jdbc.updateOn(c, "UPDATE dishes SET stock=stock-? WHERE id=?", it.getQuantity(), d.getId());
                }
                Jdbc.updateOn(c, "DELETE FROM cart_items WHERE user_id=?", userId);
                c.commit();
                return findById((int) orderId);
            } catch (BusinessException | SQLException | RuntimeException e) {
                c.rollback();
                throw e;
            }
        } catch (SQLException e) {
            throw new DataAccessException(e);
        }
    }

    /** Hủy đơn: đổi trạng thái và hoàn lại tồn kho trong cùng một transaction. */
    public void cancel(int orderId) throws BusinessException {
        try (Connection c = DBConnection.getConnection()) {
            c.setAutoCommit(false);
            try {
                List<String> st = Jdbc.queryOn(c, "SELECT status FROM orders WHERE id=? FOR UPDATE", rs -> rs.getString(1), orderId);
                if (st.isEmpty()) throw new BusinessException("Đơn hàng không tồn tại");
                if (Order.COMPLETED.equals(st.get(0))) throw new BusinessException("Đơn hàng đã hoàn thành, không thể hủy");
                if (Order.CANCELLED.equals(st.get(0))) throw new BusinessException("Đơn hàng đã được hủy trước đó");
                List<int[]> items = Jdbc.queryOn(c, "SELECT dish_id, quantity FROM order_items WHERE order_id=? AND dish_id IS NOT NULL",
                        rs -> new int[]{rs.getInt(1), rs.getInt(2)}, orderId);
                for (int[] it : items) Jdbc.updateOn(c, "UPDATE dishes SET stock=stock+? WHERE id=?", it[1], it[0]);
                Jdbc.updateOn(c, "UPDATE orders SET status=? WHERE id=?", Order.CANCELLED, orderId);
                c.commit();
            } catch (BusinessException | SQLException | RuntimeException e) {
                c.rollback();
                throw e;
            }
        } catch (SQLException e) {
            throw new DataAccessException(e);
        }
    }

    /** Chỉ cập nhật khi trạng thái hiện tại vẫn là 'from' (tránh ghi đè khi có người khác vừa đổi). */
    public boolean updateStatus(int id, String from, String to) {
        return Jdbc.update("UPDATE orders SET status=? WHERE id=? AND status=?", to, id, from) == 1;
    }

    public void markPaid(int id) { Jdbc.update("UPDATE orders SET payment_status=? WHERE id=?", Order.PAID, id); }
}
