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
@WebServlet("/addRoom")
public class AddRoomController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Open add-room.jsp
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.getRequestDispatcher("add-room.jsp").forward(request, response);
	}

	// Save Room
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		String roomType = request.getParameter("roomType");

		int totalRooms = Integer.parseInt(request.getParameter("totalRooms"));

		int availableRooms = Integer.parseInt(request.getParameter("availableRooms"));

		double price = Double.parseDouble(request.getParameter("price"));

		String status = request.getParameter("status");

		Part filePart = request.getPart("roomImage");

		String fileName = filePart.getSubmittedFileName();

		String uploadPath = getServletContext().getRealPath("") + "room-images";

		File uploadDir = new File(uploadPath);

		if (!uploadDir.exists()) {
			uploadDir.mkdir();
		}

		filePart.write(uploadPath + File.separator + fileName);

		Room room = new Room(hotelId, roomType, totalRooms, availableRooms, price, fileName, status);

		RoomDAO roomDAO = new RoomDAO();

		boolean statusResult = roomDAO.addRoom(room);

		if (statusResult) {
			response.sendRedirect("manageRooms?hotelId=" + hotelId);
		} else {
			response.sendRedirect("addRoom?hotelId=" + hotelId);
		}
	}
}