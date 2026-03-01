package servlet;

import dao.TaskDAO;
import model.Task;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/task/edit")
public class TaskEditServlet extends HttpServlet {
    private final TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1️⃣ Read ?id=... from URL
        String idStr = req.getParameter("id");
        if (idStr == null) {
            resp.sendRedirect(req.getContextPath() + "/projects");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);

            // 2️⃣ Get task details from DB
            Task t = taskDAO.findById(id);
            if (t == null) {
                resp.sendRedirect(req.getContextPath() + "/projects");
                return;
            }

            // 3️⃣ Store task in request scope
            req.setAttribute("task", t);

            // 4️⃣ Forward to edit_task.jsp
            req.getRequestDispatcher("/edit_task.jsp").forward(req, resp);

        } catch (Exception e) {
            throw new ServletException("Error loading task", e);
        }
    }
}
