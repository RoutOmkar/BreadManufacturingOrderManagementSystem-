package com.myPack.DatabaseConn;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DB_Connection {
	private static final String URL = "jdbc:mysql://localhost:3306/BreadManagementSystem";
	private static final String USER = "root";
	private static final String PASSWORD = "Omkar@1234";

	public static Connection getConnection() throws SQLException {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (Exception e) {
			System.out.println(e);
		}

		return DriverManager.getConnection(URL, USER, PASSWORD);

	}

}
