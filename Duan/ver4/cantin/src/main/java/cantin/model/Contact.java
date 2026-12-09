package cantin.model;

public class Contact {
    private int id;
    private Integer userId;
    private String fullName;
    private String email;
    private String phone;
    private String subject;
    private String message;
    private String status;
    private java.sql.Timestamp createdAt;
    private String reply;
    private Integer repliedBy;
    private String repliedByName;
    private java.sql.Timestamp repliedAt;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    public String getSubject() { return subject; }
    public void setSubject(String subject) { this.subject = subject; }
    public String getMessage() { return message; }
    public void setMessage(String message) { this.message = message; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public java.sql.Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(java.sql.Timestamp createdAt) { this.createdAt = createdAt; }
    public String getReply() { return reply; }
    public void setReply(String reply) { this.reply = reply; }
    public Integer getRepliedBy() { return repliedBy; }
    public void setRepliedBy(Integer repliedBy) { this.repliedBy = repliedBy; }
    public String getRepliedByName() { return repliedByName; }
    public void setRepliedByName(String repliedByName) { this.repliedByName = repliedByName; }
    public java.sql.Timestamp getRepliedAt() { return repliedAt; }
    public void setRepliedAt(java.sql.Timestamp repliedAt) { this.repliedAt = repliedAt; }

    public static final String UNREAD = "Chưa đọc", READ = "Đã đọc", REPLIED = "Đã phản hồi";
    public static final java.util.List<String> ALL_STATUSES = java.util.List.of(UNREAD, READ, REPLIED);
    public String getCode() { return String.format("LH%04d", id); }
}
