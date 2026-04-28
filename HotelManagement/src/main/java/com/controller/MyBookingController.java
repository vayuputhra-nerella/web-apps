package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.BookingDAO;
import com.model.Booking;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/myBookings")
public class MyBookingController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		// Check login session
		if (session == null || session.getAttribute("user") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		int userId = user.getUserId();

		BookingDAO bookingDAO = new BookingDAO();

		List<Booking> bookingList = bookingDAO.getBookingsByUserId(userId);

		request.setAttribute("bookingList", bookingList);

		request.getRequestDispatcher("my-bookings.jsp").forward(request, response);
	}
}