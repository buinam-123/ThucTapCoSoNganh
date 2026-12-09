package cantin.model;

import java.util.List;

/** Kết quả phân trang dùng chung cho các danh sách. */
public class Page<T> {
    private final List<T> items;
    private final int page, size;
    private final long total;

    public Page(List<T> items, int page, int size, long total) {
        this.items = items; this.page = page; this.size = size; this.total = total;
    }
    public List<T> getItems() { return items; }
    public int getPage() { return page; }
    public int getSize() { return size; }
    public long getTotal() { return total; }
    public int getTotalPages() { return (int) Math.max(1, Math.ceil((double) total / size)); }
}
