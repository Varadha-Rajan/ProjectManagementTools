package dao;

import util.DBConnection;
import java.sql.*;
import java.util.*;

public class ReportDAO {

    // 📊 1. Project-wise summary
    public List<Map<String,Object>> getProjectTaskSummary() throws SQLException {
        String sql = """
            SELECT p.id AS project_id, p.name,
                   COUNT(t.id) AS total_tasks,
                   SUM(CASE WHEN t.status = 'Done' THEN 1 ELSE 0 END) AS done_tasks
            FROM projects p
            LEFT JOIN tasks t ON t.project_id = p.id
            GROUP BY p.id, p.name
            ORDER BY p.created_at DESC
            """;
        List<Map<String,Object>> result = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String,Object> map = new HashMap<>();
                map.put("project_id", rs.getInt("project_id"));
                map.put("name", rs.getString("name"));
                map.put("total_tasks", rs.getInt("total_tasks"));
                map.put("done_tasks", rs.getInt("done_tasks"));
                result.add(map);
            }
        }
        return result;
    }

    // 📊 2. Task status counts (with filters)
    public Map<String,Integer> getTaskStatusCounts(Integer projectId, Integer assignedTo, String statusFilter) throws SQLException {
        StringBuilder sql = new StringBuilder("SELECT t.status, COUNT(*) AS cnt FROM tasks t WHERE 1=1 ");
        if (projectId != null) sql.append(" AND t.project_id = ? ");
        if (assignedTo != null) sql.append(" AND t.assigned_to = ? ");
        if (statusFilter != null && !statusFilter.isBlank()) sql.append(" AND t.status = ? ");
        sql.append(" GROUP BY t.status");

        Map<String,Integer> out = new LinkedHashMap<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (projectId != null) ps.setInt(i++, projectId);
            if (assignedTo != null) ps.setInt(i++, assignedTo);
            if (statusFilter != null && !statusFilter.isBlank()) ps.setString(i++, statusFilter);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    out.put(rs.getString("status"), rs.getInt("cnt"));
                }
            }
        }
        for (String s : List.of("To Do","In Progress","Done")) out.putIfAbsent(s, 0);
        return out;
    }

    // 📊 3. Admin totals
    public Map<String,Integer> getAdminTotals() throws SQLException {
        String sql = """
          SELECT 
            (SELECT COUNT(*) FROM projects) AS total_projects,
            (SELECT COUNT(*) FROM tasks) AS total_tasks,
            (SELECT COUNT(*) FROM tasks WHERE status='Done') AS total_done
          """;
        Map<String,Integer> map = new HashMap<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                map.put("total_projects", rs.getInt("total_projects"));
                map.put("total_tasks", rs.getInt("total_tasks"));
                map.put("total_done", rs.getInt("total_done"));
            }
        }
        return map;
    }

    // 📊 4. Users list for dropdowns
    public List<Map<String,Object>> listUsersWithCounts() throws SQLException {
        String sql = """
           SELECT u.id, u.username, u.full_name, COUNT(t.id) AS task_count
           FROM users u
           LEFT JOIN tasks t ON t.assigned_to = u.id
           GROUP BY u.id, u.username, u.full_name
           ORDER BY u.full_name
           """;
        List<Map<String,Object>> out = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String,Object> m = new HashMap<>();
                m.put("id", rs.getInt("id"));
                m.put("username", rs.getString("username"));
                m.put("full_name", rs.getString("full_name"));
                m.put("task_count", rs.getInt("task_count"));
                out.add(m);
            }
        }
        return out;
    }

    // 📊 5. Projects for dropdowns
    public List<Map<String,Object>> listProjectsForDropdown() throws SQLException {
        List<Map<String,Object>> out = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("SELECT id,name FROM projects ORDER BY name");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String,Object> m = new HashMap<>();
                m.put("id", rs.getInt("id"));
                m.put("name", rs.getString("name"));
                out.add(m);
            }
        }
        return out;
    }
}
