package com.myPack.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.myPack.DatabaseConn.DB_Connection;
import com.myPack.Model.AdminResister;

public class ResisterAdmin {
	public boolean saveAdminResister(AdminResister adminResister) {

		String sqlQuery = "INSERT INTO AdditionalAdmin (username, email, password) VALUES (?,?,?)";
		try (Connection connection = DB_Connection.getConnection()) {

			PreparedStatement pstmt = connection.prepareStatement(sqlQuery);
			pstmt.setString(1, adminResister.getUsername());
			pstmt.setString(2, adminResister.getEmail());
			pstmt.setString(3, adminResister.getPassword());

			int x = pstmt.executeUpdate();
			return x > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	public List<AdminResister> fetchAllAdmins() {

		List<AdminResister> mylist = new ArrayList<AdminResister>();

		String query = "select * from AdditionalAdmin";

		try (Connection conn = DB_Connection.getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

			PreparedStatement pp = conn.prepareStatement(query);
			ResultSet rrs = pp.executeQuery();
			while (rrs.next()) {
				AdminResister ar = new AdminResister();
				ar.setAdmin_id(rrs.getInt("admin_id"));
				ar.setUsername(rrs.getString("username"));
				ar.setEmail(rrs.getString("email"));
				ar.setPassword(rrs.getString("password"));
				ar.setStatus(rrs.getString("status"));

				mylist.add(ar);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return mylist;
	}

	public boolean UpdateAdminList(String email, String mystatus) {
		String query1 = "UPDATE AdditionalAdmin set status = ? where email = ?";
		try (Connection connection = DB_Connection.getConnection()) {
			PreparedStatement pstmtt = connection.prepareStatement(query1);
			pstmtt.setString(1, mystatus);
			pstmtt.setString(2, email);

			int row = pstmtt.executeUpdate();
			return row > 0;
		} catch (Exception e) {
			System.out.println(e);
		}
		return false;
	}

	public boolean DeleteAdmins(String email) {
		String myquery = "DELETE from AdditionalAdmin where email = ?";
		try (Connection connection = DB_Connection.getConnection()) {
			PreparedStatement ppp = connection.prepareStatement(myquery);
			ppp.setString(1, email);
			int x = ppp.executeUpdate();
			return x > 0;
		} catch (Exception e3) {
			e3.printStackTrace();
		}
		return false;
	}

}
