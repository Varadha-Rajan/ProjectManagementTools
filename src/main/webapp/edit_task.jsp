<%@ page import="model.Task" %>
<%
    Task t = (Task) request.getAttribute("task");
    if (t == null) {
        response.sendRedirect(request.getContextPath() + "/projects");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Task</title>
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

.box {
  max-width: 500px;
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

label {
  display: block;
  margin-bottom: 8px;
  font-weight: 600;
  color: var(--royal-blue);
  font-size: 16px;
}

input[type="text"],
input[type="date"],
textarea,
select {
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
textarea:focus,
select:focus {
  outline: none;
  border-color: var(--royal-gold);
  box-shadow: 0 0 0 3px rgba(212, 175, 55, 0.2);
  background: white;
}

textarea {
  min-height: 100px;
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
</style>
</head>
<body>
<div class="box">
    <h2>Edit Task</h2>

    <form action="${pageContext.request.contextPath}/task/update" method="post">
        <input type="hidden" name="id" value="<%=t.getId()%>" />
        <input type="hidden" name="projectId" value="<%=t.getProjectId()%>" />

        <label>Title</label>
        <input type="text" name="title" value="<%=t.getTitle()%>" required />

        <label>Description</label>
        <textarea name="description"><%=t.getDescription()%></textarea>

        <label>Status</label>
        <select name="status">
            <option value="To Do" <%= "To Do".equals(t.getStatus()) ? "selected" : "" %>>To Do</option>
            <option value="In Progress" <%= "In Progress".equals(t.getStatus()) ? "selected" : "" %>>In Progress</option>
            <option value="Done" <%= "Done".equals(t.getStatus()) ? "selected" : "" %>>Done</option>
        </select>

        <label>Deadline</label>
        <input type="date" name="deadline"
               value="<%= t.getDeadline()!=null ? t.getDeadline().toString() : "" %>" />

        <button type="submit">Update Task</button>
    </form>

    <p><a href="${pageContext.request.contextPath}/project/details?id=<%=t.getProjectId()%>">
        ← Back to Project
    </a></p>
</div>
</body>
</html>
