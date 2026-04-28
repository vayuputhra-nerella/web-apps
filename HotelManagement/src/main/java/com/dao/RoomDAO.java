package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Room;
import com.utility.DBConnection;

public class RoomDAO implements RoomDAOInterface {

	public boolean addRoom(Room room) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "INSERT INTO rooms " + "(hotel_id, room_type, total_rooms, "
					+ "available_rooms, price, room_image, status) " + "VALUES (?, ?, ?, ?, ?, ?, ?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, room.getHotelId());
			ps.setString(2, room.getRoomType());
			ps.setInt(3, room.getTotalRooms());
			ps.setInt(4, room.getAvailableRooms());
			ps.setDouble(5, room.getPrice());
			ps.setString(6, room.getRoomImage());
			ps.setString(7, room.getStatus());

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	// Get Rooms By Hotel ID
	@Override
	public List<Room> getRoomsByHotelId(int hotelId) {

		List<Room> roomList = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM rooms " + "WHERE hotel_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, hotelId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Room room = new Room();

				room.setRoomId(rs.getInt("room_id"));

				room.setHotelId(rs.getInt("hotel_id"));

				room.setRoomType(rs.getString("room_type"));

				room.setTotalRooms(rs.getInt("total_rooms"));

				room.setAvailableRooms(rs.getInt("available_rooms"));

				room.setPrice(rs.getDouble("price"));

				room.setRoomImage(rs.getString("room_image"));

				room.setStatus(rs.getString("status"));

				roomList.add(room);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return roomList;
	}

	@Override
	public boolean deleteRoom(int roomId) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "DELETE FROM rooms WHERE room_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, roomId);

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public boolean updateRoom(Room room) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "UPDATE rooms SET " + "room_type = ?, " + "total_rooms = ?, " + "available_rooms = ?, "
					+ "price = ?, " + "room_image = ?, " + "status = ? " + "WHERE room_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, room.getRoomType());
			ps.setInt(2, room.getTotalRooms());
			ps.setInt(3, room.getAvailableRooms());
			ps.setDouble(4, room.getPrice());
			ps.setString(5, room.getRoomImage());
			ps.setString(6, room.getStatus());
			ps.setInt(7, room.getRoomId());

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public Room getRoomById(int roomId) {

		Room room = null;

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM rooms WHERE room_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, roomId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {

				room = new Room();

				room.setRoomId(rs.getInt("room_id"));

				room.setHotelId(rs.getInt("hotel_id"));

				room.setRoomType(rs.getString("room_type"));

				room.setTotalRooms(rs.getInt("total_rooms"));

				room.setAvailableRooms(rs.getInt("available_rooms"));

				room.setPrice(rs.getDouble("price"));

				room.setRoomImage(rs.getString("room_image"));

				room.setStatus(rs.getString("status"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return room;
	}

	public boolean reduceAvailableRoom(int roomId) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "UPDATE rooms SET available_rooms = available_rooms - 1 "
					+ "WHERE room_id = ? AND available_rooms > 0";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, roomId);

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public boolean increaseAvailableRoom(int roomId) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "UPDATE rooms " + "SET available_rooms = available_rooms + 1 " + "WHERE room_id = ? "
					+ "AND available_rooms < total_rooms";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, roomId);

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