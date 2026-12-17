package com.atelier.util;

import java.sql.Connection;

public class DBTest {

    public static void main(String[] args) {

        try (Connection connection = DBConnection.getConnection()) {

            System.out.println("DATABASE CONNECTED SUCCESSFULLY!");
            System.out.println("Database: " + connection.getCatalog());

        } catch (Exception e) {

            System.out.println("DATABASE CONNECTION FAILED!");
            e.printStackTrace();

        }
    }
}