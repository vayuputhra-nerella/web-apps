package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.Payment;
import com.utility.DBConnection;

public class PaymentDAO implements PaymentDAOInterface {

	@Override
	public boolean savePayment(Payment payment) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "INSERT INTO payments " + "(booking_id, payment_mode, payment_status, "
					+ "payment_date, amount, transaction_id) " + "VALUES (?, ?, ?, ?, ?, ?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, payment.getBookingId());
			ps.setString(2, payment.getPaymentMode());
			ps.setString(3, payment.getPaymentStatus());
			ps.setString(4, payment.getPaymentDate());
			ps.setDouble(5, payment.getAmount());
			ps.setString(6, payment.getTransactionId());

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	@Override
	public Payment getPaymentByBookingId(int bookingId) {

		Payment payment = null;

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM payments WHERE booking_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, bookingId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				payment = new Payment();

				payment.setPaymentId(rs.getInt("payment_id"));
				payment.setBookingId(rs.getInt("booking_id"));
				payment.setPaymentMode(rs.getString("payment_mode"));
				payment.setPaymentStatus(rs.getString("payment_status"));
				payment.setPaymentDate(rs.getString("payment_date"));
				payment.setAmount(rs.getDouble("amount"));
				payment.setTransactionId(rs.getString("transaction_id"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return payment;
	}
}