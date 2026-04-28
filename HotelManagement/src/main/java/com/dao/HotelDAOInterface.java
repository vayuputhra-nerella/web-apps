package com.dao;

import java.util.List;

import com.model.Hotel;

public interface HotelDAOInterface {

	List<Hotel> searchHotels(String location, double rating, double price);

	Hotel getHotelById(int hotelId);

	boolean updateHotel(Hotel hotel);

	boolean addHotel(Hotel hotel);

	boolean deleteHotel(int hotelId);

	List<Hotel> getAllHotels();

}
