package cantin.controller.admin;

import cantin.controller.BaseController;
import cantin.dao.CategoryDAO;
import cantin.dao.DishDAO;
import cantin.model.Dish;
import cantin.util.Flash;
import cantin.util.ImageUtil;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** UC: Quản lý món ăn (danh sách, thêm, sửa, xóa có xác nhận). */
@WebServlet("/admin/dishes")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024, maxRequestSize = 6 * 1024 * 1024)
public class AdminDishController extends BaseController {
    private final DishDAO dao = new DishDAO();
    private final CategoryDAO catDao = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "new": {
                Dish d = new Dish();
                d.setSelling(true);
                form(req, resp, d);
                break;
            }
            case "edit": {
                Dish d = load(req, resp);
                if (d != null) form(req, resp, d);
                break;
            }
            case "confirmDelete": {
                Dish d = load(req, resp);
                if (d != null) confirm(req, resp, "Bạn có chắc muốn xóa món \"" + d.getName() + "\"?", "/admin/dishes",
                        Map.of("action", "delete", "id", String.valueOf(d.getId())), "/admin/dishes");
                break;
            }
            default:
                req.setAttribute("dishes", dao.adminList());
                render(req, resp, "admin/dish/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        switch (p(req, "action")) {
            case "create": save(req, resp, true); break;
            case "update": save(req, resp, false); break;
            case "delete": {
                Integer id = intOrNull(req, "id");
                Dish d = id == null ? null : dao.findById(id);
                if (d != null) { dao.delete(d.getId()); ImageUtil.delete(d.getImage()); }
                Flash.success(req.getSession(), "Đã xóa món ăn");
                redirect(req, resp, "/admin/dishes");
                break;
            }
            default: redirect(req, resp, "/admin/dishes");
        }
    }

    private Dish load(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Integer id = intOrNull(req, "id");
        Dish d = id == null ? null : dao.findById(id);
        if (d == null) { Flash.error(req.getSession(), "Món ăn không tồn tại"); redirect(req, resp, "/admin/dishes"); }
        return d;
    }

    private void form(HttpServletRequest req, HttpServletResponse resp, Dish d) throws ServletException, IOException {
        req.setAttribute("d", d);
        req.setAttribute("categories", catDao.findAll());
        render(req, resp, "admin/dish/form");
    }

    private void save(HttpServletRequest req, HttpServletResponse resp, boolean create) throws ServletException, IOException {
        // Phải lấy Part trước để biết file có vượt dung lượng không
        Part img = null;
        String imgErr = null;
        try { img = req.getPart("image"); } catch (IllegalStateException e) { imgErr = "Hình ảnh vượt quá dung lượng cho phép (5MB)"; }
        if (imgErr == null) imgErr = ImageUtil.check(img);

        Dish d = new Dish(), old = null;
        if (!create) {
            Integer id = intOrNull(req, "id");
            old = id == null ? null : dao.findById(id);
            if (old == null) { Flash.error(req.getSession(), "Món ăn không tồn tại"); redirect(req, resp, "/admin/dishes"); return; }
            d.setId(old.getId());
            d.setImage(old.getImage());
        }
        d.setName(p(req, "name"));
        d.setDescription(p(req, "description"));
        d.setSelling("1".equals(req.getParameter("selling")));

        List<String> errs = new ArrayList<>();
        if (d.getName().isEmpty()) errs.add("Tên món không được để trống");
        else if (d.getName().length() > 150) errs.add("Tên món tối đa 150 ký tự");
        Integer cat = intOrNull(req, "categoryId");
        if (cat == null || !catDao.exists(cat)) errs.add("Vui lòng chọn loại món"); else d.setCategoryId(cat);
        Long price = Validator.toLong(p(req, "price"));
        if (price == null || price < 0) errs.add("Giá bán phải là số không âm"); else d.setPrice(price);
        Integer stock = Validator.toInt(p(req, "stock"));
        if (stock == null || stock < 0) errs.add("Số lượng tồn kho phải là số nguyên không âm"); else d.setStock(stock);
        if (imgErr != null) errs.add(imgErr);
        if (!errs.isEmpty()) { errors(req, errs); form(req, resp, d); return; }

        String saved = ImageUtil.save(img);
        if (saved != null) d.setImage(saved);
        if (create) dao.insert(d);
        else { dao.update(d); if (saved != null) ImageUtil.delete(old.getImage()); }
        Flash.success(req.getSession(), create ? "Đã thêm món ăn mới" : "Đã cập nhật món ăn");
        redirect(req, resp, "/admin/dishes");
    }
}
