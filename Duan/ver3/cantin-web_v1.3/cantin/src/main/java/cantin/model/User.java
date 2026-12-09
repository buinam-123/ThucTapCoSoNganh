package cantin.model;

public class User {
    private int id;
    private String fullName;
    private String email;
    private String phone;
    private String passwordHash;
    private String address;
    private String role;
    private String status;
    private java.sql.Timestamp createdAt;
    private int orderCount;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public java.sql.Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(java.sql.Timestamp createdAt) { this.createdAt = createdAt; }
    public int getOrderCount() { return orderCount; }
    public void setOrderCount(int orderCount) { this.orderCount = orderCount; }

    public static final String ADMIN = "ADMIN", OWNER = "OWNER", CUSTOMER = "CUSTOMER";
    public static final String ACTIVE = "ACTIVE", LOCKED = "LOCKED";

    /** Quản trị hoặc chủ hệ thống. */
    public boolean isAdmin() { return ADMIN.equals(role) || OWNER.equals(role); }
    public boolean isLocked() { return LOCKED.equals(status); }
    public String getCode() { return String.format("KH%04d", id); }
}
