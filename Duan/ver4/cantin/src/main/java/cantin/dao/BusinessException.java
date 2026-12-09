package cantin.dao;

/** Vi phạm quy tắc nghiệp vụ (hết hàng, trạng thái không hợp lệ...). Message hiển thị được cho người dùng. */
public class BusinessException extends Exception {
    public BusinessException(String message) { super(message); }
}
