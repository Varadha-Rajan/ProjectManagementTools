package servlet;

import dao.ReportDAO;
import model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Map;

@WebServlet("/report/data")
public class ReportDataServlet extends HttpServlet {
    private final ReportDAO dao = new ReportDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        User u = (s != null) ? (User) s.getAttribute("user") : null;
        if (u == null) { resp.sendError(401); return; }
        if (u.getRoleId() != 1 && u.getRoleId() != 2) { resp.sendError(403); return; }

        Integer pid = null, aid = null;
        String status = req.getParameter("statusFilter");
        try {
            if (req.getParameter("projectId") != null && !req.getParameter("projectId").isBlank())
                pid = Integer.parseInt(req.getParameter("projectId"));
            if (req.getParameter("assignedTo") != null && !req.getParameter("assignedTo").isBlank())
                aid = Integer.parseInt(req.getParameter("assignedTo"));
        } catch (NumberFormatException ignored) {}

        try {
            Map<String,Integer> map = dao.getTaskStatusCounts(pid, aid, status);
            StringBuilder json = new StringBuilder("{");
            boolean first = true;
            for (Map.Entry<String,Integer> e : map.entrySet()) {
                if (!first) json.append(",");
                json.append("\"").append(e.getKey()).append("\":").append(e.getValue());
                first = false;
            }
            json.append("}");
            resp.setContentType("application/json");
            resp.getWriter().write(json.toString());
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
