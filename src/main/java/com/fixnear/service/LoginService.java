package com.fixnear.service;

import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.fixnear.dao.LoginDAO;
import com.fixnear.model.User;

public class LoginService {

    private final LoginDAO loginDAO = new LoginDAO();

    public User login(String email, String password) throws SQLException {

        // Step 1: Validate input
        if (email == null || email.isBlank()) {
            throw new IllegalArgumentException("Email is required.");
        }

        if (password == null || password.isBlank()) {
            throw new IllegalArgumentException("Password is required.");
        }

        // Step 2: Find user by email
        User user = loginDAO.findByEmail(email.trim());

        // Step 3: Check whether user exists
        if (user == null) {
            return null;
        }

        // Step 4: Check account status
        if (!"ACTIVE".equals(user.getAccountStatus())) {
            return null;
        }

        // Step 5: Verify password using BCrypt
        boolean passwordMatches = BCrypt.checkpw(
                password,
                user.getPasswordHash()
        );

        if (!passwordMatches) {
            return null;
        }

        return user;
    }
}