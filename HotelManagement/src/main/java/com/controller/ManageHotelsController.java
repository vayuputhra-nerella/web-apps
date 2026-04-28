package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.HotelDAO;
import com.model.Hotel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/manageHotels")
public class ManageHotelsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HotelDAO hotelDAO = new HotelDAO();

		List<Hotel> hotelList = hotelDAO.getAllHotels();

		System.out.println("Hotel List Size = " + hotelList.size());

		request.setAttribute("hotelList", hotelList);

		request.getRequestDispatcher("manage-hotels.jsp").forward(request, response);
	}
}