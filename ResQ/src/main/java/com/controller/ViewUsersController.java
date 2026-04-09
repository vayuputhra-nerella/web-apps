package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.UserDAO;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ViewUsersController")
public class ViewUsersController extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserDAO dao;

	@Override
	public void init() throws ServletException {
		dao = new UserDAO();
	}

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		try {

			List<User> list = dao.getAllUsers();

			request.setAttribute("users", list);

			request.getRequestDispatcher("view_AllUsers.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();

			response.sendRedirect("error.jsp");
		}
	}
}