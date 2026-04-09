package com.controller;

import java.io.IOException;

import com.dao.UserDAO;
import com.model.User;
import com.model.UserLogin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		UserLogin ul = new UserLogin();
		ul.setEmail(email);
		ul.setPassword(password);

		UserDAO ud = new UserDAO();
		User user = ud.selectUserByEmail(ul);

		if (user != null) {

			HttpSession session = request.getSession();

			session.setAttribute("userId", user.getId());
			session.setAttribute("userName", user.getName());
			session.setAttribute("role", user.getRole());

			String role = user.getRole();

			if ("ADMIN".equals(role)) {
				response.sendRedirect("admin_dashboard.jsp");
			} else if ("HOSPITAL".equals(role)) {
				response.sendRedirect("hospital_dashboard.jsp");
			} else if ("VOLUNTEER".equals(role)) {
				response.sendRedirect("volunteer_dashboard.jsp");
			} else {
				response.sendRedirect("public_dashboard.jsp");
			}

		} else {
			request.setAttribute("error", "Invalid Email or Password");
			request.getRequestDispatcher("login.jsp").forward(request, response);
		}
	}
}