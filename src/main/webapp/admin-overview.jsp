<%@ page import="java.util.Map,java.util.List" %>
<%
Map<String,Integer> totals = (Map<String,Integer>)request.getAttribute("totals");
List<Map<String,Object>> projectSummary = (List<Map<String,Object>>)request.getAttribute("projectSummary");
List<Map<String,Object>> users = (List<Map<String,Object>>)request.getAttribute("users");
List<Map<String,Object>> projects = (List<Map<String,Object>>)request.getAttribute("projects");
%>
<!DOCTYPE html>
<html>
<head>
<title>Reports & Charts</title>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
body { font-family: Arial; padding: 20px; }
.card { display:inline-block; border:1px solid #ddd; padding:10px; margin:5px; border-radius:6px; min-width:150px; text-align:center;}
.controls select { margin:5px; }
#charts { display:flex; gap:40px; margin-top:20px; }
canvas { background:#fff; border-radius:8px; box-shadow:0 0 5px #ccc; }
</style>
</head>
<body>
<h2>📊 Reports & Dashboard</h2>

<div>
  <div class="card"><b>Total Projects</b><br><%=totals.getOrDefault("total_projects",0)%></div>
  <div class="card"><b>Total Tasks</b><br><%=totals.getOrDefault("total_tasks",0)%></div>
  <div class="card"><b>Tasks Done</b><br><%=totals.getOrDefault("total_done",0)%></div>
</div>

<h3>Project Progress</h3>
<table border="1" cellpadding="6">
<tr><th>Project</th><th>Total</th><th>Done</th><th>Completion %</th></tr>
<% for (Map<String,Object> p : projectSummary) {
     int total=((Number)p.get("total_tasks")).intValue();
     int done=((Number)p.get("done_tasks")).intValue();
     int pct= total>0?(int)Math.round(100.0*done/total):0;
%>
<tr><td><%=p.get("name")%></td><td><%=total%></td><td><%=done%></td><td><%=pct%>%</td></tr>
<% } %>
</table>

<div class="controls">
  <label>Project:
    <select id="projectSelect">
      <option value="">All</option>
      <% for (Map<String,Object> p : projects) { %>
        <option value="<%=p.get("id")%>"><%=p.get("name")%></option>
      <% } %>
    </select>
  </label>

  <label>User:
    <select id="userSelect">
      <option value="">All</option>
      <% for (Map<String,Object> u : users) { %>
        <option value="<%=u.get("id")%>"><%=u.get("full_name")%></option>
      <% } %>
    </select>
  </label>

  <label>Status:
    <select id="statusSelect">
      <option value="">All</option>
      <option>To Do</option><option>In Progress</option><option>Done</option>
    </select>
  </label>

  <button id="applyBtn">Apply</button>
</div>

<div id="charts">
  <div><canvas id="barChart" width="400" height="300"></canvas></div>
  <div><canvas id="pieChart" width="300" height="300"></canvas></div>
</div>

<script>
const ctx1=document.getElementById('barChart').getContext('2d');
const ctx2=document.getElementById('pieChart').getContext('2d');

let barChart=new Chart(ctx1,{type:'bar',data:{labels:['To Do','In Progress','Done'],datasets:[{label:'Tasks',data:[0,0,0]}]}});
let pieChart=new Chart(ctx2,{type:'pie',data:{labels:['Done','Not Done'],datasets:[{data:[0,0],backgroundColor:['#4CAF50','#FFC107']}]} });

async function loadData(){
  const p=document.getElementById('projectSelect').value;
  const u=document.getElementById('userSelect').value;
  const s=document.getElementById('statusSelect').value;
  const params=new URLSearchParams();
  if(p)params.append('projectId',p);
  if(u)params.append('assignedTo',u);
  if(s)params.append('statusFilter',s);
  const res=await fetch('${pageContext.request.contextPath}/report/data?'+params.toString());
  if(!res.ok)return;
  const data=await res.json();
  const todo=data["To Do"]||0,inprog=data["In Progress"]||0,done=data["Done"]||0;
  barChart.data.datasets[0].data=[todo,inprog,done];
  barChart.update();
  pieChart.data.datasets[0].data=[done,todo+inprog];
  pieChart.update();
}
document.getElementById('applyBtn').onclick=loadData;
loadData();
</script>

<p><a href="${pageContext.request.contextPath}/manager-dashboard.jsp">⬅ Back to Dashboard</a></p>
</body>
</html>
