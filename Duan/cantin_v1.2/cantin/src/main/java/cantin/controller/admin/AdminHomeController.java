package cantin.controller.admin;

import cantin.controller.BaseController;
import cantin.dao.ContactDAO;
import cantin.dao.OrderDAO;
import cantin.model.Contact;
import cantin.model.Order;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin")
public class AdminHomeController extends BaseController {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("pendingOrders", new OrderDAO().countByStatus(Order.PENDING));
        req.setAttribute("unreadContacts", new ContactDAO().countByStatus(Contact.UNREAD));
        render(req, resp, "admin/dashboard");
    }
}
