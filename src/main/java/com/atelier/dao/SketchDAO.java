package com.atelier.dao;

import com.atelier.model.Sketch;
import com.atelier.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SketchDAO {

    public void saveSketch(Sketch sketch) throws SQLException {

        String sql = """
                INSERT INTO sketches
                (title, content, category, status)
                VALUES (?, ?, ?, ?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sketch.getTitle());
            ps.setString(2, sketch.getContent());
            ps.setString(3, sketch.getCategory());
            ps.setString(4, sketch.getStatus());

            ps.executeUpdate();
        }
    }

    public List<Sketch> getAllSketches() throws SQLException {

        List<Sketch> sketches = new ArrayList<>();

        String sql = "SELECT * FROM sketches ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Sketch sketch = new Sketch();

                sketch.setId(rs.getInt("id"));
                sketch.setTitle(rs.getString("title"));
                sketch.setContent(rs.getString("content"));
                sketch.setCategory(rs.getString("category"));
                sketch.setStatus(rs.getString("status"));

                sketches.add(sketch);
            }
        }

        return sketches;
    }

    public void updateSketch(Sketch sketch) throws SQLException {

        String sql = """
                UPDATE sketches SET
                title = ?, content = ?,
                category = ?, status = ?
                WHERE id = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, sketch.getTitle());
            ps.setString(2, sketch.getContent());
            ps.setString(3, sketch.getCategory());
            ps.setString(4, sketch.getStatus());
            ps.setInt(5, sketch.getId());

            ps.executeUpdate();
        }
    }

    public void deleteSketch(int id) throws SQLException {

        String sql = "DELETE FROM sketches WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}