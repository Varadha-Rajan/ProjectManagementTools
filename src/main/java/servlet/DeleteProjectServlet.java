package servlet;

import dao.ProjectDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/project/delete")
public class DeleteProjectServlet extends HttpServlet {
    private final ProjectDAO projectDAO = new ProjectDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) { resp.sendRedirect(req.getContextPath()+"/login"); return; }
        User u = (User) s.getAttribute("user");
        if (u.getRoleId() != 1 && u.getRoleId() != 2) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Only Manager or Admin can delete");
            return;
        }
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            projectDAO.delete(id);
            resp.sendRedirect(req.getContextPath() + "/projects");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
