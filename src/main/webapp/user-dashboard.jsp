<%@ page import="model.User" %>
<%
  User u = (User) session.getAttribute("user");
  if (u == null || u.getRoleId() != 3) {
      response.sendRedirect(request.getContextPath() + "/login");
      return;
  }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8" />
  <title>User Dashboard</title>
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
  display: flex;
  justify-content: center;
  align-items: center;
}

.container {
  max-width: 600px;
  width: 100%;
  background: rgba(255, 255, 255, 0.95);
  border-radius: 15px;
  padding: 40px;
  box-shadow: 
    0 10px 30px rgba(0, 0, 0, 0.1),
    0 0 0 1px rgba(212, 175, 55, 0.2);
  border: 1px solid var(--royal-gold);
  backdrop-filter: blur(5px);
}

h1 {
  color: var(--royal-blue);
  font-size: 2.2rem;
  margin-bottom: 30px;
  text-align: center;
  border-bottom: 3px solid var(--royal-gold);
  padding-bottom: 15px;
}

.welcome-message {
  text-align: center;
  margin-bottom: 30px;
  font-size: 18px;
  color: var(--text-dark);
}

.welcome-message strong {
  color: var(--dark-burgundy);
  font-size: 20px;
}

.dashboard-menu {
  list-style: none;
  padding: 0;
  margin: 0;
}

.dashboard-menu li {
  margin-bottom: 15px;
  padding: 0;
}

.dashboard-menu li:last-child {
  margin-bottom: 0;
}

.dashboard-menu a {
  display: block;
  padding: 15px 20px;
  background: rgba(212, 175, 55, 0.1);
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  border-radius: 8px;
  border: 1px solid rgba(212, 175, 55, 0.3);
  transition: all 0.3s ease;
  text-align: center;
}

.dashboard-menu a:hover {
  background: rgba(212, 175, 55, 0.2);
  color: var(--dark-burgundy);
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
  text-decoration: none;
}

.user-role {
  text-align: center;
  margin-top: 20px;
  padding: 10px;
  background: rgba(44, 62, 80, 0.1);
  border-radius: 6px;
  color: var(--royal-blue);
  font-weight: 500;
}
</style>
</head>
<body>
  <div class="container">
    <h1>User Dashboard</h1>
    
    <div class="welcome-message">
      Hello <strong><%= u.getFullName() != null ? u.getFullName() : u.getUsername() %></strong>!
    </div>

    <ul class="dashboard-menu">
      
      <li><a href="${pageContext.request.contextPath}/tasks/my">My Tasks</a></li>
      <li><a href="${pageContext.request.contextPath}/profile">My Profile</a></li>
      <li><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
    </ul>

    <div class="user-role">
      Role: Regular User
    </div>
  </div>
</body>
</html>
