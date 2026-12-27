package com.fixnear.test;

import java.sql.Connection;
import java.sql.SQLException;

import com.fixnear.util.DBConnection;

public class DBConnectionTest {

	public static void main(String[] args) {

		try (Connection con = DBConnection.getConnection()) {

			if (con != null) {
				System.out.println("Database Connected Successfully!");
				System.out.println("Database: " + con.getCatalog());
			}

		} catch (SQLException e) {

			System.out.println("Database Connection Failed!");
			e.printStackTrace();
		}
	}
}