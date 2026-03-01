package servlet;

import dao.TaskDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Task;
import jakarta.servlet.ServletException;
import java.io.IOException;

@WebServlet("/task/delete")
public class DeleteTaskServlet extends HttpServlet {
    private final TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            Task t = taskDAO.findById(id);
            if (t != null) {
                taskDAO.delete(id);
                resp.sendRedirect(req.getContextPath()+"/project/details?id="+t.getProjectId());
            } else {
                resp.sendRedirect(req.getContextPath()+"/projects");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
