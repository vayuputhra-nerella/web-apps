package com.controller;

import java.io.IOException;
import java.time.LocalDate;

import com.dao.PaymentDAO;
import com.model.Payment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/processPayment")
public class ProcessPaymentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String paymentMode = request.getParameter("paymentMode");

		String transactionId = request.getParameter("transactionId");

		double amount = Double.parseDouble(request.getParameter("amount"));

		/*
		 * For now we use static bookingId = 1 Later we improve by fetching latest
		 * booking of logged-in user
		 */
		int bookingId = 1;

		String paymentStatus = "SUCCESS";

		String paymentDate = LocalDate.now().toString();

		Payment payment = new Payment(bookingId, paymentMode, paymentStatus, paymentDate, amount, transactionId);

		PaymentDAO paymentDAO = new PaymentDAO();

		boolean status = paymentDAO.savePayment(payment);

		if (status) {
			response.sendRedirect("my-bookings.jsp");
		} else {
			response.sendRedirect("payment.jsp");
		}
	}
}