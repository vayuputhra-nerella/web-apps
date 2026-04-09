package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Accident;
import com.utility.DBConnection;

public class AccidentDAO {

	public boolean reportAccident(Accident accident) {

		Connection con = null;

		boolean status = false;

		try {

			DBConnection db = new DBConnection();
			con = db.getConnection();

			String sql = "INSERT INTO accidents(reported_by, location, description, status, photo) VALUES(?,?,?,?,?)";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setInt(1, accident.getReportedby());
			ps.setString(2, accident.getLocation());
			ps.setString(3, accident.getDescription());
			ps.setString(4, accident.getStatus());
			ps.setString(5, accident.getPhoto());

			int i = ps.executeUpdate();

			if (i > 0) {

				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

	public List<Accident> getAccidentsByUser(int userId) {

		Connection con = null;

		List<Accident> list = new ArrayList<>();

		try {

			DBConnection db = new DBConnection();
			con = db.getConnection();
			String sql = "SELECT * FROM accidents WHERE reported_by=? ORDER BY time DESC";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Accident a = new Accident();

				a.setId(rs.getInt("id"));
				a.setReportedby(rs.getInt("reported_by"));
				a.setLocation(rs.getString("location"));
				a.setDescription(rs.getString("description"));
				a.setStatus(rs.getString("status"));
				a.setPhoto(rs.getString("photo"));

				list.add(a);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public List<Accident> getAllAdminAccidents() {

		List<Accident> list = new ArrayList<>();

		try {
			DBConnection db = new DBConnection();
			Connection con = db.getConnection();

			PreparedStatement ps = con.prepareStatement("SELECT * FROM accidents");

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Accident a = new Accident();

				a.setId(rs.getInt("id"));
				a.setLocation(rs.getString("location"));
				a.setDescription(rs.getString("description"));
				a.setStatus(rs.getString("status"));

				list.add(a);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public List<Accident> getAllAccidents() {
		Connection con = null;

		List<Accident> list = new ArrayList<>();

		try {

			DBConnection db = new DBConnection();
			con = db.getConnection();
			String sql = "SELECT * FROM accidents ORDER BY time DESC";

			PreparedStatement ps = con.prepareStatement(sql);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Accident a = new Accident();

				a.setId(rs.getInt("id"));
				a.setLocation(rs.getString("location"));
				a.setDescription(rs.getString("description"));
				a.setStatus(rs.getString("status"));
				a.setPhoto(rs.getString("photo"));

				list.add(a);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public boolean updateStatus(int id, String newStatus) {
		Connection con = null;

		boolean status = false;

		try {

			DBConnection db = new DBConnection();
			con = db.getConnection();
			String sql = "UPDATE accidents SET status=? WHERE id=?";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setString(1, newStatus);
			ps.setInt(2, id);

			int i = ps.executeUpdate();

			if (i > 0) {
				status = true;
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return status;
	}

}