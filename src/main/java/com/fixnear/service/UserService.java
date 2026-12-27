package com.fixnear.service;

import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.fixnear.dao.UserDAO;
import com.fixnear.model.User;

public class UserService {

	private final UserDAO userDAO = new UserDAO();

	public Long registerUser(String fullName, String email, String mobile, String password, String role)
			throws SQLException {

		// 1. Validate input
		if (fullName == null || fullName.isBlank()) {
			throw new IllegalArgumentException("Name is required");
		}

		if (email == null || !email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
			throw new IllegalArgumentException("Invalid email address");
		}

		if (mobile == null || !mobile.matches("[0-9]{10}")) {
			throw new IllegalArgumentException("Mobile number must contain 10 digits");
		}

		if (password == null || password.length() < 8) {
			throw new IllegalArgumentException("Password must contain at least 8 characters");
		}

		// 2. Validate role	
		if (!"CUSTOMER".equals(role) && !"PROVIDER".equals(role)) {
			throw new IllegalArgumentException("Invalid registration role");
		}

		// 3. Hash password
		String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt(12));

		// 4. Create User object
		User user = new User(fullName, email, mobile, hashedPassword, role);

		// 5. Save user using DAO
		return userDAO.saveUser(user);
	}
}