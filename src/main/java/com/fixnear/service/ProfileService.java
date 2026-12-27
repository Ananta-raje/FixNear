package com.fixnear.service;

import java.sql.SQLException;

import com.fixnear.dao.ProfileDAO;
import com.fixnear.model.CustomerProfile;

public class ProfileService {

	private final ProfileDAO profileDAO = new ProfileDAO();

	// Retrieve customer profile
	public CustomerProfile getProfile(Long userId) throws SQLException {

		if (userId == null || userId <= 0) {
			throw new IllegalArgumentException("Invalid customer ID.");
		}

		return profileDAO.getProfileByUserId(userId);
	}

	// Update customer profile
	public boolean updateProfile(CustomerProfile profile) throws SQLException {

		// Validate user ID
		if (profile.getUserId() == null || profile.getUserId() <= 0) {
			throw new IllegalArgumentException("Invalid customer ID.");
		}

		// Validate name
		if (profile.getFullName() == null || profile.getFullName().isBlank()) {
			throw new IllegalArgumentException("Full name is required.");
		}

		// Validate mobile
		if (profile.getMobile() == null || !profile.getMobile().matches("[0-9]{10}")) {
			throw new IllegalArgumentException("Mobile number must contain exactly 10 digits.");
		}

		// Validate address
		if (profile.getAddress() == null || profile.getAddress().isBlank()) {
			throw new IllegalArgumentException("Address is required.");
		}

		// Validate city
		if (profile.getCity() == null || profile.getCity().isBlank()) {
			throw new IllegalArgumentException("City is required.");
		}

		// Validate state
		if (profile.getState() == null || profile.getState().isBlank()) {
			throw new IllegalArgumentException("State is required.");
		}

		// Validate pincode
		if (profile.getPincode() == null || !profile.getPincode().matches("[0-9]{6}")) {
			throw new IllegalArgumentException("Pincode must contain exactly 6 digits.");
		}

		profile.setFullName(profile.getFullName().trim());
		profile.setMobile(profile.getMobile().trim());
		profile.setAddress(profile.getAddress().trim());
		profile.setCity(profile.getCity().trim());
		profile.setState(profile.getState().trim());
		profile.setPincode(profile.getPincode().trim());

		return profileDAO.updateProfile(profile);
	}
}