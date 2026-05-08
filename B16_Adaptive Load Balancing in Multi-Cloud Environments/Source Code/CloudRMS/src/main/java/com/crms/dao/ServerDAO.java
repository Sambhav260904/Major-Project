package com.crms.dao;

import com.crms.model.Server;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ServerDAO {

    // Get all servers
    public List<Server> getAllServers() {
        List<Server> list = new ArrayList<>();
        String sql = "SELECT * FROM servers ORDER BY server_id";
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(mapServer(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get only active servers
    public List<Server> getActiveServers() {
        List<Server> list = new ArrayList<>();
        String sql = "SELECT * FROM servers WHERE status='active' ORDER BY server_id";
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                list.add(mapServer(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // Add a new server
    public boolean addServer(Server server) {
        String sql = "INSERT INTO servers (server_name, ip_address, location, provider, capacity) VALUES (?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, server.getServerName());
            ps.setString(2, server.getIpAddress());
            ps.setString(3, server.getLocation());
            ps.setString(4, server.getProvider());
            ps.setInt(5,    server.getCapacity());
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Delete a server
    public boolean deleteServer(int serverId) {
        String sql = "DELETE FROM servers WHERE server_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, serverId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Toggle server status active/inactive
    public boolean toggleStatus(int serverId, String status) {
        String sql = "UPDATE servers SET status=? WHERE server_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, serverId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    // Get server with least load (Weighted Least Connection)
    public Server getLeastLoadedServer() {
        String sql = "SELECT * FROM servers WHERE status='active' ORDER BY current_load ASC LIMIT 1";
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return mapServer(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Update server load
    public void updateLoad(int serverId, int newLoad) {
        String sql = "UPDATE servers SET current_load=? WHERE server_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, newLoad);
            ps.setInt(2, serverId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Get server by ID
    public Server getServerById(int serverId) {
        String sql = "SELECT * FROM servers WHERE server_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, serverId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapServer(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Total server count
    public int getTotalServers() {
        String sql = "SELECT COUNT(*) FROM servers";
        try (Connection con = DBConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    // Helper: map ResultSet to Server object
    private Server mapServer(ResultSet rs) throws SQLException {
        return new Server(
            rs.getInt("server_id"),
            rs.getString("server_name"),
            rs.getString("ip_address"),
            rs.getString("location"),
            rs.getString("provider"),
            rs.getInt("capacity"),
            rs.getInt("current_load"),
            rs.getString("status")
        );
    }
}
