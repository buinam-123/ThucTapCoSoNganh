package cantin.model;

import java.util.List;

public class Order {
    private int id;
    private int userId;
    private String customerName;
    private String customerEmail;
    private String customerPhone;
    private String receiveType;
    private String receiverName;
    private String receiverPhone;
    private String address;
    private long shippingFee;
    private String paymentMethod;
    private String paymentStatus;
    private String status;
    private long total;
    private java.sql.Timestamp createdAt;
    private String itemsSummary;
    private List<OrderItem> items;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    public String getCustomerEmail() { return customerEmail; }
    public void setCustomerEmail(String customerEmail) { this.customerEmail = customerEmail; }
    public String getCustomerPhone() { return customerPhone; }
    public void setCustomerPhone(String customerPhone) { this.customerPhone = customerPhone; }
    public String getReceiveType() { return receiveType; }
    public void setReceiveType(String receiveType) { this.receiveType = receiveType; }
    public String getReceiverName() { return receiverName; }
    public void setReceiverName(String receiverName) { this.receiverName = receiverName; }
    public String getReceiverPhone() { return receiverPhone; }
    public void setReceiverPhone(String receiverPhone) { this.receiverPhone = receiverPhone; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public long getShippingFee() { return shippingFee; }
    public void setShippingFee(long shippingFee) { this.shippingFee = shippingFee; }
    public String getPaymentMethod() { return paymentMethod; }
    public void setPaymentMethod(String paymentMethod) { this.paymentMethod = paymentMethod; }
    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public long getTotal() { return total; }
    public void setTotal(long total) { this.total = total; }
    public java.sql.Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(java.sql.Timestamp createdAt) { this.createdAt = createdAt; }
    public String getItemsSummary() { return itemsSummary; }
    public void setItemsSummary(String itemsSummary) { this.itemsSummary = itemsSummary; }
    public List<OrderItem> getItems() { return items; }
    public void setItems(List<OrderItem> items) { this.items = items; }

    public static final String PENDING = "Chờ xử lý", CONFIRMED = "Đã xác nhận", PREPARING = "Đang chuẩn bị",
            COMPLETED = "Hoàn thành", CANCELLED = "Đã hủy";
    /** Quy trình xử lý hợp lệ: chỉ được chuyển sang trạng thái liền kề. */
    public static final List<String> FLOW = List.of(PENDING, CONFIRMED, PREPARING, COMPLETED);
    public static final List<String> ALL_STATUSES = List.of(PENDING, CONFIRMED, PREPARING, COMPLETED, CANCELLED);
    public static final String PICKUP = "Tại quầy", DELIVERY = "Giao tận nơi";
    public static final String CASH = "Tiền mặt", TRANSFER = "Chuyển khoản", EWALLET = "Ví điện tử";
    public static final String UNPAID = "Chưa thanh toán", PAID = "Đã thanh toán";

    public String getCode() { return String.format("DH%06d", id); }
    public long getSubtotal() { return total - shippingFee; }
    public boolean isDelivery() { return DELIVERY.equals(receiveType); }
    public boolean isOnlinePayment() { return TRANSFER.equals(paymentMethod) || EWALLET.equals(paymentMethod); }
    public boolean isFinished() { return COMPLETED.equals(status) || CANCELLED.equals(status); }
    /** Cần/cho phép thanh toán (lại) trực tuyến. */
    public boolean isPayable() { return isOnlinePayment() && UNPAID.equals(paymentStatus) && !CANCELLED.equals(status); }
    /** Trạng thái kế tiếp hợp lệ, null nếu đã kết thúc. */
    public String getNextStatus() {
        int i = FLOW.indexOf(status);
        return (i >= 0 && i < FLOW.size() - 1) ? FLOW.get(i + 1) : null;
    }
}
