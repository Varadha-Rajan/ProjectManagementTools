<%@ page import="model.User" %>
<%
  User u = (User) session.getAttribute("user");
  if (u==null){response.sendRedirect(request.getContextPath()+"/login");return;}
%>
<!DOCTYPE html>
<html>
<head><title>Profile</title>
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
  display: flex;
  justify-content: center;
  align-items: center;
}

.container {
  max-width: 500px;
  width: 100%;
  background: rgba(255, 255, 255, 0.95);
  border-radius: 15px;
  padding: 40px;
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

h2 {
  font-family: 'Cinzel', serif;
  color: var(--royal-blue);
  font-size: 2.2rem;
  margin-bottom: 30px;
  text-align: center;
  border-bottom: 3px solid var(--royal-gold);
  padding-bottom: 15px;
  text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
}

.profile-info {
  background: rgba(212, 175, 55, 0.05);
  border-radius: 10px;
  padding: 25px;
  border: 1px solid rgba(212, 175, 55, 0.2);
  margin-bottom: 25px;
}

.profile-item {
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 1px solid rgba(212, 175, 55, 0.1);
}

.profile-item:last-child {
  border-bottom: none;
  margin-bottom: 0;
  padding-bottom: 0;
}

b {
  color: var(--royal-blue);
  font-weight: 600;
  display: block;
  margin-bottom: 5px;
  font-size: 14px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

p {
  margin: 0;
  font-size: 16px;
  color: var(--text-dark);
  padding-left: 10px;
}

.profile-value {
  font-size: 18px;
  font-weight: 500;
  color: var(--deep-blue);
  background: rgba(255, 255, 255, 0.7);
  padding: 8px 12px;
  border-radius: 6px;
  border-left: 3px solid var(--royal-gold);
}

.role-badge {
  display: inline-block;
  padding: 4px 12px;
  background: linear-gradient(135deg, var(--royal-blue), var(--deep-blue));
  color: white;
  border-radius: 20px;
  font-size: 14px;
  font-weight: 600;
  margin-left: 10px;
}

.logout-section {
  text-align: center;
  margin-top: 30px;
  padding-top: 20px;
  border-top: 1px solid rgba(212, 175, 55, 0.3);
}

a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
  position: relative;
  display: inline-block;
  padding: 10px 20px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 6px;
  border: 1px solid rgba(212, 175, 55, 0.3);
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

a:hover {
  color: var(--dark-burgundy);
  background: rgba(212, 175, 55, 0.2);
  transform: translateY(-2px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

a:hover::after {
  width: 100%;
}

/* Role specific colors */
.role-admin {
  background: linear-gradient(135deg, #800020, #A52A2A);
}

.role-manager {
  background: linear-gradient(135deg, #2C3E50, #34495E);
}

.role-user {
  background: linear-gradient(135deg, #27AE60, #2ECC71);
}

/* Profile header styling */
.profile-header {
  text-align: center;
  margin-bottom: 30px;
}

.profile-avatar {
  width: 80px;
  height: 80px;
  background: linear-gradient(135deg, var(--royal-gold), var(--light-gold));
  border-radius: 50%;
  margin: 0 auto 15px;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 2rem;
  color: var(--royal-blue);
  font-weight: bold;
  border: 3px solid var(--royal-gold);
}
</style>
</head>


<body>
  <div class="container">
    <div class="profile-header">
      <div class="profile-avatar">
        <%= u.getFullName() != null ? u.getFullName().charAt(0) : u.getUsername().charAt(0) %>
      </div>
      <h2>My Profile</h2>
    </div>
    
    <div class="profile-info">
      <div class="profile-item">
        <b>Username</b>
        <p class="profile-value"><%= u.getUsername() %></p>
      </div>
      
      <div class="profile-item">
        <b>Email</b>
        <p class="profile-value"><%= u.getEmail() %></p>
      </div>
      
      <div class="profile-item">
        <b>Full Name</b>
        <p class="profile-value"><%= u.getFullName() %></p>
      </div>
      
      <div class="profile-item">
    <b>Role</b>
    <p class="profile-value">
        <%= u.getRoleId() == 1 ? "Admin" : (u.getRoleId() == 2 ? "Manager" : "User") %>
        <span class="role-badge">
            <%= u.getRoleId() %>
        </span>
    </p>
</div>

<div class="logout-section">
    <a href="${pageContext.request.contextPath}/logout">Logout</a>
</div>
  </div>
</body>
</html>
