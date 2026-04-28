package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Booking;
import com.utility.DBConnection;

public class BookingDAO implements BookingDAOInterface {

	public boolean bookRoom(Booking booking) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			// Insert booking
			String bookingQuery = "INSERT INTO bookings " + "(user_id, room_id, check_in, check_out, "
					+ "rooms_booked, total_amount, booking_status, booking_date) " + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

			PreparedStatement ps = con.prepareStatement(bookingQuery);

			ps.setInt(1, booking.getUserId());
			ps.setInt(2, booking.getRoomId());
			ps.setString(3, booking.getCheckIn());
			ps.setString(4, booking.getCheckOut());
			ps.setInt(5, booking.getRoomsBooked());
			ps.setDouble(6, booking.getTotalAmount());
			ps.setString(7, booking.getBookingStatus());
			ps.setString(8, booking.getBookingDate());

			int rows = ps.executeUpdate();

			if (rows > 0) {

				// Update room availability
				String updateQuery = "UPDATE rooms " + "SET available_rooms = available_rooms - ? "
						+ "WHERE room_id = ?";

				PreparedStatement ps2 = con.prepareStatement(updateQuery);

				ps2.setInt(1, booking.getRoomsBooked());
				ps2.setInt(2, booking.getRoomId());

				ps2.executeUpdate();

				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public List<Booking> getBookingsByUserId(int userId) {

		List<Booking> bookingList = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM bookings WHERE user_id = ?";

			PreparedStatement ps = con.prepareStatement(query);
			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Booking booking = new Booking();

				booking.setBookingId(rs.getInt("booking_id"));
				booking.setUserId(rs.getInt("user_id"));
				booking.setRoomId(rs.getInt("room_id"));
				booking.setCheckIn(rs.getString("check_in"));
				booking.setCheckOut(rs.getString("check_out"));
				booking.setRoomsBooked(rs.getInt("rooms_booked"));
				booking.setTotalAmount(rs.getDouble("total_amount"));
				booking.setBookingStatus(rs.getString("booking_status"));
				booking.setBookingDate(rs.getString("booking_date"));

				bookingList.add(booking);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return bookingList;
	}

	public boolean cancelBooking(int bookingId, String statusValue) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "UPDATE bookings " + "SET booking_status = ? " + "WHERE booking_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, statusValue);
			ps.setInt(2, bookingId);

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public List<Booking> getAllBookings() {

		List<Booking> bookingList = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM bookings";

			PreparedStatement ps = con.prepareStatement(query);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Booking booking = new Booking();

				booking.setBookingId(rs.getInt("booking_id"));
				booking.setUserId(rs.getInt("user_id"));
				booking.setRoomId(rs.getInt("room_id"));
				booking.setCheckIn(rs.getString("check_in"));
				booking.setCheckOut(rs.getString("check_out"));
				booking.setRoomsBooked(rs.getInt("rooms_booked"));
				booking.setTotalAmount(rs.getDouble("total_amount"));
				booking.setBookingStatus(rs.getString("booking_status"));
				booking.setBookingDate(rs.getString("booking_date"));

				bookingList.add(booking);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return bookingList;
	}

	public Booking getBookingById(int bookingId) {

		Booking booking = null;

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM bookings WHERE booking_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, bookingId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				booking = new Booking();

				booking.setBookingId(rs.getInt("booking_id"));

				booking.setUserId(rs.getInt("user_id"));

				booking.setRoomId(rs.getInt("room_id"));

				booking.setCheckIn(rs.getString("check_in"));

				booking.setCheckOut(rs.getString("check_out"));

				booking.setRoomsBooked(rs.getInt("rooms_booked"));

				booking.setTotalAmount(rs.getDouble("total_amount"));

				booking.setBookingStatus(rs.getString("booking_status"));

				booking.setBookingDate(rs.getString("booking_date"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return booking;
	}
}