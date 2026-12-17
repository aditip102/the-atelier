package com.atelier.controller;

import com.atelier.service.FabricService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/fabrics")
public class FabricServlet extends HttpServlet {

    private final FabricService fabricService =
            new FabricService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "fabrics",
                fabricService.getAllFabrics()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/fabrics.jsp"
        ).forward(request, response);
    }
}