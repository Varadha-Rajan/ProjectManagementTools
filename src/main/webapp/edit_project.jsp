<%@ page import="model.Project,model.User" %>
<%
  User u=(User)session.getAttribute("user");
  if(u==null){response.sendRedirect(request.getContextPath()+"/login");return;}
  Project p=(Project)request.getAttribute("project");
  if(p==null){response.sendRedirect(request.getContextPath()+"/projects");return;}
%>
<!DOCTYPE html>
<html>
<head><title>Edit Project</title>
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
    linear-gradient(135deg, #BDC3C7 0%, #ECF0F1 100%);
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
}

h2 {
  color: var(--royal-blue);
  font-size: 2rem;
  margin-bottom: 30px;
  text-align: center;
  border-bottom: 3px solid var(--royal-gold);
  padding-bottom: 15px;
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
  padding: 12px 15px;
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
  padding: 14px;
  margin: 20px 0 15px;
  background: linear-gradient(135deg, var(--royal-blue), var(--deep-blue));
  color: white;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  font-size: 16px;
  font-weight: 600;
  transition: all 0.3s ease;
}

button:hover {
  background: linear-gradient(135deg, var(--deep-blue), var(--royal-blue));
  transform: translateY(-2px);
}

p {
  text-align: center;
  margin-top: 20px;
}

a {
  color: var(--royal-blue);
  text-decoration: none;
  font-weight: 600;
  transition: color 0.3s ease;
  padding: 8px 16px;
  background: rgba(212, 175, 55, 0.1);
  border-radius: 6px;
  border: 1px solid rgba(212, 175, 55, 0.3);
}

a:hover {
  color: var(--dark-burgundy);
  background: rgba(212, 175, 55, 0.2);
}

/* Hidden inputs styling */
input[type="hidden"] {
  display: none;
}

/* Required field indicator */
label:after {
  content: " *";
  color: var(--dark-burgundy);
}
</style>
</head>
<body>
  <div class="container">
    <h2>Edit Project</h2>
    <form action="${pageContext.request.contextPath}/project/edit" method="post">
      <input type="hidden" name="id" value="<%=p.getId()%>"/>
      <label>Name</label>
      <input type="text" name="name" value="<%=p.getName()%>" required/>
      
      <label>Description</label>
      <textarea name="description"><%=p.getDescription()%></textarea>
      
      <label>Start Date</label>
      <input type="date" name="startDate" value="<%=p.getStartDate()%>"/>
      
      <label>End Date</label>
      <input type="date" name="endDate" value="<%=p.getEndDate()%>"/>
      
      <button type="submit">Update</button>
    </form>
    <p><a href="${pageContext.request.contextPath}/projects">Back to Projects</a></p>
  </div>
</body>
</html>
