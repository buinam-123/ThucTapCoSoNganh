package cantin.model;

import cantin.util.TextUtil;

public class News {
    private int id;
    private String title;
    private String content;
    private String image;
    private java.sql.Timestamp postedAt;
    private Integer authorId;
    private String authorName;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
    public java.sql.Timestamp getPostedAt() { return postedAt; }
    public void setPostedAt(java.sql.Timestamp postedAt) { this.postedAt = postedAt; }
    public Integer getAuthorId() { return authorId; }
    public void setAuthorId(Integer authorId) { this.authorId = authorId; }
    public String getAuthorName() { return authorName; }
    public void setAuthorName(String authorName) { this.authorName = authorName; }

    public String getCode() { return String.format("TT%04d", id); }
    public String getExcerpt() { return TextUtil.truncate(content, 150); }
    public String getShortContent() { return TextUtil.truncate(content, 70); }
}
