package cantin.dao;

/** Lỗi truy xuất/lưu CSDL. web.xml ánh xạ lỗi này tới trang error.jsp. */
public class DataAccessException extends RuntimeException {
    public DataAccessException(Throwable cause) { super(cause); }
}
