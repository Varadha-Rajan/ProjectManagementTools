package servlet;

import dao.ProjectDAO;
import model.Project;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/projects")
public class ProjectListServlet extends HttpServlet {
    private final ProjectDAO projectDAO = new ProjectDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            HttpSession s = req.getSession(false);
            User u = s != null ? (User) s.getAttribute("user") : null;

            List<Project> list;
            // if user logged in and role is USER, show assigned projects; else show all
            if (u != null && u.getRoleId() == 3) {
                list = projectDAO.listByUser(u.getId());
            } else {
                list = projectDAO.listAll();
            }
            req.setAttribute("projects", list);
            req.getRequestDispatcher("/projects.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
