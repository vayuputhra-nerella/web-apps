package com.controller;

import java.io.IOException;

import com.dao.HotelDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteHotel")
public class DeleteHotelController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		HotelDAO hotelDAO = new HotelDAO();

		boolean status = hotelDAO.deleteHotel(hotelId);

		if (status) {
			response.sendRedirect("manageHotels");
		} else {
			response.sendRedirect("manage-hotels.jsp");
		}
	}
}