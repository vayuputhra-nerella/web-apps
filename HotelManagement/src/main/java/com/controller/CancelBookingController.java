package com.controller;

import java.io.IOException;

import com.dao.BookingDAO;
import com.dao.RoomDAO;
import com.model.Booking;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/cancelBooking")
public class CancelBookingController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int bookingId = Integer.parseInt(request.getParameter("bookingId"));

		BookingDAO bookingDAO = new BookingDAO();

		boolean status = bookingDAO.cancelBooking(bookingId, "CANCELLED");

		if (status) {

			// Get booking details
			Booking booking = bookingDAO.getBookingById(bookingId);

			// Increase available room count
			RoomDAO roomDAO = new RoomDAO();

			roomDAO.increaseAvailableRoom(booking.getRoomId());

			response.sendRedirect("myBookings");

		} else {

			response.sendRedirect("myBookings");
		}
	}
}