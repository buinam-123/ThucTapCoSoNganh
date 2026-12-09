package cantin.controller;

import cantin.dao.CategoryDAO;
import cantin.dao.DishDAO;
import cantin.model.Dish;
import cantin.model.DishFilter;
import cantin.model.Page;
import cantin.util.Flash;
import cantin.util.Validator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/** UC: Xem chi tiết món ăn (/dish) và Tìm kiếm món ăn + Lọc kết quả (/menu). */
@WebServlet({"/menu", "/dish"})
public class DishController extends BaseController {
    private static final int PAGE_SIZE = 8;
    private final DishDAO dishDao = new DishDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if ("/dish".equals(req.getServletPath())) detail(req, resp);
        else list(req, resp);
    }

    private void detail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer id = intOrNull(req, "id");
        Dish d = id == null ? null : dishDao.findById(id);
        if (d == null) {                                   // luồng rẽ nhánh 1
            Flash.error(req.getSession(), "Món ăn không tồn tại");
            redirect(req, resp, "/menu");
            return;
        }
        req.setAttribute("d", d);
        render(req, resp, "dish/detail");
    }

    private void list(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = p(req, "keyword"), cat = p(req, "categoryId"), minP = p(req, "minPrice"),
                maxP = p(req, "maxPrice"), minR = p(req, "minRating"), sort = p(req, "sort");

        // Kiểm tra tiêu chí lọc
        List<String> errs = new ArrayList<>();
        Long min = null, max = null;
        Double rating = null;
        Integer catId = cat.isEmpty() ? null : Validator.toInt(cat);
        if (!minP.isEmpty() && ((min = Validator.toLong(minP)) == null || min < 0)) errs.add("Giá thấp nhất không hợp lệ");
        if (!maxP.isEmpty() && ((max = Validator.toLong(maxP)) == null || max < 0)) errs.add("Giá cao nhất không hợp lệ");
        if (!minR.isEmpty() && ((rating = Validator.toDouble(minR)) == null || rating < 0 || rating > 5))
            errs.add("Điểm đánh giá phải nằm trong khoảng 0 - 5");
        if (errs.isEmpty() && min != null && max != null && min > max) errs.add("Giá thấp nhất không được lớn hơn giá cao nhất");

        // Tiêu chí không hợp lệ -> báo lỗi và chỉ giữ lại từ khóa (danh sách cũ)
        DishFilter f = new DishFilter();
        f.setKeyword(keyword);
        StringBuilder qs = new StringBuilder();
        if (!keyword.isEmpty()) qs.append("keyword=").append(enc(keyword)).append('&');
        if (errs.isEmpty()) {
            f.setCategoryId(catId); f.setMinPrice(min); f.setMaxPrice(max); f.setMinRating(rating); f.setSort(sort);
            if (catId != null) qs.append("categoryId=").append(catId).append('&');
            if (min != null) qs.append("minPrice=").append(min).append('&');
            if (max != null) qs.append("maxPrice=").append(max).append('&');
            if (rating != null) qs.append("minRating=").append(rating).append('&');
            if (!sort.isEmpty()) qs.append("sort=").append(enc(sort)).append('&');
        } else {
            errors(req, errs);
        }

        Page<Dish> pg = dishDao.search(f, intParam(req, "page", 1), PAGE_SIZE);
        if (pg.getTotal() == 0) req.setAttribute("suggest", dishDao.bestSellers(4));   // gợi ý món bán chạy
        req.setAttribute("pg", pg);
        req.setAttribute("pageBase", req.getContextPath() + "/menu?" + qs);
        req.setAttribute("categories", new CategoryDAO().findAll());
        render(req, resp, "dish/list");
    }
}
