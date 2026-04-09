package com.controller;

import java.io.IOException;

import com.dao.AccidentDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AcceptAccidentController")
public class AcceptAccidentController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        AccidentDAO dao = new AccidentDAO();

        dao.updateStatus(id, "RESPONDING");

        response.sendRedirect("view_accidents");
    }
}