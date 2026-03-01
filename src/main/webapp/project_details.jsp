<%@ page import="model.Project,model.User,model.Task,java.util.List,dao.TaskDAO,dao.UserDAO" %>
<%
    // project object & members should already be set by ProjectDetailsServlet
    Project p = (Project) request.getAttribute("project");
    List<User> members = (List<User>) request.getAttribute("members");
    if (p == null) {
        response.sendRedirect(request.getContextPath() + "/projects");
        return;
    }

    User currentUser = (User) session.getAttribute("user");

    // Load tasks for this project
    TaskDAO taskDAO = new TaskDAO();
    List<Task> tasks = null;
    try {
        tasks = taskDAO.listByProject(p.getId());
    } catch (Exception ex) {
        // if error, show empty list and print to console
        tasks = new java.util.ArrayList<>();
        ex.printStackTrace();
    }

    // Helper to get user name for assignedTo
    UserDAO userDAO = new UserDAO();
%>
<!DOCTYPE html>
<html>
<head>
    <title>Project - <%= p.getName() %></title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        table, th, td { border: 1px solid #ddd; padding: 8px; }
        th { background: #f4f4f4; text-align: left; }
        .actions form { display: inline; margin: 0; padding: 0; }
        .small-btn { padding: 6px 10px; margin-right:6px; }
    </style>
</head>
<body>
<h2>Project: <%= p.getName() %></h2>
<p><strong>Description:</strong> <%= p.getDescription() != null ? p.getDescription() : "-" %></p>
<p><strong>Start:</strong> <%= p.getStartDate() %> &nbsp; <strong>End:</strong> <%= p.getEndDate() %></p>

<h3>Members</h3>
<ul>
    <% if (members != null && !members.isEmpty()) {
           for (User m : members) { %>
               <li><%= m.getFullName() != null ? m.getFullName() : m.getUsername() %> (<%= m.getUsername() %>)</li>
    <%     }
       } else { %>
        <li>No members assigned</li>
    <% } %>
</ul>

<hr/>

<h3>Tasks</h3>

<% if (tasks == null || tasks.isEmpty()) { %>
    <p>No tasks found for this project.</p>
<% } else { %>
    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Assigned To</th>
            <th>Status</th>
            <th>Deadline</th>
            <th>Actions</th>
        </tr>
        <%
            for (Task t : tasks) {
                String assigneeName = "-";
                try {
                    if (t.getAssignedTo() > 0) {
                        User au = userDAO.findById(t.getAssignedTo());
                        if (au != null) assigneeName = au.getFullName() != null ? au.getFullName() : au.getUsername();
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
        %>
        <tr>
            <td><%= t.getId() %></td>
            <td><%= t.getTitle() %></td>
            <td><%= assigneeName %></td>
            <td><%= t.getStatus() %></td>
            <td><%= t.getDeadline() %></td>
            <td class="actions">
                <%-- Edit: open edit form (served by TaskEditServlet) --%>
                <a class="small-btn" href="<%= request.getContextPath() %>/task/edit?id=<%= t.getId() %>">Edit</a>

                <%-- Delete: posts to DeleteTaskServlet (already implemented) --%>
                <form action="<%= request.getContextPath() %>/task/delete" method="post" onsubmit="return confirm('Delete this task?');" style="display:inline">
                    <input type="hidden" name="id" value="<%= t.getId() %>"/>
                    <button type="submit" class="small-btn">Delete</button>
                </form>

                <%-- Quick status change form (optional) --%>
                <form action="<%= request.getContextPath() %>/task/update" method="post" style="display:inline">
                    <input type="hidden" name="id" value="<%= t.getId() %>"/>
                    <input type="hidden" name="title" value="<%= t.getTitle().replace("\"","'") %>"/>
                    <input type="hidden" name="description" value="<%= t.getDescription() != null ? t.getDescription().replace("\"","'") : "" %>"/>
                    <label>
                        <select name="status">
                            <option <%= "To Do".equals(t.getStatus()) ? "selected" : "" %> >To Do</option>
                            <option <%= "In Progress".equals(t.getStatus()) ? "selected" : "" %> >In Progress</option>
                            <option <%= "Done".equals(t.getStatus()) ? "selected" : "" %> >Done</option>
                        </select>
                    </label>
                    <input type="date" name="deadline" value="<%= t.getDeadline() != null ? t.getDeadline().toString() : "" %>"/>
                    <button type="submit" class="small-btn">Update</button>
                </form>
            </td>
        </tr>
        <% } %>
    </table>
<% } %>

<%-- Add Task button visible to Admin/Manager only --%>
<% if (currentUser != null && (currentUser.getRoleId() == 1 || currentUser.getRoleId() == 2)) { %>
    <p><a href="<%= request.getContextPath() %>/add_task.jsp?projectId=<%= p.getId() %>">+ Add Task</a></p>
<% } %>

<p><a href="<%= request.getContextPath() %>/projects">Back to Projects</a></p>
</body>
</html>
