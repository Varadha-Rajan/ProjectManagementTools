package dao;

import model.Task;
import util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TaskDAO {

    public boolean create(Task t) throws SQLException {
        String sql = "INSERT INTO tasks (project_id,title,description,assigned_to,status,deadline,created_by) VALUES (?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, t.getProjectId());
            ps.setString(2, t.getTitle());
            ps.setString(3, t.getDescription());
            ps.setInt(4, t.getAssignedTo());
            ps.setString(5, t.getStatus());
            ps.setDate(6, t.getDeadline());
            ps.setInt(7, t.getCreatedBy());
            return ps.executeUpdate() == 1;
        }
    }

    public boolean update(Task t) throws SQLException {
        String sql = "UPDATE tasks SET title=?, description=?, assigned_to=?, status=?, deadline=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getTitle());
            ps.setString(2, t.getDescription());
            ps.setInt(3, t.getAssignedTo());
            ps.setString(4, t.getStatus());
            ps.setDate(5, t.getDeadline());
            ps.setInt(6, t.getId());
            return ps.executeUpdate() == 1;
        }
    }

    public boolean delete(int id) throws SQLException {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement("DELETE FROM tasks WHERE id=?")) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        }
    }

    public Task findById(int id) throws SQLException {
        String sql = "SELECT * FROM tasks WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Task t = new Task();
                    t.setId(rs.getInt("id"));
                    t.setProjectId(rs.getInt("project_id"));
                    t.setTitle(rs.getString("title"));
                    t.setDescription(rs.getString("description"));
                    t.setAssignedTo(rs.getInt("assigned_to"));
                    t.setStatus(rs.getString("status"));
                    t.setDeadline(rs.getDate("deadline"));
                    t.setCreatedBy(rs.getInt("created_by"));
                    return t;
                }
            }
        }
        return null;
    }

    public List<Task> listByProject(int projectId) throws SQLException {
        List<Task> list = new ArrayList<>();
        String sql = "SELECT * FROM tasks WHERE project_id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, projectId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Task t = new Task();
                    t.setId(rs.getInt("id"));
                    t.setTitle(rs.getString("title"));
                    t.setDescription(rs.getString("description"));
                    t.setStatus(rs.getString("status"));
                    t.setAssignedTo(rs.getInt("assigned_to"));
                    t.setDeadline(rs.getDate("deadline"));
                    list.add(t);
                }
            }
        }
        return list;
    }

    public List<Task> listByUser(int userId) throws SQLException {
        List<Task> list = new ArrayList<>();
        String sql = "SELECT * FROM tasks WHERE assigned_to=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Task t = new Task();
                    t.setId(rs.getInt("id"));
                    t.setTitle(rs.getString("title"));
                    t.setDescription(rs.getString("description"));
                    t.setStatus(rs.getString("status"));
                    t.setDeadline(rs.getDate("deadline"));
                    t.setProjectId(rs.getInt("project_id"));
                    list.add(t);
                }
            }
        }
        return list;
    }
}
