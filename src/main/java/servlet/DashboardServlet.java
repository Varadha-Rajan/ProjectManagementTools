package servlet;

import model.User;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;

/**
 * Minimal DashboardServlet that only enforces login+role then forwards
 * to your existing admin-dashboard.jsp. This isolates mapping/publishing issues.
 */
@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User u = (session != null) ? (User) session.getAttribute("user") : null;

        if (u == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (u.getRoleId() != 1 && u.getRoleId() != 2) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        // FORWARD to the JSP that you confirmed exists.
        req.getRequestDispatcher("/admin-dashboard.jsp").forward(req, resp);
    }
}
