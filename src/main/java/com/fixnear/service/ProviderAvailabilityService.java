package com.fixnear.service;

import java.sql.SQLException;
import java.util.List;

import com.fixnear.dao.ProviderAvailabilityDAO;
import com.fixnear.model.ProviderAvailability;

public class ProviderAvailabilityService {

	private final ProviderAvailabilityDAO availabilityDAO = new ProviderAvailabilityDAO();

	public boolean addAvailability(ProviderAvailability availability) throws SQLException {

		if (availability == null) {
			throw new IllegalArgumentException("Availability details are required.");
		}

		if (availability.getProviderId() == null || availability.getProviderId() <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		if (availability.getDayOfWeek() == null
				|| !availability.getDayOfWeek().matches("MONDAY|TUESDAY|WEDNESDAY|THURSDAY|FRIDAY|SATURDAY|SUNDAY")) {
			throw new IllegalArgumentException("Invalid day of week.");
		}

		if (availability.getStartTime() == null || availability.getEndTime() == null) {
			throw new IllegalArgumentException("Start and end times are required.");
		}

		if (!availability.getStartTime().matches("\\d{2}:\\d{2}:\\d{2}")
				|| !availability.getEndTime().matches("\\d{2}:\\d{2}:\\d{2}")) {
			throw new IllegalArgumentException("Invalid time format.");
		}

		if (availability.getEndTime().compareTo(availability.getStartTime()) <= 0) {
			throw new IllegalArgumentException("End time must be after start time.");
		}

		return availabilityDAO.addAvailability(availability);
	}

	public List<ProviderAvailability> getAvailabilityByProviderId(Long providerId) throws SQLException {

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		return availabilityDAO.getAvailabilityByProviderId(providerId);
	}

	public boolean updateAvailability(ProviderAvailability availability) throws SQLException {

		if (availability == null) {
			throw new IllegalArgumentException("Availability details are required.");
		}

		if (availability.getAvailabilityId() == null || availability.getAvailabilityId() <= 0) {
			throw new IllegalArgumentException("Invalid availability ID.");
		}

		if (availability.getProviderId() == null || availability.getProviderId() <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		if (availability.getDayOfWeek() == null
				|| !availability.getDayOfWeek().matches("MONDAY|TUESDAY|WEDNESDAY|THURSDAY|FRIDAY|SATURDAY|SUNDAY")) {
			throw new IllegalArgumentException("Invalid day of week.");
		}

		if (availability.getStartTime() == null || availability.getEndTime() == null
				|| !availability.getStartTime().matches("\\d{2}:\\d{2}:\\d{2}")
				|| !availability.getEndTime().matches("\\d{2}:\\d{2}:\\d{2}")) {
			throw new IllegalArgumentException("Invalid time format.");
		}

		if (availability.getEndTime().compareTo(availability.getStartTime()) <= 0) {
			throw new IllegalArgumentException("End time must be after start time.");
		}

		return availabilityDAO.updateAvailability(availability);
	}

	public ProviderAvailability getAvailabilityById(Long availabilityId, Long providerId) throws SQLException {

		if (availabilityId == null || availabilityId <= 0) {
			throw new IllegalArgumentException("Invalid availability ID.");
		}

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		return availabilityDAO.getAvailabilityById(availabilityId, providerId);
	}
}