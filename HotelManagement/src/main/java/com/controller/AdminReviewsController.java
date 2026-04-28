package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.ReviewDAO;
import com.model.Review;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/adminReviews")
public class AdminReviewsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		ReviewDAO reviewDAO = new ReviewDAO();

		List<Review> reviewList = reviewDAO.getAllReviews();

		request.setAttribute("reviewList", reviewList);

		request.getRequestDispatcher("admin-reviews.jsp").forward(request, response);
	}
}