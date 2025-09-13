package com.myPack.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.myPack.DatabaseConn.DB_Connection;
import com.myPack.Model.DealerModel;

public class ResisterDealerDao {

	public int addDealer(DealerModel model) {

		String sql = "INSERT INTO dealers (DealerName, dealer_Company_Name, email, phone, address, status, password_hash, created_at) "
				+ "VALUES (?, ?, ?, ?, ?, 'Pending', ?, NOW())";

		try (Connection conn = DB_Connection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, model.getDealerName());
			ps.setString(2, model.getDealer_Company_Name());
			ps.setString(3, model.getEmail());
			ps.setString(4, model.getPhone());
			ps.setString(5, model.getAddress());
			ps.setString(6, model.getPassword()); // store hash ideally

			return ps.executeUpdate();

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return 0;
	}

	public List<DealerModel> fetchAllDealers() {

		List<DealerModel> mylist = new ArrayList<DealerModel>();

		String query = "select * from dealers";

		try (Connection conn = DB_Connection.getConnection(); PreparedStatement ps = conn.prepareStatement(query)) {

			PreparedStatement pp = conn.prepareStatement(query);
			ResultSet rrs = pp.executeQuery();
			while (rrs.next()) {
				DealerModel dm = new DealerModel();
				dm.setDealerName(rrs.getString("DealerName"));
				dm.setDealer_Company_Name(rrs.getString("dealer_Company_Name"));
				dm.setEmail(rrs.getString("email"));
				dm.setPhone(rrs.getString("phone"));
				dm.setAddress(rrs.getString("address"));
				dm.setStatus(rrs.getString("status"));
				dm.setPassword(rrs.getString("password_hash"));
				dm.setCreateDateTime(rrs.getTimestamp("created_at").toLocalDateTime());

				mylist.add(dm);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return mylist;
	}

	public boolean UpdateDealerList(String email, String mystatus) {
		String query1 = "UPDATE dealers set status = ? where email = ?";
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

	public boolean DeleteDealers(String email) {
		String myquery = "DELETE from dealers where email = ?";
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
