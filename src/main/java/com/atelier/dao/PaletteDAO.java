package com.atelier.dao;

import com.atelier.model.ColorPalette;
import com.atelier.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PaletteDAO {

    public void savePalette(ColorPalette palette)
            throws SQLException {

        String sql = """
                INSERT INTO palettes
                (name, color1, color2, color3, color4, color5)
                VALUES (?, ?, ?, ?, ?, ?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, palette.getName());
            ps.setString(2, palette.getColor1());
            ps.setString(3, palette.getColor2());
            ps.setString(4, palette.getColor3());
            ps.setString(5, palette.getColor4());
            ps.setString(6, palette.getColor5());

            ps.executeUpdate();
        }
    }

    public List<ColorPalette> getAllPalettes()
            throws SQLException {

        List<ColorPalette> palettes = new ArrayList<>();

        String sql = "SELECT * FROM palettes ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                ColorPalette palette = new ColorPalette();

                palette.setId(rs.getInt("id"));
                palette.setName(rs.getString("name"));
                palette.setColor1(rs.getString("color1"));
                palette.setColor2(rs.getString("color2"));
                palette.setColor3(rs.getString("color3"));
                palette.setColor4(rs.getString("color4"));
                palette.setColor5(rs.getString("color5"));

                palettes.add(palette);
            }
        }

        return palettes;
    }

    public void deletePalette(int id) throws SQLException {

        String sql = "DELETE FROM palettes WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}