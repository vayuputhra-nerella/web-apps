package com.controller;

import java.io.IOException;

import com.dao.AccidentDAO;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/resolveEmergency")
public class ResolveEmergencyController extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

		int id = Integer.parseInt(request.getParameter("id"));

		AccidentDAO dao = new AccidentDAO();
		dao.updateStatus(id, "RESOLVED");

		response.sendRedirect("ViewAccidentController");
	}
}