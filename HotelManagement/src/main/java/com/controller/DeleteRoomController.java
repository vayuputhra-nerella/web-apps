package com.controller;

import java.io.IOException;

import com.dao.RoomDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteRoom")
public class DeleteRoomController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int roomId = Integer.parseInt(request.getParameter("roomId"));

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		RoomDAO roomDAO = new RoomDAO();

		boolean status = roomDAO.deleteRoom(roomId);

		if (status) {
			response.sendRedirect("manageRooms?hotelId=" + hotelId);
		} else {
			response.sendRedirect("manageRooms?hotelId=" + hotelId);
		}
	}
}