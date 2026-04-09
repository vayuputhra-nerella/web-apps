package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.VolunteerDAO;
import com.model.Accident;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewVolunteerAlertsController")
public class ViewVolunteerAlertsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		VolunteerDAO dao = new VolunteerDAO();

		List<Accident> list = dao.getActiveAccidents();

		request.setAttribute("accidents", list);

		RequestDispatcher rd = request.getRequestDispatcher("volunteer_alerts.jsp");
		rd.forward(request, response);

	}

}
