package com.atelier.controller;

import com.atelier.dao.CollectionDAO;
import com.atelier.model.Collection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/collections")
public class CollectionServlet extends HttpServlet {

    private final CollectionDAO collectionDAO =
            new CollectionDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "collections",
                    collectionDAO.getAllCollections()
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/collections.jsp"
            ).forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {

            if ("delete".equals(action)) {

                collectionDAO.deleteCollection(
                        Integer.parseInt(request.getParameter("id"))
                );

            } else {

                String name = request.getParameter("name");
                String color = request.getParameter("primaryColor");

                if (name == null || name.isBlank()
                        || color == null
                        || !color.matches("#[0-9a-fA-F]{6}")) {

                    response.sendError(400, "Invalid collection details.");
                    return;
                }

                Collection collection = new Collection();

                collection.setName(name.trim());

                collection.setDescription(
                        request.getParameter("description")
                );

                collection.setSeason(
                        request.getParameter("season")
                );

                collection.setTheme(
                        request.getParameter("theme")
                );

                collection.setPrimaryColor(color);

                String id = request.getParameter("id");

                if (id != null && !id.isBlank()) {

                    collection.setId(Integer.parseInt(id));
                    collectionDAO.updateCollection(collection);

                } else {

                    collectionDAO.saveCollection(collection);
                }
            }

            response.sendRedirect(
                    request.getContextPath() + "/collections"
            );

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid collection ID.");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}