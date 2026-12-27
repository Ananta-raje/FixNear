package com.fixnear.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

	private static final String URL = "jdbc:mysql://localhost:3306/fixnear_db";

	private static final String USERNAME = System.getenv("DB_USERNAME");

	private static final String PASSWORD = System.getenv("DB_PASSWORD");

	public static Connection getConnection() throws SQLException {

		try {
			// Explicitly load MySQL JDBC Driver
			Class.forName("com.mysql.cj.jdbc.Driver");

		} catch (ClassNotFoundException e) {

			throw new SQLException("MySQL JDBC Driver not found in application classpath.", e);
		}

		return DriverManager.getConnection(URL, USERNAME, PASSWORD);
	}
}