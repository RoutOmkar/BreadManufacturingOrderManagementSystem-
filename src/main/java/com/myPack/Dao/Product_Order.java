package com.myPack.Dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.myPack.DatabaseConn.DB_Connection;
import com.myPack.Model.My_Product_Order;

public class Product_Order {
	public boolean addDealerorders(My_Product_Order product_Order) {

		String sqlQuery = "INSERT INTO orders (" + "order_date, " + "delivery_date, " + "product_id, "
				+ "product_name, " + "quantity, " + "unit_price, " + "total_amount, " + "delivery_address, "
				+ "special_instructions, " + "DealerName" + ") VALUES (?,?,?,?,?,?,?,?,?,?);";

		try (Connection connection = DB_Connection.getConnection()) {
			PreparedStatement pstmt = connection.prepareStatement(sqlQuery);
			pstmt.setString(1, product_Order.getOrder_date());
			pstmt.setString(2, product_Order.getDelivery_date());
			pstmt.setInt(3, product_Order.getProduct_id());
			pstmt.setString(4, product_Order.getProduct_name());
			pstmt.setInt(5, product_Order.getQuantity());
			pstmt.setDouble(6, product_Order.getUnit_price());
			pstmt.setDouble(7, product_Order.getTotal_amount());
			pstmt.setString(8, product_Order.getDelivery_address());
			pstmt.setString(9, product_Order.getSpecial_instructions());
			pstmt.setString(10, product_Order.getDealerName());
			int a = pstmt.executeUpdate();

			return a > 0;

		} catch (Exception e) {
			e.printStackTrace();
		}

		return false;
	}

	public List<My_Product_Order> showDealerOrders(String dealername) {

		List<My_Product_Order> myproductlistList = new ArrayList<My_Product_Order>();
		String myquery = "select * from orders where DealerName= ?";

		try (Connection connection = DB_Connection.getConnection()) {
			PreparedStatement x = connection.prepareStatement(myquery);

			x.setString(1, dealername);
			ResultSet rSet = x.executeQuery();
			while (rSet.next()) {
				My_Product_Order my = new My_Product_Order();

				my.setOrder_id(rSet.getInt("order_id"));
				my.setOrder_date(rSet.getString("order_date"));
				my.setDelivery_date(rSet.getString("delivery_date"));
				my.setProduct_id(rSet.getInt("product_id"));
				my.setProduct_name(rSet.getString("product_name"));
				my.setQuantity(rSet.getInt("quantity"));

				my.setUnit_price(rSet.getDouble("unit_price"));
				my.setTotal_amount(rSet.getDouble("total_amount"));
				/* my.setStatus(rSet.getString("status")); */
				my.setDelivery_address(rSet.getString("delivery_address"));
				my.setSpecial_instructions(rSet.getString("special_instructions"));
				my.setStatus(rSet.getString("status"));

				myproductlistList.add(my);
			}

		} catch (Exception ew) {
			ew.printStackTrace();
		}
		return myproductlistList;

	}

	public List<My_Product_Order> showDealerOrderstoAdmin() {

		List<My_Product_Order> myproductlistList = new ArrayList<My_Product_Order>();
		String myquery = "select * from orders ;";

		try (Connection connection = DB_Connection.getConnection()) {
			PreparedStatement x = connection.prepareStatement(myquery);

			ResultSet rSet = x.executeQuery();
			while (rSet.next()) {
				My_Product_Order my = new My_Product_Order();

				my.setOrder_id(rSet.getInt("order_id"));
				my.setOrder_date(rSet.getString("order_date"));
				my.setDelivery_date(rSet.getString("delivery_date"));
				my.setProduct_id(rSet.getInt("product_id"));
				my.setProduct_name(rSet.getString("product_name"));
				my.setQuantity(rSet.getInt("quantity"));

				my.setUnit_price(rSet.getDouble("unit_price"));
				my.setTotal_amount(rSet.getDouble("total_amount"));
				/* my.setStatus(rSet.getString("status")); */
				my.setDelivery_address(rSet.getString("delivery_address"));
				my.setSpecial_instructions(rSet.getString("special_instructions"));
				my.setStatus(rSet.getString("status"));

				myproductlistList.add(my);
			}

		} catch (Exception ew) {
			ew.printStackTrace();
		}
		return myproductlistList;

	}

	public boolean acceptDealerDealingStatus(int product_id, String mystatus) {
		String q = "UPDATE orders SET status = ? WHERE product_id= ?";
		try (Connection connection = DB_Connection.getConnection()) {
			PreparedStatement pt = connection.prepareStatement(q);
			pt.setString(1, mystatus);
			pt.setInt(2, product_id);

			int x = pt.executeUpdate();
			return x > 0;
		} catch (Exception ee) {
			ee.printStackTrace();
		}
		return false;
	}

	public boolean deleteWholeRequest(int orderid) {
		String q1 = "delete from orders where order_id = ?";

		try (Connection connection = DB_Connection.getConnection()) {
			PreparedStatement ppt = connection.prepareStatement(q1);
			ppt.setInt(1, orderid);
			System.out.println("Executing query: " + ppt);
			int y = ppt.executeUpdate();

			return y > 0;

		} catch (Exception eeee) {
			eeee.printStackTrace();
		}
		return false;
	}

}
