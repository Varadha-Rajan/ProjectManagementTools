package servlet;

import dao.UserDAO;
import model.User;
import org.mindrot.jbcrypt.BCrypt;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // JSPs are at WebContent root now
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String fullName = req.getParameter("fullName");
        String role = req.getParameter("role");

        if (username == null || password == null) {
            req.setAttribute("error", "Username and password required");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        int roleId = 3; // default USER
        if (role != null) {
            role = role.trim().toUpperCase();
            if ("ADMIN".equals(role)) roleId = 1;
            else if ("MANAGER".equals(role)) roleId = 2;
        }

        User user = new User();
        user.setUsername(username.trim());
        user.setEmail(email != null ? email.trim() : null);
        user.setFullName(fullName != null ? fullName.trim() : null);
        user.setRoleId(roleId);
        user.setPasswordHash(BCrypt.hashpw(password, BCrypt.gensalt()));

        try {
            boolean ok = userDAO.register(user);
            if (ok) {
                resp.sendRedirect(req.getContextPath() + "/login?registered=1");
            } else {
                req.setAttribute("error", "Registration failed (possible duplicate).");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Server error: " + e.getMessage());
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }
}
