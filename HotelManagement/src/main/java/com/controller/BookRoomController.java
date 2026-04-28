package com.controller;

import java.io.IOException;

import com.dao.RoomDAO;
import com.model.Room;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/bookRoom")
public class BookRoomController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Check login session
		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("user") == null) {

			response.sendRedirect("login.jsp");
			return;
		}

		int roomId = Integer.parseInt(request.getParameter("roomId"));

		RoomDAO roomDAO = new RoomDAO();

		Room room = roomDAO.getRoomById(roomId);

		request.setAttribute("room", room);

		// Correct JSP name
		request.getRequestDispatcher("book-room.jsp").forward(request, response);
	}
}