package com.atelier.dao;

import com.atelier.model.Moodboard;
import com.atelier.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MoodboardDAO {

    public void saveMoodboard(Moodboard moodboard)
            throws SQLException {

        String sql = """
                INSERT INTO moodboards
                (name, theme, description, board_data)
                VALUES (?, ?, ?, ?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, moodboard.getName());
            ps.setString(2, moodboard.getTheme());
            ps.setString(3, moodboard.getDescription());
            ps.setString(4, moodboard.getBoardData());

            ps.executeUpdate();
        }
    }

    public List<Moodboard> getAllMoodboards()
            throws SQLException {

        List<Moodboard> moodboards = new ArrayList<>();

        String sql = "SELECT * FROM moodboards ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Moodboard moodboard = new Moodboard();

                moodboard.setId(rs.getInt("id"));
                moodboard.setName(rs.getString("name"));
                moodboard.setTheme(rs.getString("theme"));
                moodboard.setDescription(rs.getString("description"));
                moodboard.setBoardData(rs.getString("board_data"));

                moodboards.add(moodboard);
            }
        }

        return moodboards;
    }

    public void updateMoodboard(Moodboard moodboard)
            throws SQLException {

        String sql = """
                UPDATE moodboards SET
                name = ?, theme = ?,
                description = ?, board_data = ?
                WHERE id = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, moodboard.getName());
            ps.setString(2, moodboard.getTheme());
            ps.setString(3, moodboard.getDescription());
            ps.setString(4, moodboard.getBoardData());
            ps.setInt(5, moodboard.getId());

            ps.executeUpdate();
        }
    }

    public void deleteMoodboard(int id) throws SQLException {

        String sql = "DELETE FROM moodboards WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}