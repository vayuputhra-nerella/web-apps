
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.User;
import com.model.UserLogin;
import com.utility.DBConnection;

public class UserDAO implements UserDAOinterface {

	String status = "fail";
	Connection con = null;

	public String registerUser(User user) {

		try {

			DBConnection db = new DBConnection();
			con = db.getConnection();

			String sql = "INSERT INTO users(name,email,password,phone,role,status) VALUES(?,?,?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, user.getName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPassword());
			ps.setString(4, user.getPhone());
			ps.setString(5, user.getRole());
			ps.setString(6, "PENDING");

			int i = ps.executeUpdate();

			if (i > 0)
				status = "success";

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;

	}

	public User selectUserByEmail(UserLogin ul) {

		User user = null;

		try {
			DBConnection db = new DBConnection();
			con = db.getConnection();
			PreparedStatement ps = con.prepareStatement("select * from users where email = ? and password = ?");

			ps.setString(1, ul.getEmail());
			ps.setString(2, ul.getPassword());
			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				user = new User();
				user.setId(rs.getInt("id"));
				user.setName(rs.getString("name"));
				user.setEmail(rs.getString("email"));
				user.setPhone(rs.getString("phone"));
				user.setRole(rs.getString("role")); // ⭐ THIS YOU NEED
				user.setStatus(rs.getString("status"));
			}

		} catch (Exception e) {
			System.out.println(e);
		}

		return user;
	}

	public List<User> getAllUsers() {

		List<User> list = new ArrayList<>();

		try {
			DBConnection db = new DBConnection();
			con = db.getConnection();
			String sql = "SELECT * FROM users";
			PreparedStatement ps = con.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				User u = new User();

				u.setId(rs.getInt("id"));
				u.setName(rs.getString("name"));
				u.setEmail(rs.getString("email"));
				u.setRole(rs.getString("role"));

				list.add(u);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

}