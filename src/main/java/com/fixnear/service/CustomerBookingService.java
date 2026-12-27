package com.fixnear.service;

import java.math.BigDecimal;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.LocalTime;

import com.fixnear.dao.BookingDAO;
import com.fixnear.dao.ProviderServiceDAO;
import com.fixnear.model.Booking;
import com.fixnear.model.ProviderService;

import java.util.List;
import com.fixnear.model.Booking;

public class CustomerBookingService {

	private final ProviderServiceDAO providerServiceDAO;
	private final BookingDAO bookingDAO;

	public CustomerBookingService() {
		this.providerServiceDAO = new ProviderServiceDAO();
		this.bookingDAO = new BookingDAO();
	}

	public ProviderService getServiceForBooking(Long serviceId) throws SQLException {

		if (serviceId == null || serviceId <= 0) {
			throw new IllegalArgumentException("Invalid service ID.");
		}

		return providerServiceDAO.getServiceForBooking(serviceId);
	}

	public Long createBooking(Long customerId, Long serviceId, String bookingDate, String bookingTime,
			String serviceAddress, String customerNotes) throws SQLException {

		if (customerId == null || customerId <= 0) {
			throw new IllegalArgumentException("Invalid customer.");
		}

		if (serviceId == null || serviceId <= 0) {
			throw new IllegalArgumentException("Invalid service.");
		}

		if (bookingDate == null || bookingTime == null) {
			throw new IllegalArgumentException("Date and time are required.");
		}

		LocalDate date = LocalDate.parse(bookingDate);
		LocalTime time = LocalTime.parse(bookingTime);

		if (date.isBefore(LocalDate.now())) {
			throw new IllegalArgumentException("Booking date cannot be in the past.");
		}

		if (date.equals(LocalDate.now()) && !time.isAfter(LocalTime.now())) {
			throw new IllegalArgumentException("Please select a future booking time.");
		}

		if (serviceAddress == null || serviceAddress.trim().length() < 10 || serviceAddress.trim().length() > 255) {
			throw new IllegalArgumentException("Enter a valid service address.");
		}

		if (customerNotes != null && customerNotes.length() > 1000) {
			throw new IllegalArgumentException("Additional notes cannot exceed 1000 characters.");
		}

		ProviderService service = providerServiceDAO.getServiceForBooking(serviceId);

		if (service == null) {
			throw new IllegalArgumentException("Selected service is unavailable.");
		}

		Booking booking = new Booking();

		booking.setCustomerId(customerId);
		booking.setProviderId(service.getProviderId());
		booking.setServiceId(service.getServiceId());
		booking.setBookingDate(date);
		booking.setBookingTime(time);
		booking.setServiceAddress(serviceAddress.trim());
		booking.setCustomerNotes(customerNotes == null || customerNotes.isBlank() ? null : customerNotes.trim());

		booking.setTotalAmount(BigDecimal.valueOf(service.getServiceCharge()));

		return bookingDAO.createBooking(booking);
	}

	public List<Booking> getBookingsByCustomerId(Long customerId) throws SQLException {

		if (customerId == null || customerId <= 0) {
			throw new IllegalArgumentException("Invalid customer ID.");
		}

		return bookingDAO.getBookingsByCustomerId(customerId);
	}
}