package com.controller;

import java.io.File;
import java.io.IOException;

import com.dao.RoomDAO;
import com.model.Room;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@MultipartConfig
@WebServlet("/editRoom")
public class EditRoomController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Open Edit Room Page
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int roomId = Integer.parseInt(request.getParameter("roomId"));

		RoomDAO roomDAO = new RoomDAO();

		Room room = roomDAO.getRoomById(roomId);

		request.setAttribute("room", room);

		request.getRequestDispatcher("edit-room.jsp").forward(request, response);
	}

	// Update Room
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int roomId = Integer.parseInt(request.getParameter("roomId"));

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		String roomType = request.getParameter("roomType");

		int totalRooms = Integer.parseInt(request.getParameter("totalRooms"));

		int availableRooms = Integer.parseInt(request.getParameter("availableRooms"));

		double price = Double.parseDouble(request.getParameter("price"));

		String status = request.getParameter("status");

		Part filePart = request.getPart("roomImage");

		String fileName = filePart.getSubmittedFileName();

		if (fileName == null || fileName.isEmpty()) {
			fileName = request.getParameter("oldImage");
		}

		String uploadPath = getServletContext().getRealPath("") + "room-images";

		File uploadDir = new File(uploadPath);

		if (!uploadDir.exists()) {
			uploadDir.mkdir();
		}

		if (fileName != null && !fileName.isEmpty()) {
			filePart.write(uploadPath + File.separator + fileName);
		}

		Room room = new Room(hotelId, roomType, totalRooms, availableRooms, price, fileName, status);

		room.setRoomId(roomId);

		RoomDAO roomDAO = new RoomDAO();

		boolean result = roomDAO.updateRoom(room);

		if (result) {
			response.sendRedirect("manageRooms?hotelId=" + hotelId);
		} else {
			response.sendRedirect("editRoom?roomId=" + roomId);
		}
	}
}