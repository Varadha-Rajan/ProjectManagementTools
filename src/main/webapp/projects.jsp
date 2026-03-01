<%@ page import="java.util.List,model.Project,model.User" %>
<%
  User u=(User)session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head><title>Projects</title>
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

h2 {
  color: var(--royal-blue);
  font-size: 2.2rem;
  margin-bottom: 25px;
  text-align: center;
  border-bottom: 3px solid var(--royal-gold);
  padding-bottom: 15px;
}

.create-project {
  text-align: center;
  margin-bottom: 25px;
}

.create-project a {
  display: inline-block;
  padding: 12px 24px;
  background: linear-gradient(135deg, var(--royal-blue), var(--deep-blue));
  color: white;
  border-radius: 6px;
  text-decoration: none;
  font-weight: 600;
  transition: all 0.3s ease;
}

.create-project a:hover {
  background: linear-gradient(135deg, var(--deep-blue), var(--royal-blue));
  transform: translateY(-2px);
  box-shadow: 0 6px 15px rgba(44, 62, 80, 0.4);
  text-decoration: none;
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

/* Project name link */
td a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
}

td a:hover {
  color: var(--dark-burgundy);
  text-decoration: none;
}

/* Action links */
.actions {
  white-space: nowrap;
}

.actions a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  margin-right: 10px;
  padding: 6px 12px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 4px;
  border: 1px solid rgba(212, 175, 55, 0.3);
  transition: all 0.3s ease;
}

.actions a:hover {
  color: var(--dark-burgundy);
  background: rgba(212, 175, 55, 0.2);
  text-decoration: none;
}

/* Delete button styling */
.actions form {
  display: inline;
}

.actions button[type="submit"] {
  padding: 6px 12px;
  background: linear-gradient(135deg, #800020, #A52A2A);
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-weight: 600;
  font-size: 14px;
  transition: all 0.3s ease;
}

.actions button[type="submit"]:hover {
  background: linear-gradient(135deg, #A52A2A, #800020);
  transform: translateY(-1px);
}

.back-link {
  text-align: center;
  margin-top: 25px;
}

.back-link a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  padding: 10px 20px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 6px;
  border: 1px solid rgba(212, 175, 55, 0.3);
  transition: all 0.3s ease;
}

.back-link a:hover {
  color: var(--dark-burgundy);
  background: rgba(212, 175, 55, 0.2);
  text-decoration: none;
}

/* Role-based styling */
.admin-actions {
  background: rgba(212, 175, 55, 0.05);
  padding: 15px;
  border-radius: 8px;
  margin-bottom: 20px;
  border-left: 4px solid var(--royal-gold);
}
</style>
</head>
<body>
  <div class="container">
    <h2>Projects</h2>
    
    <% if(u != null && (u.getRoleId() == 1 || u.getRoleId() == 2)) { %>
      <div class="create-project">
        <a href="${pageContext.request.contextPath}/project/create">+ Create Project</a>
      </div>
    <% } %>

    <table>
      <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Start</th>
        <th>End</th>
        <th>Actions</th>
      </tr>
      <%
        List<Project> list = (List<Project>) request.getAttribute("projects");
        if(list != null) {
          for(Project p : list) {
      %>
      <tr>
        <td><%= p.getId() %></td>
        <td><a href="${pageContext.request.contextPath}/project/details?id=<%= p.getId() %>"><%= p.getName() %></a></td>
        <td><%= p.getStartDate() %></td>
        <td><%= p.getEndDate() %></td>
        <td class="actions">
          <% if(u != null && (u.getRoleId() == 1 || u.getRoleId() == 2)) { %>
            <a href="${pageContext.request.contextPath}/project/edit?id=<%= p.getId() %>">Edit</a>
            <form action="${pageContext.request.contextPath}/project/delete" method="post">
              <input type="hidden" name="id" value="<%= p.getId() %>"/>
              <button type="submit" onclick="return confirm('Delete this project?')">Delete</button>
            </form>
          <% } %>
        </td>
      </tr>
      <% } } %>
    </table>

    <div class="back-link">
      <a href="${pageContext.request.contextPath}/manager-dashboard.jsp">Back to Dashboard</a>
    </div>
  </div>
</body>
</html>
