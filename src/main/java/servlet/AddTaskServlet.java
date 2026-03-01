package servlet;

import dao.TaskDAO;
import model.Task;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/task/add")
public class AddTaskServlet extends HttpServlet {
    private final TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        User u = (User) (s != null ? s.getAttribute("user") : null);
        if (u == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            Task t = new Task();
            t.setProjectId(Integer.parseInt(req.getParameter("projectId")));
            t.setTitle(req.getParameter("title"));
            t.setDescription(req.getParameter("description"));

            // parse assignedTo safely
            String assignedStr = req.getParameter("assignedTo");
            int assignedTo = 0;
            if (assignedStr != null && !assignedStr.isBlank()) {
                try {
                    assignedTo = Integer.parseInt(assignedStr.trim());
                } catch (NumberFormatException ex) {
                    assignedTo = 0;
                }
            }
            t.setAssignedTo(assignedTo); // 0 means unassigned

            String status = req.getParameter("status");
            t.setStatus(status != null ? status : "To Do");

            String dl = req.getParameter("deadline");
            if (dl != null && !dl.isBlank()) {
                t.setDeadline(Date.valueOf(dl));
            } else {
                t.setDeadline(null);
            }

            t.setCreatedBy(u.getId());

            // TaskDAO.create should handle assignedTo==0 (use NULL in SQL)
            taskDAO.create(t);

            resp.sendRedirect(req.getContextPath() + "/project/details?id=" + t.getProjectId());
        } catch (Exception e) {
            throw new ServletException("Error adding task", e);
        }
    }
}
