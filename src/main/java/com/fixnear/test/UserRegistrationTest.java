package com.fixnear.test;

import java.sql.SQLException;

import com.fixnear.service.UserService;

public class UserRegistrationTest {

	public static void main(String[] args) {

		UserService userService = new UserService();

		try {

			Long userId = userService.registerUser("Rahul Sharma", "rahul.test101@gmail.com", "9876543210",
					"Rahul@12345", "CUSTOMER");

			System.out.println("Registration Successful!");
			System.out.println("Generated User ID: " + userId);

		} catch (IllegalArgumentException e) {

			System.out.println("Validation Error: " + e.getMessage());

		} catch (SQLException e) {

			System.out.println("Database Error: " + e.getMessage());
			e.printStackTrace();
		}
	}
}