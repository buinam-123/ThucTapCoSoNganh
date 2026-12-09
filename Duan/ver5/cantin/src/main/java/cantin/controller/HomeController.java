package cantin.controller;

import cantin.dao.CategoryDAO;
import cantin.dao.DishDAO;
import cantin.dao.NewsDAO;
import cantin.model.Category;
import cantin.model.Dish;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/home")
public class HomeController extends BaseController {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        DishDAO dishDao = new DishDAO();
        List<Dish> best = dishDao.bestSellers(8);
        List<Category> categories = new CategoryDAO().findAll();

        // Mỗi nhóm món một mục, tối đa 4 món (nhóm rỗng thì bỏ qua)
        Map<Category, List<Dish>> sections = new LinkedHashMap<>();
        for (Category c : categories) {
            List<Dish> list = dishDao.byCategory(c.getId(), 4);
            if (!list.isEmpty()) sections.put(c, list);
        }

        req.setAttribute("bestDishes", best);
        req.setAttribute("featured", best.isEmpty() ? null : best.get(0));
        req.setAttribute("categories", categories);
        req.setAttribute("sections", sections);
        req.setAttribute("dishCount", dishDao.countSelling());
        req.setAttribute("latestNews", new NewsDAO().latest(3));
        render(req, resp, "home");
    }
}
