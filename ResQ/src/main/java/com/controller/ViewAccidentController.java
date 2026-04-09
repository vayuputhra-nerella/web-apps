package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.AccidentDAO;
import com.model.Accident;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewAccidentController")
public class ViewAccidentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public ViewAccidentController() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		
		
		 AccidentDAO dao = new AccidentDAO();

	        List<Accident> list = dao.getAllAccidents();

	        request.setAttribute("accidents", list);

	        RequestDispatcher rd = request.getRequestDispatcher("view_accidents.jsp");
	        rd.forward(request, response);
	}

}
