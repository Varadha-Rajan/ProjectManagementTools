package servlet;

import dao.ProjectDAO;
import model.Project;
import dao.UserDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/project/details")
public class ProjectDetailsServlet extends HttpServlet {
    private final ProjectDAO projectDAO = new ProjectDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr == null) { resp.sendRedirect(req.getContextPath() + "/projects"); return; }
        try {
            int id = Integer.parseInt(idStr);
            Project p = projectDAO.findById(id);
            if (p == null) { resp.sendRedirect(req.getContextPath() + "/projects"); return; }
            List<Integer> memberIds = projectDAO.listMemberIds(id);
            // fetch user objects for members
            List<User> members = new java.util.ArrayList<>();
            for (Integer uid : memberIds) {
                User u = userDAO.findById(uid); // we'll assume you add findById in UserDAO; if not, use findByUsername variant
                if (u != null) members.add(u);
            }
            req.setAttribute("project", p);
            req.setAttribute("members", members);
            req.getRequestDispatcher("/project_details.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
