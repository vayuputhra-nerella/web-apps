package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Hotel;
import com.utility.DBConnection;

public class HotelDAO implements HotelDAOInterface {

	public List<Hotel> searchHotels(String location, double rating, double price) {

		List<Hotel> hotelList = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM hotels WHERE location = ? AND rating >= ? AND price_per_night <= ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, location);
			ps.setDouble(2, rating);
			ps.setDouble(3, price);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Hotel hotel = new Hotel();

				hotel.setHotelId(rs.getInt("hotel_id"));
				hotel.setHotelName(rs.getString("hotel_name"));
				hotel.setLocation(rs.getString("location"));
				hotel.setAddress(rs.getString("address"));
				hotel.setRating(rs.getDouble("rating"));
				hotel.setPricePerNight(rs.getDouble("price_per_night"));
				hotel.setDescription(rs.getString("description"));

				hotelList.add(hotel);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return hotelList;
	}

	public Hotel getHotelById(int hotelId) {

		Hotel hotel = null;

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM hotels WHERE hotel_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, hotelId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				hotel = new Hotel();

				hotel.setHotelId(rs.getInt("hotel_id"));
				hotel.setHotelName(rs.getString("hotel_name"));
				hotel.setLocation(rs.getString("location"));
				hotel.setAddress(rs.getString("address"));
				hotel.setRating(rs.getDouble("rating"));
				hotel.setPricePerNight(rs.getDouble("price_per_night"));
				hotel.setDescription(rs.getString("description"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return hotel;
	}

	public List<Hotel> getAllHotels() {

		List<Hotel> hotelList = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM hotels";

			PreparedStatement ps = con.prepareStatement(query);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Hotel hotel = new Hotel();

				hotel.setHotelId(rs.getInt("hotel_id"));
				hotel.setHotelName(rs.getString("hotel_name"));
				hotel.setLocation(rs.getString("location"));
				hotel.setAddress(rs.getString("address"));
				hotel.setRating(rs.getDouble("rating"));
				hotel.setPricePerNight(rs.getDouble("price_per_night"));
				hotel.setDescription(rs.getString("description"));
				hotel.setHotelImage(rs.getString("hotel_image"));

				hotelList.add(hotel);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return hotelList;
	}

	public boolean addHotel(Hotel hotel) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "INSERT INTO hotels " + "(hotel_name, location, address, rating, "
					+ "price_per_night, description, hotel_image) " + "VALUES (?, ?, ?, ?, ?, ?, ?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, hotel.getHotelName());
			ps.setString(2, hotel.getLocation());
			ps.setString(3, hotel.getAddress());
			ps.setDouble(4, hotel.getRating());
			ps.setDouble(5, hotel.getPricePerNight());
			ps.setString(6, hotel.getDescription());
			ps.setString(7, hotel.getHotelImage());

			System.out.println("add hotel DAO called");
			System.out.println("Image Name: " + hotel.getHotelImage());
			System.out.println("Before executeUpdate");

			int rows = ps.executeUpdate();

			System.out.println("Rows Inserted = " + rows);

			if (rows > 0) {
				status = true;
				System.out.println("Hotel Added Successfully");
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public boolean updateHotel(Hotel hotel) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "UPDATE hotels SET " + "hotel_name = ?, " + "location = ?, " + "address = ?, "
					+ "rating = ?, " + "price_per_night = ?, " + "description = ? " + "WHERE hotel_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, hotel.getHotelName());
			ps.setString(2, hotel.getLocation());
			ps.setString(3, hotel.getAddress());
			ps.setDouble(4, hotel.getRating());
			ps.setDouble(5, hotel.getPricePerNight());
			ps.setString(6, hotel.getDescription());
			ps.setInt(7, hotel.getHotelId());

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public boolean deleteHotel(int hotelId) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "DELETE FROM hotels WHERE hotel_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, hotelId);

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}
}