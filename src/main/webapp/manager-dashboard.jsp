<%@ page import="model.User, dao.ProjectDAO, model.Project, java.util.List" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null || u.getRoleId() != 2) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    // load projects
    ProjectDAO pdao = new ProjectDAO();
    List<Project> projects;
    try {
        projects = pdao.listAll();
    } catch (Exception e) {
        projects = new java.util.ArrayList<>();
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8"/>
    <title>Manager Dashboard</title>
   <style>
@import url('https://fonts.googleapis.com/css2?family=Cinzel:wght@400;600;700&family=Montserrat:wght@300;400;500&display=swap');

:root {
  --royal-gold: #D4AF37;
  --royal-blue: #2C3E50;
  --deep-blue: #34495E;
  --light-gold: #F0E68C;
  --dark-burgundy: #800020;
  --cream: #F5F5DC;
  --light-cream: #FAFAF5;
  --text-dark: #2C2C2C;
  --professional-gray: #ECF0F1;
}

body {
  font-family: 'Montserrat', sans-serif;
  background: 
    linear-gradient(135deg, #BDC3C7 0%, #ECF0F1 100%),
    url('https://images.unsplash.com/photo-1552664730-d307ca884978?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80') center/cover fixed;
  margin: 0;
  padding: 30px 20px;
  min-height: 100vh;
  color: var(--text-dark);
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  background: rgba(255, 255, 255, 0.95);
  border-radius: 15px;
  padding: 30px;
  box-shadow: 
    0 10px 30px rgba(0, 0, 0, 0.1),
    0 0 0 1px rgba(212, 175, 55, 0.2);
  border: 1px solid var(--royal-gold);
  position: relative;
}

.container::before {
  content: "";
  position: absolute;
  top: -2px;
  left: -2px;
  right: -2px;
  bottom: -2px;
  background: linear-gradient(45deg, var(--royal-gold), var(--royal-blue), var(--dark-burgundy), var(--royal-gold));
  border-radius: 17px;
  z-index: -1;
  opacity: 0.7;
}

h1 {
  font-family: 'Cinzel', serif;
  color: var(--royal-blue);
  font-size: 2.5rem;
  margin-bottom: 10px;
  text-align: center;
  border-bottom: 3px solid var(--royal-gold);
  padding-bottom: 15px;
  text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

h3 {
  font-family: 'Cinzel', serif;
  color: var(--royal-blue);
  font-size: 1.8rem;
  margin: 25px 0 15px 0;
  padding-bottom: 8px;
  border-bottom: 2px solid var(--royal-gold);
}

p {
  font-size: 16px;
  line-height: 1.6;
  margin-bottom: 15px;
  color: var(--text-dark);
}

strong {
  color: var(--dark-burgundy);
  font-weight: 600;
}

.top-links {
  background: rgba(212, 175, 55, 0.1);
  padding: 15px 20px;
  border-radius: 8px;
  margin-bottom: 25px;
  border-left: 4px solid var(--royal-gold);
  border: 1px solid rgba(212, 175, 55, 0.3);
}

a.button {
  display: inline-block;
  padding: 10px 20px;
  background: linear-gradient(135deg, var(--royal-blue), var(--deep-blue));
  color: white;
  border-radius: 6px;
  text-decoration: none;
  font-weight: 600;
  font-family: 'Cinzel', serif;
  transition: all 0.3s ease;
  box-shadow: 0 4px 12px rgba(44, 62, 80, 0.3);
  margin-right: 10px;
}

a.button:hover {
  background: linear-gradient(135deg, var(--deep-blue), var(--royal-blue));
  box-shadow: 0 6px 15px rgba(44, 62, 80, 0.4);
  transform: translateY(-2px);
}

/* Regular links styling */
a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
  position: relative;
  margin: 0 8px;
}

a:hover {
  color: var(--dark-burgundy);
}

a::after {
  content: "";
  position: absolute;
  bottom: -2px;
  left: 0;
  width: 0;
  height: 2px;
  background: var(--royal-gold);
  transition: width 0.3s ease;
}

a:hover::after {
  width: 100%;
}

table {
  border-collapse: collapse;
  width: 100%;
  background: white;
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
  margin: 20px 0;
  border: 1px solid rgba(212, 175, 55, 0.3);
}

th {
  background: linear-gradient(135deg, var(--royal-blue), var(--deep-blue));
  color: white;
  padding: 12px 15px;
  text-align: left;
  font-weight: 600;
  font-family: 'Cinzel', serif;
  font-size: 16px;
}

td {
  padding: 12px 15px;
  border-bottom: 1px solid rgba(212, 175, 55, 0.2);
  background: var(--light-cream);
  color: var(--text-dark);
}

tr:hover td {
  background: rgba(212, 175, 55, 0.08);
}

tr:last-child td {
  border-bottom: none;
}

/* Action links in table */
td a {
  color: var(--royal-blue);
  margin: 0 8px;
  font-weight: 600;
  font-size: 14px;
}

td a:hover {
  color: var(--dark-burgundy);
}

/* Separator for links */
.top-links a:not(.button) + a:not(.button)::before {
  content: "|";
  margin: 0 10px;
  color: var(--royal-gold);
  font-weight: normal;
}

/* No projects message */
.no-projects {
  background: rgba(212, 175, 55, 0.1);
  padding: 20px;
  border-radius: 8px;
  text-align: center;
  border-left: 4px solid var(--royal-gold);
  margin: 20px 0;
  color: var(--text-dark);
}

.no-projects a {
  color: var(--royal-blue);
  font-weight: 600;
}

.no-projects a:hover {
  color: var(--dark-burgundy);
}

/* Bottom navigation */
p:last-child {
  text-align: center;
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid rgba(212, 175, 55, 0.3);
  color: var(--text-dark);
}

p:last-child a {
  margin: 0 15px;
  font-weight: 600;
}

/* Welcome message styling */
.welcome-message {
  font-size: 18px;
  color: var(--text-dark);
  margin-bottom: 20px;
  text-align: center;
}

.welcome-message strong {
  color: var(--dark-burgundy);
  font-size: 20px;
}

/* Action buttons in table */
.actions {
  white-space: nowrap;
}

.actions a {
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 0.3s ease;
}

.actions a:hover {
  background: rgba(212, 175, 55, 0.1);
}
</style>
    
</head>
<body>
    <h1>Manager Dashboard</h1>
    <p>Welcome, <strong><%= u.getFullName() != null ? u.getFullName() : u.getUsername() %></strong></p>

    <div class="top-links">
        <a class="button" href="${pageContext.request.contextPath}/project/create">+ Create Project</a>
        &nbsp;
        
        <a href="${pageContext.request.contextPath}/profile">My Profile</a>
        &nbsp;|&nbsp;
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>

    <h3>Your Projects</h3>
    <% if (projects.isEmpty()) { %>
        <p>No projects found. <a href="${pageContext.request.contextPath}/project/create">Create first project</a></p>
    <% } else { %>
        <table>
            <tr><th>ID</th><th>Name</th><th>Start</th><th>End</th><th>Actions</th></tr>
            <% for (Project p : projects) { %>
                <tr>
                    <td><%= p.getId() %></td>
                    <td><a href="<%= request.getContextPath() %>/project/details?id=<%= p.getId() %>"><%= p.getName() %></a></td>
                    <td><%= p.getStartDate() %></td>
                    <td><%= p.getEndDate() %></td>
                    <td>
                        <a href="<%= request.getContextPath() %>/project/edit?id=<%= p.getId() %>">Edit</a>
                        &nbsp;|&nbsp;
                        <a href="<%= request.getContextPath() %>/project/details?id=<%= p.getId() %>">View</a>
                        &nbsp;|&nbsp;
                        <a href="<%= request.getContextPath() %>/add_task.jsp?projectId=<%= p.getId() %>">Add Task</a>
                    </td>
                </tr>
            <% } %>
        </table>
    <% } %>

    <p style="margin-top:20px;">
        <a href="${pageContext.request.contextPath}/profile">My Profile</a> |
        <a href="${pageContext.request.contextPath}/logout">Logout</a>
    </p>
</body>
</html>
