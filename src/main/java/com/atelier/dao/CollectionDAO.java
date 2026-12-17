package com.atelier.dao;

import com.atelier.model.Collection;
import com.atelier.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CollectionDAO {

    public void saveCollection(Collection collection)
            throws SQLException {

        String sql = """
                INSERT INTO collections
                (name, description, season, theme, primary_color)
                VALUES (?, ?, ?, ?, ?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, collection.getName());
            ps.setString(2, collection.getDescription());
            ps.setString(3, collection.getSeason());
            ps.setString(4, collection.getTheme());
            ps.setString(5, collection.getPrimaryColor());

            ps.executeUpdate();
        }
    }

    public List<Collection> getAllCollections()
            throws SQLException {

        List<Collection> collections = new ArrayList<>();

        String sql = "SELECT * FROM collections ORDER BY id DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Collection collection = new Collection();

                collection.setId(rs.getInt("id"));
                collection.setName(rs.getString("name"));
                collection.setDescription(rs.getString("description"));
                collection.setSeason(rs.getString("season"));
                collection.setTheme(rs.getString("theme"));
                collection.setPrimaryColor(rs.getString("primary_color"));

                collections.add(collection);
            }
        }

        return collections;
    }

    public void updateCollection(Collection collection)
            throws SQLException {

        String sql = """
                UPDATE collections SET
                name = ?, description = ?, season = ?,
                theme = ?, primary_color = ?
                WHERE id = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, collection.getName());
            ps.setString(2, collection.getDescription());
            ps.setString(3, collection.getSeason());
            ps.setString(4, collection.getTheme());
            ps.setString(5, collection.getPrimaryColor());
            ps.setInt(6, collection.getId());

            ps.executeUpdate();
        }
    }

    public void deleteCollection(int id) throws SQLException {

        String sql = "DELETE FROM collections WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}