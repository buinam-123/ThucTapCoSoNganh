package cantin.controller;

import cantin.dao.DishDAO;
import cantin.dao.NewsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/home")
public class HomeController extends BaseController {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("bestDishes", new DishDAO().bestSellers(4));
        req.setAttribute("latestNews", new NewsDAO().latest(3));
        render(req, resp, "home");
    }
}
