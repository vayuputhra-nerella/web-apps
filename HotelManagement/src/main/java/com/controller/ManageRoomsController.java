package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.RoomDAO;
import com.model.Room;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/manageRooms")
public class ManageRoomsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		RoomDAO roomDAO = new RoomDAO();

		List<Room> roomList = roomDAO.getRoomsByHotelId(hotelId);

		request.setAttribute("roomList", roomList);
		request.setAttribute("hotelId", hotelId);

		request.getRequestDispatcher("manage-rooms.jsp").forward(request, response);
	}
}