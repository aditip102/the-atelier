package com.atelier.controller;

import com.atelier.dao.SketchDAO;
import com.atelier.model.Sketch;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/sketchbook")
public class SketchbookServlet extends HttpServlet {

    private final SketchDAO sketchDAO = new SketchDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "sketches",
                    sketchDAO.getAllSketches()
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/sketchbook.jsp"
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

                sketchDAO.deleteSketch(
                        Integer.parseInt(request.getParameter("id"))
                );

            } else {

                String title = request.getParameter("title");

                if (title == null || title.isBlank()) {
                    response.sendError(400, "Title is required.");
                    return;
                }

                Sketch sketch = new Sketch();

                sketch.setTitle(title.trim());

                sketch.setContent(
                        request.getParameter("content")
                );

                sketch.setCategory(
                        request.getParameter("category")
                );

                String status = request.getParameter("status");

                sketch.setStatus(
                        status == null || status.isBlank()
                                ? "Draft"
                                : status
                );

                String id = request.getParameter("id");

                if (id != null && !id.isBlank()) {

                    sketch.setId(Integer.parseInt(id));
                    sketchDAO.updateSketch(sketch);

                } else {

                    sketchDAO.saveSketch(sketch);
                }
            }

            response.sendRedirect(
                    request.getContextPath() + "/sketchbook"
            );

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid sketch ID.");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}