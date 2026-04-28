package com.dao;

import java.util.List;
import com.model.Booking;

public interface BookingDAOInterface {

	boolean bookRoom(Booking booking);

	List<Booking> getBookingsByUserId(int userId);

	List<Booking> getAllBookings();

	boolean cancelBooking(int bookingId, String status);

}