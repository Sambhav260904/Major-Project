package com.crms.dao;

import com.crms.model.Task;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TaskDAO {

    // Add a new task
    public boolean addTask(Task task) {
        String sql = "INSERT INTO tasks (task_name, task_type, priority, user_id, server_id, algorithm, status) VALUES (?,?,?,?,?,?,'running')";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, task.getTaskName());
            ps.setString(2, task.getTaskType());
            ps.setInt(3,    task.getPriority());
            ps.setInt(4,    task.getUserId());
            ps.setInt(5,    task.getServerId());
            ps.setString(6, task.getAlgorithm());
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get all tasks (admin view — with server name and username joined)
    public List<Task> getAllTasks() {
        List<Task> list = new ArrayList<>();
        String sql = "SELECT t.*, s.server_name, u.username " +
                     "FROM tasks t " +
                     "LEFT JOIN servers s ON t.server_id = s.server_id " +
                     "LEFT JOIN users u ON t.user_id = u.user_id " +
                     "ORDER BY t.submitted_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(mapTask(rs, true));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get tasks by a specific user
    public List<Task> getTasksByUser(int userId) {
        List<Task> list = new ArrayList<>();
        String sql = "SELECT t.*, s.server_name " +
                     "FROM tasks t " +
                     "LEFT JOIN servers s ON t.server_id = s.server_id " +
                     "WHERE t.user_id=? ORDER BY t.submitted_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapTask(rs, false));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Admin: update task status
    public boolean updateTaskStatus(int taskId, String status) {
        String sql = "UPDATE tasks SET status=? WHERE task_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, taskId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Admin: manually assign a task to a different server
    public boolean reassignTask(int taskId, int newServerId) {
        String sql = "UPDATE tasks SET server_id=? WHERE task_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, newServerId);
            ps.setInt(2, taskId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Total task count
    public int getTotalTasks() {
        String sql = "SELECT COUNT(*) FROM tasks";
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // Running tasks count
    public int getRunningTasks() {
        String sql = "SELECT COUNT(*) FROM tasks WHERE status='running'";
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // Helper: map ResultSet to Task
    private Task mapTask(ResultSet rs, boolean includeUsername) throws SQLException {
        Task t = new Task();
        t.setTaskId(rs.getInt("task_id"));
        t.setTaskName(rs.getString("task_name"));
        t.setTaskType(rs.getString("task_type"));
        t.setPriority(rs.getInt("priority"));
        t.setUserId(rs.getInt("user_id"));
        t.setServerId(rs.getInt("server_id"));
        t.setAlgorithm(rs.getString("algorithm"));
        t.setStatus(rs.getString("status"));
        t.setSubmittedAt(rs.getString("submitted_at"));
        t.setServerName(rs.getString("server_name"));
        if (includeUsername) {
            t.setUsername(rs.getString("username"));
        }
        return t;
    }
}
