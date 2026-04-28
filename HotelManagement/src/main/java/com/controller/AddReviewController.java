package com.controller;

import java.io.IOException;
import java.time.LocalDate;

import com.dao.ReviewDAO;
import com.model.Review;
import com.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/addReview")
public class AddReviewController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int hotelId = Integer.parseInt(request.getParameter("hotelId"));

		int rating = Integer.parseInt(request.getParameter("rating"));

		String comment = request.getParameter("comment");

		HttpSession session = request.getSession();

		User user = (User) session.getAttribute("user");

		int userId = user.getUserId();

		String reviewDate = LocalDate.now().toString();

		Review review = new Review(userId, hotelId, rating, comment, reviewDate);

		ReviewDAO reviewDAO = new ReviewDAO();

		boolean status = reviewDAO.addReview(review);

		if (status) {
			response.sendRedirect("viewHotel?hotelId=" + hotelId);
		} else {
			response.sendRedirect("user-dashboard.jsp");
		}
	}
}