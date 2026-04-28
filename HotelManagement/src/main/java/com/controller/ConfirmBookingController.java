package com.controller;

import java.io.IOException;
import java.time.LocalDate;

import com.dao.BookingDAO;
import com.dao.RoomDAO;
import com.model.Booking;
import com.model.Room;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/confirmBooking")
public class ConfirmBookingController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int roomId = Integer.parseInt(request.getParameter("roomId"));

		String checkIn = request.getParameter("checkIn");

		String checkOut = request.getParameter("checkOut");

		int roomsBooked = Integer.parseInt(request.getParameter("roomsBooked"));

		// Session check
		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("user") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		User user = (User) session.getAttribute("user");

		int userId = user.getUserId();

		RoomDAO roomDAO = new RoomDAO();

		Room room = roomDAO.getRoomById(roomId);

		double totalAmount = room.getPrice() * roomsBooked;

		String bookingStatus = "Confirmed";

		String bookingDate = LocalDate.now().toString();

		Booking booking = new Booking(userId, roomId, checkIn, checkOut, roomsBooked, totalAmount, bookingStatus,
				bookingDate);

		BookingDAO bookingDAO = new BookingDAO();

		boolean status = bookingDAO.bookRoom(booking);

		if (status) {

			// reduce available rooms
			roomDAO.reduceAvailableRoom(roomId);

			// redirect to My Bookings
			response.sendRedirect("myBookings?success=true");

		} else {

			response.sendRedirect("booking.jsp?error=true");
		}
	}
}