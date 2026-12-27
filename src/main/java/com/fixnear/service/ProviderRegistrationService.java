package com.fixnear.service;

import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.fixnear.dao.ProviderRegistrationDAO;
import com.fixnear.model.User;
import com.fixnear.model.ProviderProfile;

public class ProviderRegistrationService {

	private final ProviderRegistrationDAO providerDAO;

	public ProviderRegistrationService() {
		this.providerDAO = new ProviderRegistrationDAO();
	}

	public Long registerProvider(User user, ProviderProfile profile) throws SQLException {

		// Validate personal details
		if (user.getFullName() == null || user.getFullName().isBlank()) {
			throw new IllegalArgumentException("Full name is required.");
		}

		if (user.getEmail() == null || !user.getEmail().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
			throw new IllegalArgumentException("Enter a valid email.");
		}

		if (user.getMobile() == null || !user.getMobile().matches("[6-9][0-9]{9}")) {
			throw new IllegalArgumentException("Enter a valid 10-digit mobile number.");
		}

		if (user.getPasswordHash() == null || user.getPasswordHash().length() < 8) {
			throw new IllegalArgumentException("Password must contain at least 8 characters.");
		}

		// Validate business details
		if (profile.getBusinessName() == null || profile.getBusinessName().isBlank()) {
			throw new IllegalArgumentException("Business name is required.");
		}

		if (profile.getExperienceYears() < 0 || profile.getExperienceYears() > 60) {
			throw new IllegalArgumentException("Experience must be between 0 and 60 years.");
		}

		// Trim user input
		user.setFullName(user.getFullName().trim());
		user.setEmail(user.getEmail().trim().toLowerCase());
		user.setMobile(user.getMobile().trim());

		profile.setBusinessName(profile.getBusinessName().trim());

		if (profile.getDescription() != null) {
			profile.setDescription(profile.getDescription().trim());
		}

		// Hash password using BCrypt
		String hashedPassword = BCrypt.hashpw(user.getPasswordHash(), BCrypt.gensalt(12));

		user.setPasswordHash(hashedPassword);

		// Save provider details
		return providerDAO.registerProvider(user, profile);
	}
}