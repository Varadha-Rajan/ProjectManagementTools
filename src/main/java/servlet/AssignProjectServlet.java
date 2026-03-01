package servlet;

import dao.ProjectDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/project/assign")
public class AssignProjectServlet extends HttpServlet {
    private final ProjectDAO projectDAO = new ProjectDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) { resp.sendRedirect(req.getContextPath()+"/login"); return; }
        User u = (User) s.getAttribute("user");
        if (u.getRoleId() != 1 && u.getRoleId() != 2) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Only Manager/Admin can assign members");
            return;
        }

        try {
            int projectId = Integer.parseInt(req.getParameter("projectId"));
            int userId = Integer.parseInt(req.getParameter("userId"));
            String roleInProject = req.getParameter("roleInProject");
            if (roleInProject == null) roleInProject = "Member";
            projectDAO.assignMember(projectId, userId, u.getId(), roleInProject);
            resp.sendRedirect(req.getContextPath() + "/project/details?id=" + projectId);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
