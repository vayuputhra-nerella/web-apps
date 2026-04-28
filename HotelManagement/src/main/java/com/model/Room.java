package com.model;

public class Room {

	private int roomId;
	private int hotelId;
	private String roomType;
	private int totalRooms;
	private int availableRooms;
	private double price;
	private String roomImage;
	private String status;

	public Room() {
	}

	public Room(int hotelId, String roomType, int totalRooms, int availableRooms, double price, String roomImage,
			String status) {
		this.hotelId = hotelId;
		this.roomType = roomType;
		this.totalRooms = totalRooms;
		this.availableRooms = availableRooms;
		this.price = price;
		this.roomImage = roomImage;
		this.status = status;
	}

	public int getRoomId() {
		return roomId;
	}

	public void setRoomId(int roomId) {
		this.roomId = roomId;
	}

	public int getHotelId() {
		return hotelId;
	}

	public void setHotelId(int hotelId) {
		this.hotelId = hotelId;
	}

	public String getRoomType() {
		return roomType;
	}

	public void setRoomType(String roomType) {
		this.roomType = roomType;
	}

	public int getTotalRooms() {
		return totalRooms;
	}

	public void setTotalRooms(int totalRooms) {
		this.totalRooms = totalRooms;
	}

	public int getAvailableRooms() {
		return availableRooms;
	}

	public void setAvailableRooms(int availableRooms) {
		this.availableRooms = availableRooms;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public String getRoomImage() {
		return roomImage;
	}

	public void setRoomImage(String roomImage) {
		this.roomImage = roomImage;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}
}