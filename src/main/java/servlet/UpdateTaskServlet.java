package servlet;

import dao.TaskDAO;
import model.Task;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/task/update")
public class UpdateTaskServlet extends HttpServlet {
    private final TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Task existing = taskDAO.findById(id);
            if (existing == null) {
                resp.sendRedirect(req.getContextPath() + "/projects");
                return;
            }

            existing.setTitle(req.getParameter("title"));
            existing.setDescription(req.getParameter("description"));
            existing.setStatus(req.getParameter("status"));

            String deadlineStr = req.getParameter("deadline");
            if (deadlineStr != null && !deadlineStr.isEmpty()) {
                existing.setDeadline(Date.valueOf(deadlineStr));
            }

            taskDAO.update(existing);

            resp.sendRedirect(req.getContextPath() + "/project/details?id=" + existing.getProjectId());
        } catch (Exception e) {
            throw new ServletException("Error updating task", e);
        }
    }
}
