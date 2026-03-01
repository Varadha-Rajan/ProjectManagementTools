package servlet;

import dao.ProjectDAO;
import model.Project;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/project/edit")
public class EditProjectServlet extends HttpServlet {
    private final ProjectDAO projectDAO = new ProjectDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr == null) { resp.sendRedirect(req.getContextPath() + "/projects"); return; }

        try {
            Project p = projectDAO.findById(Integer.parseInt(idStr));
            if (p == null) { resp.sendRedirect(req.getContextPath() + "/projects"); return; }
            req.setAttribute("project", p);
            req.getRequestDispatcher("/edit_project.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user") == null) { resp.sendRedirect(req.getContextPath()+"/login"); return; }
        User u = (User) s.getAttribute("user");
        // allow only Admin/Manager (or the creator) to edit
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Project p = projectDAO.findById(id);
            if (p == null) { resp.sendRedirect(req.getContextPath() + "/projects"); return; }
            if (u.getRoleId() != 1 && u.getRoleId() != 2 && u.getId() != p.getCreatedBy()) {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN, "No permission");
                return;
            }
            p.setName(req.getParameter("name"));
            p.setDescription(req.getParameter("description"));
            String sd = req.getParameter("startDate");
            String ed = req.getParameter("endDate");
            p.setStartDate(sd != null && !sd.isBlank() ? Date.valueOf(sd) : null);
            p.setEndDate(ed != null && !ed.isBlank() ? Date.valueOf(ed) : null);
            boolean ok = projectDAO.update(p);
            if (ok) resp.sendRedirect(req.getContextPath() + "/projects");
            else {
                req.setAttribute("error", "Update failed");
                req.setAttribute("project", p);
                req.getRequestDispatcher("/edit_project.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
