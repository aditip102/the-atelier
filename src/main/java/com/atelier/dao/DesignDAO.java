package com.atelier.dao;

import com.atelier.model.Design;
import com.atelier.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DesignDAO {

    public void saveDesign(Design design) throws SQLException {

        String sql = """
                INSERT INTO designs
                (name, garment_type, color, fabric, pattern,
                season, notes, collection_id)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, design.getName());
            ps.setString(2, design.getGarmentType());
            ps.setString(3, design.getColor());
            ps.setString(4, design.getFabric());
            ps.setString(5, design.getPattern());
            ps.setString(6, design.getSeason());
            ps.setString(7, design.getNotes());

            if (design.getCollectionId() != null) {
                ps.setInt(8, design.getCollectionId());
            } else {
                ps.setNull(8, Types.INTEGER);
            }

            ps.executeUpdate();
        }
    }

    public List<Design> getAllDesigns() throws SQLException {

        List<Design> designs = new ArrayList<>();

        String sql = "SELECT * FROM designs ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                designs.add(mapDesign(rs));
            }
        }

        return designs;
    }

    public Design getDesignById(int id) throws SQLException {

        String sql = "SELECT * FROM designs WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return mapDesign(rs);
                }
            }
        }

        return null;
    }

    public void updateDesign(Design design) throws SQLException {

        String sql = """
                UPDATE designs SET
                name = ?, garment_type = ?, color = ?,
                fabric = ?, pattern = ?, season = ?,
                notes = ?, collection_id = ?
                WHERE id = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, design.getName());
            ps.setString(2, design.getGarmentType());
            ps.setString(3, design.getColor());
            ps.setString(4, design.getFabric());
            ps.setString(5, design.getPattern());
            ps.setString(6, design.getSeason());
            ps.setString(7, design.getNotes());

            if (design.getCollectionId() != null) {
                ps.setInt(8, design.getCollectionId());
            } else {
                ps.setNull(8, Types.INTEGER);
            }

            ps.setInt(9, design.getId());

            ps.executeUpdate();
        }
    }

    public void deleteDesign(int id) throws SQLException {

        String sql = "DELETE FROM designs WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }

    private Design mapDesign(ResultSet rs) throws SQLException {

        Design design = new Design();

        design.setId(rs.getInt("id"));
        design.setName(rs.getString("name"));
        design.setGarmentType(rs.getString("garment_type"));
        design.setColor(rs.getString("color"));
        design.setFabric(rs.getString("fabric"));
        design.setPattern(rs.getString("pattern"));
        design.setSeason(rs.getString("season"));
        design.setNotes(rs.getString("notes"));

        design.setCollectionId(
                rs.getObject("collection_id", Integer.class)
        );

        return design;
    }
}