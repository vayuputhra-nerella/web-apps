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
@WebServlet("/editHotel")
public class EditHotelController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Open Edit Hotel Page
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		HotelDAO hotelDAO = new HotelDAO();

		Hotel hotel = hotelDAO.getHotelById(hotelId);

		request.setAttribute("hotel", hotel);

		request.getRequestDispatcher("edit-hotel.jsp").forward(request, response);
	}

	// Update Hotel + Image
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		String hotelName = request.getParameter("hotelName");

		String location = request.getParameter("location");

		String address = request.getParameter("address");

		double rating = Double.parseDouble(request.getParameter("rating"));

		double pricePerNight = Double.parseDouble(request.getParameter("pricePerNight"));

		String description = request.getParameter("description");

		// Image Upload
		Part filePart = request.getPart("hotelImage");

		String fileName = filePart.getSubmittedFileName();

		// Save image folder
		String uploadPath = getServletContext().getRealPath("") + "hotel-images";

		File uploadDir = new File(uploadPath);

		if (!uploadDir.exists()) {
			uploadDir.mkdir();
		}

		// Save uploaded image
		if (fileName != null && !fileName.isEmpty()) {
			filePart.write(uploadPath + File.separator + fileName);
		}

		/*
		 * If no new image uploaded, keep old image from hidden field
		 */
		if (fileName == null || fileName.isEmpty()) {
			fileName = request.getParameter("oldImage");
		}

		// Create Hotel Object
		Hotel hotel = new Hotel(hotelName, location, address, rating, pricePerNight, description, fileName);

		hotel.setHotelId(hotelId);

		HotelDAO hotelDAO = new HotelDAO();

		boolean status = hotelDAO.updateHotel(hotel);

		if (status) {
			response.sendRedirect("manageHotels");
		} else {
			response.sendRedirect("edit-hotel.jsp");
		}
	}
}