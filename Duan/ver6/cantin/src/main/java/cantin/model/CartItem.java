package cantin.model;

public class CartItem {
    private Dish dish;
    private int quantity;

    public Dish getDish() { return dish; }
    public void setDish(Dish dish) { this.dish = dish; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public long getSubtotal() { return dish.getPrice() * quantity; }
    /** Món còn bán nhưng số lượng trong giỏ vượt tồn kho. */
    public boolean isOverStock() { return dish.isAvailable() && quantity > dish.getStock(); }
    /** Có thể đặt được: còn hàng và đủ số lượng. */
    public boolean isOrderable() { return dish.isAvailable() && quantity <= dish.getStock(); }
}
