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

@WebServlet("/searchHotels")
public class HotelController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String location = request.getParameter("location");

		String ratingValue = request.getParameter("rating");
		String priceValue = request.getParameter("price");

		double rating = 0;
		double price = 999999;

		if (ratingValue != null && !ratingValue.isEmpty()) {
			rating = Double.parseDouble(ratingValue);
		}

		if (priceValue != null && !priceValue.isEmpty()) {
			price = Double.parseDouble(priceValue);
		}

		HotelDAO dao = new HotelDAO();

		List<Hotel> hotelList = dao.searchHotels(location, rating, price);

		request.setAttribute("hotelList", hotelList);

		request.getRequestDispatcher("hotel-list.jsp").forward(request, response);
	}
}