package com.dao;

import java.util.List;

import com.model.Room;

public interface RoomDAOInterface {

	// Add New Room
	boolean addRoom(Room room);

	// Get all rooms of a specific hotel
	List<Room> getRoomsByHotelId(int hotelId);

	// Delete Room
	boolean deleteRoom(int roomId);

	// Update Room
	boolean updateRoom(Room room);

	// Get single room by roomId
	Room getRoomById(int roomId);
}