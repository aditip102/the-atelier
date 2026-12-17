package com.atelier.controller;

import com.atelier.dao.MoodboardDAO;
import com.atelier.model.Moodboard;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/moodboard")
public class MoodboardServlet extends HttpServlet {

    private final MoodboardDAO moodboardDAO =
            new MoodboardDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "moodboards",
                    moodboardDAO.getAllMoodboards()
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/moodboard.jsp"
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

                moodboardDAO.deleteMoodboard(
                        Integer.parseInt(request.getParameter("id"))
                );

            } else {

                String name = request.getParameter("name");

                if (name == null || name.isBlank()) {
                    response.sendError(400, "Moodboard name is required.");
                    return;
                }

                Moodboard moodboard = new Moodboard();

                moodboard.setName(name.trim());

                moodboard.setTheme(
                        request.getParameter("theme")
                );

                moodboard.setDescription(
                        request.getParameter("description")
                );

                moodboard.setBoardData(
                        request.getParameter("boardData")
                );

                String id = request.getParameter("id");

                if (id != null && !id.isBlank()) {

                    moodboard.setId(Integer.parseInt(id));
                    moodboardDAO.updateMoodboard(moodboard);

                } else {

                    moodboardDAO.saveMoodboard(moodboard);
                }
            }

            response.sendRedirect(
                    request.getContextPath() + "/moodboard"
            );

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid moodboard ID.");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}