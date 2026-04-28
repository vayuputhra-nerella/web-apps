package com.controller;

import java.io.File;
import java.io.IOException;

import com.dao.HotelDAO;
import com.model.Hotel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@MultipartConfig
@WebServlet("/addHotel")
public class AddHotelController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Open Add Hotel Page
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.getRequestDispatcher("add-hotels.jsp").forward(request, response);
	}

	// Save Hotel + Image Upload
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String hotelName = request.getParameter("hotelName");

		String location = request.getParameter("location");

		String address = request.getParameter("address");

		double rating = Double.parseDouble(request.getParameter("rating"));

		double pricePerNight = Double.parseDouble(request.getParameter("pricePerNight"));

		String description = request.getParameter("description");

		// Image Upload
		Part filePart = request.getPart("hotelImage");

		String fileName = filePart.getSubmittedFileName();

		// Save image inside project folder
		String uploadPath = getServletContext().getRealPath("") + "hotel-images";

		File uploadDir = new File(uploadPath);

		if (!uploadDir.exists()) {
			uploadDir.mkdir();
		}

		filePart.write(uploadPath + File.separator + fileName);

		// Create Hotel Object
		Hotel hotel = new Hotel(hotelName, location, address, rating, pricePerNight, description,fileName);

		// Save image name
		hotel.setHotelImage(fileName);

		HotelDAO hotelDAO = new HotelDAO();

		boolean status = hotelDAO.addHotel(hotel);

		if (status) {
			response.sendRedirect("manageHotels");
		} else {
			response.sendRedirect("addHotel");
		}
	}
}