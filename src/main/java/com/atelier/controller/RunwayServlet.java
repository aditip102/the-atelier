package com.atelier.controller;

import com.atelier.dao.DesignDAO;
import com.atelier.dao.CollectionDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/runway")
public class RunwayServlet extends HttpServlet {

    private final DesignDAO designDAO = new DesignDAO();

    private final CollectionDAO collectionDAO =
            new CollectionDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "designs",
                    designDAO.getAllDesigns()
            );

            request.setAttribute(
                    "collections",
                    collectionDAO.getAllCollections()
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/runway.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}