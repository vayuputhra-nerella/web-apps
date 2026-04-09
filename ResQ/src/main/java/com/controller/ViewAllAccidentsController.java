package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.AccidentDAO;
import com.model.Accident;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewAllAccidentsController")
public class ViewAllAccidentsController extends HttpServlet {

	private AccidentDAO dao;

	public void init() {
		dao = new AccidentDAO();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		List<Accident> list = dao.getAllAdminAccidents();
		request.setAttribute("accidents", list);

		request.getRequestDispatcher("admin_reports.jsp").forward(request, response);
	}
}
