package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.HotelDAO;
import com.dao.RoomDAO;
import com.model.Hotel;
import com.model.Room;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/viewHotel")
public class ViewHotelController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		HotelDAO hotelDao = new HotelDAO();
		RoomDAO roomDao = new RoomDAO();

		Hotel hotel = hotelDao.getHotelById(hotelId);

		List<Room> roomList = roomDao.getRoomsByHotelId(hotelId);

		request.setAttribute("hotel", hotel);
		request.setAttribute("roomList", roomList);

		request.getRequestDispatcher("hotel-details.jsp").forward(request, response);
	}
}