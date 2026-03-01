<%@ page import="model.User, dao.ReportDAO, dao.ProjectDAO, model.Project, java.util.List, java.util.Map" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null || u.getRoleId() != 1) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    ReportDAO rdao = new ReportDAO();
    Map<String,Integer> totals;
    try {
        totals = rdao.getAdminTotals();
    } catch (Exception e) {
        totals = new java.util.HashMap<>();
        e.printStackTrace();
    }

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
    <title>Admin Dashboard</title>
    <style>
@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@300;400;500&display=swap');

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
    linear-gradient(135deg, rgba(189, 195, 199, 0.9) 0%, rgba(236, 240, 241, 0.9) 100%),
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
  backdrop-filter: blur(5px);
}

h1 {
  color: var(--royal-blue);
  font-size: 2.5rem;
  margin-bottom: 10px;
  text-align: center;
  border-bottom: 3px solid var(--royal-gold);
  padding-bottom: 15px;
}

.welcome-message {
  text-align: center;
  margin-bottom: 25px;
  font-size: 18px;
  color: var(--text-dark);
}

.welcome-message strong {
  color: var(--dark-burgundy);
  font-size: 20px;
}

.cards {
  display: flex;
  gap: 20px;
  margin-bottom: 25px;
  justify-content: center;
  flex-wrap: wrap;
}

.card {
  padding: 25px 20px;
  border: 1px solid rgba(212, 175, 55, 0.3);
  border-radius: 10px;
  min-width: 160px;
  text-align: center;
  background: rgba(212, 175, 55, 0.1);
  transition: all 0.3s ease;
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
  background: rgba(212, 175, 55, 0.15);
}

.card strong {
  font-size: 2rem;
  color: var(--royal-blue);
  display: block;
  margin-bottom: 8px;
}

.card div:last-child {
  color: var(--text-dark);
  font-weight: 600;
  font-size: 14px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.navigation {
  text-align: center;
  margin-bottom: 25px;
  padding: 15px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 8px;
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
  margin: 0 8px;
  transition: all 0.3s ease;
}

a.button:hover {
  background: linear-gradient(135deg, var(--deep-blue), var(--royal-blue));
  transform: translateY(-2px);
  box-shadow: 0 6px 15px rgba(44, 62, 80, 0.4);
  text-decoration: none;
}

h3 {
  color: var(--royal-blue);
  font-size: 1.8rem;
  margin: 25px 0 15px 0;
  padding-bottom: 8px;
  border-bottom: 2px solid var(--royal-gold);
}

.no-projects {
  text-align: center;
  padding: 30px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 8px;
  border: 1px solid rgba(212, 175, 55, 0.3);
  color: var(--text-dark);
  font-size: 16px;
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
  text-decoration: none;
  font-weight: 600;
  margin: 0 5px;
  padding: 4px 8px;
  border-radius: 4px;
  transition: all 0.3s ease;
}

td a:hover {
  color: var(--dark-burgundy);
  background: rgba(212, 175, 55, 0.1);
  text-decoration: none;
}

.reports-link {
  text-align: center;
  margin-top: 25px;
  padding-top: 20px;
  border-top: 1px solid rgba(212, 175, 55, 0.3);
}

.reports-link a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  padding: 10px 20px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 6px;
  border: 1px solid rgba(212, 175, 55, 0.3);
  transition: all 0.3s ease;
}

.reports-link a:hover {
  color: var(--dark-burgundy);
  background: rgba(212, 175, 55, 0.2);
  text-decoration: none;
}
</style>
</head>
<body>
  <div class="container">
    <h1>Admin Dashboard</h1>
    <div class="welcome-message">
      Welcome, <strong><%= u.getFullName() != null ? u.getFullName() : u.getUsername() %></strong>
    </div>

    <div class="cards">
      <div class="card">
        <strong><%= totals.getOrDefault("total_projects", 0) %></strong>
        <div>Total Projects</div>
      </div>
      <div class="card">
        <strong><%= totals.getOrDefault("total_tasks", 0) %></strong>
        <div>Total Tasks</div>
      </div>
      <div class="card">
        <strong><%= totals.getOrDefault("total_done", 0) %></strong>
        <div>Tasks Done</div>
      </div>
    </div>

    <div class="navigation">
      <a class="button" href="${pageContext.request.contextPath}/projects">Manage Projects</a>
      
      <a class="button" href="${pageContext.request.contextPath}/profile">My Profile</a>
      <a class="button" href="${pageContext.request.contextPath}/logout">Logout</a>
    </div>

    <h3>All Projects</h3>
    <% if (projects.isEmpty()) { %>
      <div class="no-projects">No projects found.</div>
    <% } else { %>
      <table>
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Start</th>
          <th>End</th>
          <th>Actions</th>
        </tr>
        <% for (Project p : projects) { %>
          <tr>
            <td><%= p.getId() %></td>
            <td><a href="<%= request.getContextPath() %>/project/details?id=<%= p.getId() %>"><%= p.getName() %></a></td>
            <td><%= p.getStartDate() %></td>
            <td><%= p.getEndDate() %></td>
            <td>
              <a href="<%= request.getContextPath() %>/project/edit?id=<%= p.getId() %>">Edit</a>
              <a href="<%= request.getContextPath() %>/project/details?id=<%= p.getId() %>">View</a>
              <a href="<%= request.getContextPath() %>/add_task.jsp?projectId=<%= p.getId() %>">Add Task</a>
            </td>
          </tr>
        <% } %>
      </table>
    <% } %>

    
  </div>
</body>
</html>
