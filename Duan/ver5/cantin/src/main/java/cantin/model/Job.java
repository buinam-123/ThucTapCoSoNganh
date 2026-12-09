package cantin.model;

import cantin.util.TextUtil;
import java.time.LocalDate;

public class Job {
    private int id;
    private String position;
    private String description;
    private String requirements;
    private long salary;
    private int quantity;
    private java.sql.Date deadline;
    private String contact;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getPosition() { return position; }
    public void setPosition(String position) { this.position = position; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getRequirements() { return requirements; }
    public void setRequirements(String requirements) { this.requirements = requirements; }
    public long getSalary() { return salary; }
    public void setSalary(long salary) { this.salary = salary; }
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    public java.sql.Date getDeadline() { return deadline; }
    public void setDeadline(java.sql.Date deadline) { this.deadline = deadline; }
    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public String getCode() { return String.format("TD%04d", id); }
    public boolean isExpired() { return deadline != null && deadline.toLocalDate().isBefore(LocalDate.now()); }
    public String getShortDescription() { return TextUtil.truncate(description, 60); }
    public String getShortRequirements() { return TextUtil.truncate(requirements, 60); }
}
