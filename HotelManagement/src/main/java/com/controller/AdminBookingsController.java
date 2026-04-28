package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.BookingDAO;
import com.model.Booking;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminBookings")
public class AdminBookingsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		BookingDAO bookingDAO = new BookingDAO();

		List<Booking> bookingList = bookingDAO.getAllBookings();

		request.setAttribute("bookingList", bookingList);

		request.getRequestDispatcher("admin-bookings.jsp").forward(request, response);
	}
}