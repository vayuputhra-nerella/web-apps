package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Accident;
import com.utility.DBConnection;

public class VolunteerDAO {

	Connection con = null;
	boolean flag = false;


	// 1️⃣ Get all active accidents (for volunteers)
	public List<Accident> getActiveAccidents() {

		List<Accident> list = new ArrayList<>();

		try {
			DBConnection db = new DBConnection();
			con = db.getConnection();

			String sql = "SELECT * FROM accidents WHERE status IN ('REPORTED','RESPONDING') ORDER BY time DESC";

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

	// 2️⃣ Volunteer clicks "I'm Helping"
	public boolean assignVolunteer(int accidentId, int reportedby) {


		try {
			DBConnection db = new DBConnection();
			con = db.getConnection();
			

	   

			String sql = "UPDATE accidents SET status ='HELPING', reported_by=? WHERE id=?";

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setInt(1, reportedby);
			ps.setInt(2, accidentId);

			int i = ps.executeUpdate();

			if (i > 0)
				flag = true;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return flag;
	}

	// 3️⃣ Get accidents assigned to this volunteer
	public List<Accident> getMyAssignedAccidents(int reported_by) {

		List<Accident> list = new ArrayList<>();

		try {
			DBConnection db = new DBConnection();
			con = db.getConnection();

			String sql = "SELECT * FROM accidents WHERE reported_by=? ORDER BY time DESC";

			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, reported_by);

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

	// 4️⃣ Optional: Mark first aid completed
	public boolean markFirstAidDone(int accidentId) {


		try {
			DBConnection db = new DBConnection();
			con = db.getConnection();

			String sql = "UPDATE accidents SET status='FIRST_AID_DONE' WHERE id=?";

			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, accidentId);

			int i = ps.executeUpdate();

			if (i > 0)
				flag = true;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return flag;
	}

}