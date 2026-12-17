package com.atelier.controller;

import com.atelier.dao.PaletteDAO;
import com.atelier.model.ColorPalette;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/colorlab")
public class ColorLabServlet extends HttpServlet {

    private final PaletteDAO paletteDAO = new PaletteDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "palettes",
                    paletteDAO.getAllPalettes()
            );

            request.getRequestDispatcher(
                    "/WEB-INF/views/colorlab.jsp"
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

                paletteDAO.deletePalette(
                        Integer.parseInt(request.getParameter("id"))
                );

            } else {

                String name = request.getParameter("name");

                if (name == null || name.isBlank()) {
                    response.sendError(400, "Palette name is required.");
                    return;
                }

                for (int i = 1; i <= 5; i++) {

                    String color = request.getParameter("color" + i);

                    if (color == null
                            || !color.matches("#[0-9a-fA-F]{6}")) {

                        response.sendError(400, "Invalid colour.");
                        return;
                    }
                }

                ColorPalette palette = new ColorPalette();

                palette.setName(name.trim());
                palette.setColor1(request.getParameter("color1"));
                palette.setColor2(request.getParameter("color2"));
                palette.setColor3(request.getParameter("color3"));
                palette.setColor4(request.getParameter("color4"));
                palette.setColor5(request.getParameter("color5"));

                paletteDAO.savePalette(palette);
            }

            response.sendRedirect(
                    request.getContextPath() + "/colorlab"
            );

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid palette ID.");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}