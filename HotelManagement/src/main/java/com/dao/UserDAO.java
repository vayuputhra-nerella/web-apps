
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.User;
import com.utility.DBConnection;

public class UserDAO implements UserDAOInterface {

	public boolean registerUser(User user) {

		boolean status = false;

		try {
			Connection con = DBConnection.getConnection();

			String query = "INSERT INTO users(name,email,password,phone,role) VALUES(?,?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setString(4, user.getPhone());
			ps.setString(5, user.getRole());

			int rows = ps.executeUpdate();

			if (rows > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public User loginUser(String email, String password) {

		User user = null;

		try {
			Connection con = DBConnection.getConnection();

			String query = "SELECT * FROM users WHERE email = ? AND password = ?";

			PreparedStatement ps = con.prepareStatement(query);

			ps.setString(1, email);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				user = new User();

				user.setUserId(rs.getInt("user_id"));
				user.setName(rs.getString("name"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setPhone(rs.getString("phone"));
				user.setRole(rs.getString("role"));
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return user;
	}

}