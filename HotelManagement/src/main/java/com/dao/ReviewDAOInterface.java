package com.dao;

import java.util.List;

import com.model.Review;

public interface ReviewDAOInterface {

	boolean addReview(Review review);

	List<Review> getReviewsByHotelId(int hotelId);

	List<Review> getAllReviews();

}