package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Review;
import com.utility.DBConnection;

public class ReviewDAO implements ReviewDAOInterface {

	public boolean addReview(Review review) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "INSERT INTO reviews " + "(user_id, hotel_id, rating, comment, review_date) "
					+ "VALUES (?, ?, ?, ?, ?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, review.getUserId());
			ps.setInt(2, review.getHotelId());
			ps.setInt(3, review.getRating());
			ps.setString(4, review.getComment());
			ps.setString(5, review.getReviewDate());

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public List<Review> getReviewsByHotelId(int hotelId) {

		List<Review> reviewList = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM reviews WHERE hotel_id = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setInt(1, hotelId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Review review = new Review();

				review.setReviewId(rs.getInt("review_id"));
				review.setUserId(rs.getInt("user_id"));
				review.setHotelId(rs.getInt("hotel_id"));
				review.setRating(rs.getInt("rating"));
				review.setComment(rs.getString("comment"));
				review.setReviewDate(rs.getString("review_date"));

				reviewList.add(review);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return reviewList;
	}

	public List<Review> getAllReviews() {

		List<Review> reviewList = new ArrayList<>();

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM reviews";

			PreparedStatement ps = con.prepareStatement(query);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				Review review = new Review();

				review.setReviewId(rs.getInt("review_id"));
				review.setUserId(rs.getInt("user_id"));
				review.setHotelId(rs.getInt("hotel_id"));
				review.setRating(rs.getInt("rating"));
				review.setComment(rs.getString("comment"));
				review.setReviewDate(rs.getString("review_date"));

				reviewList.add(review);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return reviewList;
	}
}