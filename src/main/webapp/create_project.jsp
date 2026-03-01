<%@ page import="model.User" %>
<%
  User u=(User)session.getAttribute("user");
  if(u==null|| (u.getRoleId()!=1 && u.getRoleId()!=2)){
    response.sendRedirect(request.getContextPath()+"/login");return;
  }
%>
<!DOCTYPE html>
<html>
<head><title>Create Project</title></head>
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
  max-width: 600px;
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

form {
  width: 100%;
}

label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: var(--royal-blue);
  font-size: 16px;
}

input[type="text"],
input[type="date"],
textarea {
  width: 100%;
  padding: 14px 16px;
  margin-bottom: 20px;
  border: 2px solid rgba(212, 175, 55, 0.3);
  border-radius: 8px;
  background: rgba(255, 255, 255, 0.9);
  font-family: 'Montserrat', sans-serif;
  font-size: 15px;
  transition: all 0.3s ease;
  box-sizing: border-box;
}

input[type="text"]:focus,
input[type="date"]:focus,
textarea:focus {
  outline: none;
  border-color: var(--royal-gold);
  box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.2);
  background: white;
}

textarea {
  min-height: 120px;
  resize: vertical;
}

button {
  width: 100%;
  padding: 16px;
  margin: 20px 0 15px;
  background: linear-gradient(135deg, var(--royal-blue), var(--deep-blue));
  color: white;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-family: 'Cinzel', serif;
  font-size: 18px;
  font-weight: 600;
  letter-spacing: 1px;
  transition: all 0.3s ease;
  box-shadow: 0 4px 15px rgba(44, 62, 80, 0.3);
  position: relative;
  overflow: hidden;
}

button::before {
  content: "";
  position: absolute;
  top: 0;
  left: -100%;
  width: 100%;
  height: 100%;
  background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
  transition: 0.5s;
}

button:hover {
  background: linear-gradient(135deg, var(--deep-blue), var(--royal-blue));
  box-shadow: 0 6px 20px rgba(44, 62, 80, 0.5);
  transform: translateY(-2px);
}

button:hover::before {
  left: 100%;
}

button:active {
  transform: translateY(0);
}

p {
  text-align: center;
  margin-top: 25px;
  color: var(--text-dark);
}

a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
  position: relative;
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
}

a:hover::after {
  width: 100%;
}

/* Form group styling */
.form-group {
  margin-bottom: 25px;
}

/* Required field indicator */
label:after {
  content: " *";
  color: var(--dark-burgundy);
}

/* Back link styling */
.back-link {
  display: inline-block;
  margin-top: 10px;
  padding: 8px 16px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 6px;
  border: 1px solid rgba(212, 175, 55, 0.3);
  transition: all 0.3s ease;
}

.back-link:hover {
  background: rgba(212, 175, 55, 0.2);
  transform: translateX(-5px);
}
</style>
<body>
<div class="container">
<h2>Create Project</h2>
<form action="${pageContext.request.contextPath}/project/create" method="post">
  <label>Name</label><br/><input type="text" name="name" required/><br/>
  <label>Description</label><br/><textarea name="description"></textarea><br/>
  <label>Start Date</label><br/><input type="date" name="startDate"/><br/>
  <label>End Date</label><br/><input type="date" name="endDate"/><br/>
  <button type="submit">Save</button>
</form>
<p><a href="${pageContext.request.contextPath}/projects">Back to projects</a></p>
</div>
</body>
</html>
