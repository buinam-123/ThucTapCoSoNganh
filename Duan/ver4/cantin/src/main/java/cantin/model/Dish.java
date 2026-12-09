package cantin.model;

import cantin.util.TextUtil;

public class Dish {
    private int id;
    private String name;
    private int categoryId;
    private String categoryName;
    private String image;
    private long price;
    private String description;
    private boolean selling;
    private int stock;
    private double rating;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public int getCategoryId() { return categoryId; }
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; }
    public String getCategoryName() { return categoryName; }
    public void setCategoryName(String categoryName) { this.categoryName = categoryName; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
    public long getPrice() { return price; }
    public void setPrice(long price) { this.price = price; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public boolean isSelling() { return selling; }
    public void setSelling(boolean selling) { this.selling = selling; }
    public int getStock() { return stock; }
    public void setStock(int stock) { this.stock = stock; }
    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }

    /** Còn hàng = đang bán và tồn kho > 0. */
    public boolean isAvailable() { return selling && stock > 0; }
    public String getAvailability() { return isAvailable() ? "Còn hàng" : "Hết hàng"; }
    public String getCode() { return String.format("M%04d", id); }
    public String getShortDescription() { return TextUtil.truncate(description, 80); }

    /** Biểu tượng hiển thị thay ảnh khi món chưa có hình. */
    public static String iconFor(String categoryName) {
        String c = categoryName == null ? "" : categoryName.toLowerCase();
        if (c.contains("uống")) return "🥤";
        if (c.contains("nhẹ")) return "🥪";
        if (c.contains("tráng")) return "🍮";
        return "🍚";
    }
    public String getIcon() { return iconFor(categoryName); }
}
