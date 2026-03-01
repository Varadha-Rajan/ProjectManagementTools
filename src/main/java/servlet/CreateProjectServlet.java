package servlet;

import dao.ProjectDAO;
import model.Project;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/project/create")
public class CreateProjectServlet extends HttpServlet {
    private final ProjectDAO projectDAO = new ProjectDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // show form
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getRequestDispatcher("/create_project.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        User u = (User) s.getAttribute("user");
        // Only Manager or Admin allowed to create
        if (u.getRoleId() != 1 && u.getRoleId() != 2) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN, "Only Manager or Admin can create projects.");
            return;
        }

        String name = req.getParameter("name");
        String desc = req.getParameter("description");
        String sd = req.getParameter("startDate");
        String ed = req.getParameter("endDate");

        Project p = new Project();
        p.setName(name);
        p.setDescription(desc);
        p.setStartDate(sd != null && !sd.isBlank() ? Date.valueOf(sd) : null);
        p.setEndDate(ed != null && !ed.isBlank() ? Date.valueOf(ed) : null);
        p.setCreatedBy(u.getId());

        try {
            boolean ok = projectDAO.create(p);
            if (ok) {
                resp.sendRedirect(req.getContextPath() + "/projects");
            } else {
                req.setAttribute("error", "Unable to create project");
                req.getRequestDispatcher("/create_project.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/create_project.jsp").forward(req, resp);
        }
    }
}
