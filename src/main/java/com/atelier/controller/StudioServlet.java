package com.atelier.controller;

import com.atelier.dao.DesignDAO;
import com.atelier.dao.CollectionDAO;
import com.atelier.model.Design;
import com.atelier.service.FabricService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/studio")
public class StudioServlet extends HttpServlet {

    private final DesignDAO designDAO = new DesignDAO();
    private final CollectionDAO collectionDAO = new CollectionDAO();
    private final FabricService fabricService = new FabricService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        try {

            request.setAttribute(
                    "collections",
                    collectionDAO.getAllCollections()
            );

            request.setAttribute(
                    "fabrics",
                    fabricService.getAllFabrics()
            );

            String id = request.getParameter("id");

            if (id != null && !id.isBlank()) {

                Design design = designDAO.getDesignById(
                        Integer.parseInt(id)
                );

                if (design == null) {

                    response.sendError(404, "Design not found.");
                    return;
                }

                request.setAttribute("design", design);
            }

            request.getRequestDispatcher(
                    "/WEB-INF/views/studio.jsp"
            ).forward(request, response);

        } catch (NumberFormatException e) {

            response.sendError(400, "Invalid design ID.");

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to load the Design Studio.", e
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        try {

            // DELETE EXISTING DESIGN

            if ("delete".equals(action)) {

                int id = Integer.parseInt(
                        request.getParameter("id")
                );

                designDAO.deleteDesign(id);

                response.sendRedirect(
                        request.getContextPath() + "/runway"
                );

                return;
            }

            // READ DESIGN FORM PARAMETERS

            String name = request.getParameter("name");

            String color = getParameter(
                    request,
                    "primaryColor",
                    "color"
            );

            String garment = getParameter(
                    request,
                    "garment",
                    "garmentType"
            );

            String fabric = request.getParameter("fabric");

            String pattern = request.getParameter("pattern");

            String season = request.getParameter("season");

            String notes = getParameter(
                    request,
                    "description",
                    "notes"
            );

            String occasion = request.getParameter("occasion");

            String accentColor =
                    request.getParameter("accentColor");

            // VALIDATE DESIGN DETAILS

            if (name == null || name.isBlank()) {

                response.sendError(
                        400,
                        "Please enter a design name."
                );

                return;
            }

            if (garment == null || garment.isBlank()) {

                response.sendError(
                        400,
                        "Please select a garment."
                );

                return;
            }

            if (color == null
                    || !color.matches("#[0-9a-fA-F]{6}")) {

                response.sendError(
                        400,
                        "Please select a valid primary colour."
                );

                return;
            }

            // DEFAULT OPTIONAL VALUES

            if (fabric == null || fabric.isBlank()) {
                fabric = "Silk";
            }

            if (pattern == null || pattern.isBlank()) {
                pattern = "Solid";
            }

            if (season == null || season.isBlank()) {
                season = "All Seasons";
            }

            if (notes == null) {
                notes = "";
            }

            // PRESERVE ADDITIONAL DESIGN DETAILS IN NOTES

            StringBuilder completeNotes =
                    new StringBuilder(notes.trim());

            if (occasion != null && !occasion.isBlank()) {

                if (completeNotes.length() > 0) {
                    completeNotes.append("\n");
                }

                completeNotes.append("Occasion: ")
                        .append(occasion);
            }

            if (accentColor != null
                    && accentColor.matches("#[0-9a-fA-F]{6}")) {

                if (completeNotes.length() > 0) {
                    completeNotes.append("\n");
                }

                completeNotes.append("Accent Colour: ")
                        .append(accentColor);
            }

            // CREATE DESIGN OBJECT

            Design design = new Design();

            design.setName(name.trim());
            design.setGarmentType(garment.trim());
            design.setColor(color);
            design.setFabric(fabric);
            design.setPattern(pattern);
            design.setSeason(season);
            design.setNotes(completeNotes.toString());

            // OPTIONAL COLLECTION

            String collectionId =
                    request.getParameter("collectionId");

            if (collectionId != null
                    && !collectionId.isBlank()) {

                design.setCollectionId(
                        Integer.parseInt(collectionId)
                );
            }

            // SAVE OR UPDATE DESIGN

            String id = request.getParameter("id");

            if (id != null && !id.isBlank()) {

                design.setId(Integer.parseInt(id));

                designDAO.updateDesign(design);

            } else {

                designDAO.saveDesign(design);
            }

            // REDIRECT TO RUNWAY AFTER SUCCESSFUL SAVE

            response.sendRedirect(
                    request.getContextPath() + "/runway"
            );

        } catch (NumberFormatException e) {

            response.sendError(
                    400,
                    "Invalid design or collection ID."
            );

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to save the design to the database.", e
            );
        }
    }

    // SUPPORT BOTH ORIGINAL AND UPDATED JSP PARAMETERS

    private String getParameter(HttpServletRequest request,
                                String primaryName,
                                String alternativeName) {

        String value = request.getParameter(primaryName);

        if (value == null || value.isBlank()) {

            value = request.getParameter(alternativeName);
        }

        return value;
    }
}