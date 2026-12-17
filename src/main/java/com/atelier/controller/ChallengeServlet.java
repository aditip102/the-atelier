package com.atelier.controller;

import com.atelier.service.ChallengeService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/challenges")
public class ChallengeServlet extends HttpServlet {

    private final ChallengeService challengeService =
            new ChallengeService();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute(
                "challenge",
                challengeService.getRandomChallenge()
        );

        request.setAttribute(
                "challenges",
                challengeService.getAllChallenges()
        );

        request.getRequestDispatcher(
                "/WEB-INF/views/challenges.jsp"
        ).forward(request, response);
    }
}