package com.model;

public class Hotel {

	private int hotelId;
	private String hotelName;
	private String location;
	private String address;
	private double rating;
	private double pricePerNight;
	private String description;
	private String hotelImage;

	public Hotel(String hotelName, String location, String address, double rating, double pricePerNight,
			String description, String hotelImage) {
		this.hotelName = hotelName;
		this.location = location;
		this.address = address;
		this.rating = rating;
		this.pricePerNight = pricePerNight;
		this.description = description;
		this.hotelImage = hotelImage;

	}

	public Hotel() {
	}

	public String getHotelImage() {
		return hotelImage;
	}

	public void setHotelImage(String hotelImage) {
		this.hotelImage = hotelImage;
	}

	public int getHotelId() {
		return hotelId;
	}

	public void setHotelId(int hotelId) {
		this.hotelId = hotelId;
	}

	public String getHotelName() {
		return hotelName;
	}

	public void setHotelName(String hotelName) {
		this.hotelName = hotelName;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public double getRating() {
		return rating;
	}

	public void setRating(double rating) {
		this.rating = rating;
	}

	public double getPricePerNight() {
		return pricePerNight;
	}

	public void setPricePerNight(double pricePerNight) {
		this.pricePerNight = pricePerNight;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}
}