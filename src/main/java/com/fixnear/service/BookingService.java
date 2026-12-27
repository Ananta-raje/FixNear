package com.fixnear.service;

import java.sql.SQLException;
import java.util.List;

import com.fixnear.dao.BookingDAO;
import com.fixnear.model.Booking;

public class BookingService {

	private final BookingDAO bookingDAO = new BookingDAO();

	public List<Booking> getBookingsByProviderId(Long providerId) throws SQLException {

		if (providerId == null || providerId <= 0) {
			throw new IllegalArgumentException("Invalid provider ID.");
		}

		return bookingDAO.getBookingsByProviderId(providerId);
	}

	public boolean updateBookingStatus(Long bookingId, Long providerId, Long changedBy, String newStatus)
			throws SQLException {

		if (bookingId == null || bookingId <= 0 || providerId == null || providerId <= 0 || changedBy == null
				|| changedBy <= 0) {

			throw new IllegalArgumentException("Invalid booking details.");
		}

		if (newStatus == null || !newStatus.matches("ACCEPTED|REJECTED|IN_PROGRESS|COMPLETED")) {

			throw new IllegalArgumentException("Invalid booking status.");
		}

		return bookingDAO.updateBookingStatus(bookingId, providerId, changedBy, newStatus);
	}
}